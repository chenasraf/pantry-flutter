import 'dart:async';
import 'dart:convert';
import 'dart:ui' as ui;
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import 'package:pantry_core/utils/platform_info.dart';
import 'package:pantry_core/services/api_client.dart';
import 'package:pantry_core/services/http_pool.dart';
import 'package:pantry_core/services/prefs_service.dart';
import 'package:pantry_core/services/secure_storage.dart';
import 'package:pantry_core/services/user_prefs_service.dart';
import 'package:pantry_core/utils/server_url.dart';

class NextcloudCredentials {
  final String serverUrl;
  final String loginName;
  final String appPassword;

  /// The account's user id, which names its WebDAV files root. Not the same
  /// as [loginName] for email or LDAP logins, and only learnt from the server,
  /// so null until [AuthService.accountUserId] has asked.
  final String? userId;

  const NextcloudCredentials({
    required this.serverUrl,
    required this.loginName,
    required this.appPassword,
    this.userId,
  });

  Map<String, String> get basicAuthHeaders => {
    'Authorization':
        'Basic ${base64Encode(utf8.encode('$loginName:$appPassword'))}',
    'OCS-APIREQUEST': 'true',
  };

  NextcloudCredentials withUserId(String userId) => NextcloudCredentials(
    serverUrl: serverUrl,
    loginName: loginName,
    appPassword: appPassword,
    userId: userId,
  );

  Map<String, dynamic> toJson() => {
    'serverUrl': serverUrl,
    'loginName': loginName,
    'appPassword': appPassword,
    'userId': ?userId,
  };

  factory NextcloudCredentials.fromJson(Map<String, dynamic> json) =>
      NextcloudCredentials(
        serverUrl: json['serverUrl'] as String,
        loginName: json['loginName'] as String,
        appPassword: json['appPassword'] as String,
        userId: json['userId'] as String?,
      );
}

class LoginFlowResult {
  final String loginUrl;
  final String pollEndpoint;
  final String pollToken;

  const LoginFlowResult({
    required this.loginUrl,
    required this.pollEndpoint,
    required this.pollToken,
  });
}

/// A sign-in the server granted that this device could not store. A Login Flow
/// v2 grant is handed out once, so polling again cannot recover it.
class CredentialStorageException implements Exception {
  final Object cause;

  const CredentialStorageException(this.cause);

  @override
  String toString() => 'CredentialStorageException: $cause';
}

/// A write the server answered by sending it somewhere else.
class ServerRedirect {
  /// Where the server pointed, or null when it sent no usable `Location`.
  final Uri? target;

  /// The server address that would have reached [target] directly — the one
  /// to sign in against from now on — or null when [target] does not reveal it.
  final String? serverUrl;

  const ServerRedirect({this.target, this.serverUrl});
}

class AuthService {
  AuthService._();
  static final AuthService instance = AuthService._();

  static const _credentialsKey = 'nextcloud_credentials';
  final _storage = secureStorage;

  NextcloudCredentials? _credentials;
  NextcloudCredentials? get credentials => _credentials;
  bool get isLoggedIn => _credentials != null;

  /// The signed-in account's user id as far as it is known: the id the server
  /// named, else the login name, which is the same for ordinary logins.
  String? get knownUserId => _credentials?.userId ?? _credentials?.loginName;

  /// How long a `401` must stand before it is shown. A proxy, a server
  /// misconfiguration or a mid-request upgrade can produce a single one, and a
  /// banner that appears and vanishes is worse than one that never appeared.
  static const _unauthorizedGrace = Duration(seconds: 3);

  /// True while the server is rejecting the stored credential. Both surfaces
  /// degrade on this rather than signing out: the caches stay readable and the
  /// sync queue holds, so a revocation costs the user nothing they can't
  /// recover by signing in again.
  final ValueNotifier<bool> isUnauthorized = ValueNotifier(false);

  Timer? _unauthorizedTimer;

  /// Called by [ApiClient] on every `401`. A revoked password answers every
  /// request this way, so nothing will clear the timer and the state stands.
  ///
  /// A rejection with no credential behind it describes nothing: signing out
  /// revokes the password server-side, and whatever was already in flight
  /// answers `401` once there is no longer a session to call expired.
  void reportUnauthorized() {
    if (_credentials == null) return;
    if (isUnauthorized.value || _unauthorizedTimer != null) return;
    _unauthorizedTimer = Timer(_unauthorizedGrace, () {
      _unauthorizedTimer = null;
      isUnauthorized.value = true;
    });
  }

  /// Called by [ApiClient] on every response the server did not reject. Any
  /// success proves the credential works, which is what makes the state
  /// trustworthy — counting consecutive failures would not, since the app
  /// issues requests concurrently and one revocation produces a burst of them.
  void reportAuthorized() {
    if (_unauthorizedTimer == null && !isUnauthorized.value) return;
    _clearUnauthorized();
  }

  void _clearUnauthorized() {
    _unauthorizedTimer?.cancel();
    _unauthorizedTimer = null;
    isUnauthorized.value = false;
  }

  /// Set while the server answers writes with a redirect. `package:http`
  /// follows one only for a read, so the saved address keeps reading fine while
  /// every change bounces — typically `http://` on a server that moved to
  /// `https://`, or a host that canonicalises to another name.
  final ValueNotifier<ServerRedirect?> serverRedirect = ValueNotifier(null);

  /// Called by [ApiClient] when a write to [request] is answered with a
  /// redirect to [location].
  void reportRedirect(Uri request, String? location) {
    final creds = _credentials;
    if (creds == null) return;
    final target = location == null ? null : request.resolve(location);
    serverRedirect.value = ServerRedirect(
      target: target,
      serverUrl: target == null
          ? null
          : serverUrlAfterRedirect(creds.serverUrl, request, target),
    );
  }

  /// Called by [ApiClient] when a write lands, which disproves a standing
  /// redirect.
  void reportWriteLanded() {
    if (serverRedirect.value != null) serverRedirect.value = null;
  }

  /// Switch the saved session to the address the server redirected to. The
  /// credential is unchanged: an app password belongs to the account, not to
  /// the address it was issued through.
  Future<bool> adoptRedirectedServerUrl() async {
    final creds = _credentials;
    final url = serverRedirect.value?.serverUrl;
    if (creds == null || url == null) return false;
    await _saveCredentials(
      NextcloudCredentials(
        serverUrl: url,
        loginName: creds.loginName,
        appPassword: creds.appPassword,
        userId: creds.userId,
      ),
    );
    return true;
  }

  /// How many redirects a sign-in follows before taking the address as typed.
  static const _maxRedirects = 5;

  /// [serverUrl] after following whatever redirects the server answers it
  /// with, so a session is saved against the address writes will reach.
  ///
  /// Probes `status.php`, which every Nextcloud serves without a sign-in. A
  /// failure stops at the last address reached rather than throwing: the
  /// sign-in request that follows meets the same failure and is what reports
  /// it — including a certificate to accept, which is offered for that address.
  Future<String> resolveServerUrl(String serverUrl) async {
    var current = serverUrl;
    final client = HttpPool.shared.client;
    try {
      for (var hop = 0; hop < _maxRedirects; hop++) {
        final probe = Uri.parse('$current/status.php');
        final request = http.Request('GET', probe)
          ..followRedirects = false
          ..headers['User-Agent'] = _userAgent;
        final response = await client.send(request).timeout(_requestTimeout);
        await response.stream.drain<void>();
        final location = response.headers['location'];
        final status = response.statusCode;
        if (status < 300 || status >= 400 || location == null) return current;
        final next = serverUrlAfterRedirect(
          current,
          probe,
          probe.resolve(location),
        );
        if (next == null || next == current) return current;
        current = next;
      }
      return current;
    } catch (e) {
      debugPrint('[AuthService] Server address probe failed: $e');
      return current;
    }
  }

  /// First day of week from Nextcloud user settings.
  /// 0 = Sunday, 1 = Monday, ..., 6 = Saturday.
  int _firstDayOfWeek = _firstDayFromLocale();
  int get firstDayOfWeek => _firstDayOfWeek;

  String? _displayName;
  String? get displayName => _displayName;

  /// Language code from the Nextcloud user profile (e.g. "en", "he").
  String? _serverLanguage;
  String? get serverLanguage => _serverLanguage;

  /// Loads cached credentials only — no network. Callers that need fresh
  /// [firstDayOfWeek] or [serverLanguage] should call [refreshUserState]
  /// (typically in the background) once the app has started. The cached
  /// values themselves are seeded by [hydrateFromCache].
  Future<void> loadCredentials() async {
    // Runs on the pre-first-frame startup path (main() awaits it). A corrupt
    // or version-incompatible stored credential — or a secure store that
    // refuses to decrypt at all — must degrade to logged-out rather than
    // throw: an unhandled error here aborts main() before runApp() and
    // freezes the splash. The stored value is left alone, so a store that
    // recovers still has it.
    try {
      final json = await _storage.read(key: _credentialsKey);
      if (json == null) return;
      _credentials = NextcloudCredentials.fromJson(jsonDecode(json));
    } catch (e) {
      debugPrint('[AuthService] Failed to read stored credentials: $e');
    }
  }

  /// Seed in-memory user-profile state from [PrefsService]'s cache. Call
  /// once [PrefsService.load] has completed — gives the app correct
  /// `displayName`, `serverLanguage`, and `firstDayOfWeek` immediately,
  /// without waiting for [refreshUserState] to finish.
  void hydrateFromCache() {
    final prefs = PrefsService.instance;
    _displayName = prefs.displayName;
    _serverLanguage = prefs.serverLanguage;
    final cachedFirstDay = prefs.firstDayOfWeek;
    if (cachedFirstDay != null) _firstDayOfWeek = cachedFirstDay;
  }

  /// Background refresh of values derived from the Nextcloud user profile
  /// and per-app prefs. Safe to fire-and-forget after [loadCredentials].
  /// Fresh values are written back to [PrefsService] so the next cold start
  /// can paint with them immediately.
  Future<void> refreshUserState() async {
    if (_credentials == null) return;
    await Future.wait([fetchUserPrefs(), fetchUserProfile()]);
    await Future.wait([
      PrefsService.instance.setUserProfileCache(
        displayName: _displayName,
        serverLanguage: _serverLanguage,
      ),
      PrefsService.instance.setFirstDayOfWeekCache(_firstDayOfWeek),
    ]);
  }

  /// Nextcloud's own OCS API, beside the Pantry app's.
  static const _cloudApi = ApiClient(basePath: '/ocs/v2.php/cloud');

  Future<Map<String, dynamic>?> _getUser() =>
      _cloudApi.get<Map<String, dynamic>?, Map<String, dynamic>?>(
        '/user',
        fromJson: (data) => data,
      );

  /// The signed-in account's user id, asked of the server once and kept with
  /// the credential from then on. Throws what the request throws when it is
  /// not known yet and the server cannot be asked.
  Future<String> accountUserId() async {
    final creds = _credentials;
    if (creds == null) throw StateError('Not authenticated');
    final cached = creds.userId;
    if (cached != null) return cached;
    final id = (await _getUser())?['id'];
    if (id is! String || id.isEmpty) {
      throw const ApiException(0, 'The server did not name the account');
    }
    await _rememberUserId(creds, id);
    return id;
  }

  /// Keeps [id] only while [creds] is still the session's: a sign-out racing
  /// the request must not bring the credential back.
  Future<void> _rememberUserId(NextcloudCredentials creds, String id) async {
    if (!identical(_credentials, creds) || creds.userId == id) return;
    await _persistCredentials(creds.withUserId(id));
  }

  Future<void> fetchUserProfile() async {
    final creds = _credentials;
    if (creds == null) return;
    try {
      final userData = await _getUser();
      final id = userData?['id'];
      if (id is String && id.isNotEmpty) await _rememberUserId(creds, id);
      _displayName =
          userData?['display-name'] as String? ??
          userData?['displayname'] as String?;
      // Nextcloud returns language as e.g. "en", "he", "en_GB"
      final lang = userData?['language'] as String?;
      if (lang != null && lang.isNotEmpty) {
        // Normalize "en_GB" → "en"
        _serverLanguage = lang.split(RegExp(r'[_-]')).first.toLowerCase();
      }
    } catch (e) {
      debugPrint('[AuthService] Failed to fetch user profile: $e');
    }
  }

  static String get _userAgent => 'Pantry (${PlatformInfo.displayName})';

  Future<void>? _userPrefsFetch;

  /// Fetches the account-scoped Pantry prefs and caches them in
  /// [PrefsService]. Concurrent callers share one request: both startup and
  /// the home screen want these, and they race.
  Future<void> fetchUserPrefs() => _userPrefsFetch ??= _fetchUserPrefs()
      .whenComplete(() => _userPrefsFetch = null);

  Future<void> _fetchUserPrefs() async {
    if (_credentials == null) return;
    try {
      final prefs = await ApiClient.instance
          .get<Map<String, dynamic>?, Map<String, dynamic>?>(
            '/prefs',
            fromJson: (data) => data,
          );
      final firstDay = prefs?['firstDayOfWeek'] as int?;
      _firstDayOfWeek = (firstDay != null && firstDay >= 0)
          ? firstDay
          : _firstDayFromLocale();
      // The house the account last opened anywhere — the web app writes it
      // too. Whether it overrules the house this device is already on is
      // the user's call; see [PrefsService.syncLastHouse].
      final lastHouse = prefs?['lastHouseId'] as int?;
      if (lastHouse != null) {
        await PrefsService.instance.adoptLastHouseId(lastHouse);
      }
      if (prefs != null) {
        unawaited(UserPrefsService.instance.hydrate(prefs));
      }
    } catch (e) {
      // The first day of week stays as cached (or the locale's, before any
      // fetch has landed): [refreshUserState] writes it back to the cache, so
      // falling back here would swap the account's day for the locale's on
      // every offline launch.
      debugPrint('[AuthService] Failed to fetch user prefs: $e');
    }
  }

  /// Publish the house this device just opened to the account, for the other
  /// devices following it. A failure is swallowed: the house is open either
  /// way, and the local pref — which is what this device reads back — has
  /// already been written.
  Future<void> publishLastHouseId(int houseId) async {
    if (_credentials == null) return;
    try {
      await ApiClient.instance.put<Map<String, dynamic>, void>(
        '/prefs',
        body: {'lastHouseId': houseId},
        fromJson: (_) {},
      );
    } catch (e) {
      debugPrint('[AuthService] Failed to publish last house: $e');
    }
  }

  /// Derives the first day of week from the device locale.
  /// Returns 0 = Sunday, 1 = Monday, ..., 6 = Saturday.
  static int _firstDayFromLocale() {
    final tag = ui.PlatformDispatcher.instance.locale.toLanguageTag();
    final region = _regionFromLocale(tag);

    // Countries/regions where Sunday is the first day of week
    const sundayFirst = {
      'US',
      'CA',
      'BR',
      'JP',
      'KR',
      'TW',
      'IL',
      'SA',
      'AE',
      'BH',
      'DZ',
      'EG',
      'IQ',
      'JO',
      'KW',
      'LY',
      'OM',
      'QA',
      'SY',
      'YE',
      'AG',
      'AS',
      'BD',
      'BZ',
      'BT',
      'BO',
      'BS',
      'BW',
      'CO',
      'DM',
      'DO',
      'ET',
      'GU',
      'GT',
      'GY',
      'HK',
      'HN',
      'ID',
      'IN',
      'JM',
      'KE',
      'KH',
      'LA',
      'MH',
      'MM',
      'MO',
      'MT',
      'MX',
      'MZ',
      'NI',
      'NP',
      'PA',
      'PE',
      'PH',
      'PK',
      'PR',
      'PT',
      'PY',
      'SG',
      'SV',
      'TH',
      'TT',
      'UM',
      'VE',
      'VI',
      'WS',
      'ZA',
      'ZW',
    };

    // Countries where Saturday is the first day
    const saturdayFirst = {'AF', 'IR'};

    if (region != null) {
      if (sundayFirst.contains(region)) return 0;
      if (saturdayFirst.contains(region)) return 6;
    }

    // Default: Monday
    return 1;
  }

  static String? _regionFromLocale(String tag) {
    // Handle both "en_US" and "en-US" formats
    final parts = tag.split(RegExp(r'[_-]'));
    if (parts.length >= 2) {
      final candidate = parts[1].toUpperCase();
      if (candidate.length == 2) return candidate;
    }
    return null;
  }

  /// Bounds every login-path request so an unreachable or silent server
  /// surfaces a timeout error instead of leaving the UI spinning forever.
  static const _requestTimeout = Duration(seconds: 20);

  Future<LoginFlowResult> initiateLoginFlow(String serverUrl) async {
    final url = '$serverUrl/index.php/login/v2';
    final response = await http
        .post(Uri.parse(url), headers: {'User-Agent': _userAgent})
        .timeout(_requestTimeout);

    if (response.statusCode != 200) {
      throw Exception('Failed to initiate login flow: ${response.statusCode}');
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final poll = data['poll'] as Map<String, dynamic>;

    return LoginFlowResult(
      loginUrl: data['login'] as String,
      pollEndpoint: poll['endpoint'] as String,
      pollToken: poll['token'] as String,
    );
  }

  /// Manual login fallback: verify a user-supplied app password against the
  /// server and persist it. Unlike [initiateLoginFlow], every request here
  /// goes through the app's own [http] client, so it honors any pinned
  /// self-signed certificate and never opens a browser — the only way in for
  /// servers whose login page the system browser refuses (self-signed cert,
  /// awkward VPN routing, etc.). Returns null if the credentials are rejected.
  Future<NextcloudCredentials?> loginWithAppPassword(
    String serverUrl,
    String loginName,
    String appPassword,
  ) async {
    final creds = NextcloudCredentials(
      serverUrl: serverUrl,
      loginName: loginName,
      appPassword: appPassword,
    );
    final uri = Uri.parse('$serverUrl/ocs/v2.php/cloud/user');
    final response = await http
        .get(
          uri,
          headers: {
            ...creds.basicAuthHeaders,
            'Accept': 'application/json',
            'User-Agent': _userAgent,
          },
        )
        .timeout(_requestTimeout);
    if (response.statusCode != 200) return null;
    await _saveSignIn(creds);
    return creds;
  }

  Future<NextcloudCredentials?> pollLoginFlow(
    String serverUrl,
    LoginFlowResult flow,
  ) async {
    debugPrint('[AuthService] Polling ${flow.pollEndpoint}');
    final response = await HttpPool.shared.client.post(
      Uri.parse(flow.pollEndpoint),
      body: {'token': flow.pollToken},
    );

    debugPrint('[AuthService] Poll response: ${response.statusCode}');
    debugPrint('[AuthService] Poll body: ${response.body}');

    if (response.statusCode == 404) {
      return null; // Not yet authenticated
    }

    if (response.statusCode != 200) {
      throw Exception('Poll failed: ${response.statusCode} - ${response.body}');
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    debugPrint('[AuthService] Poll data keys: ${data.keys.toList()}');
    // The address is the one the browser signed in through, which a server
    // behind a proxy can report as one it then redirects away from.
    final creds = NextcloudCredentials(
      serverUrl: await resolveServerUrl(
        normalizeServerUrl(data['server'] as String),
      ),
      loginName: data['loginName'] as String,
      appPassword: data['appPassword'] as String,
    );

    debugPrint('[AuthService] Got credentials for ${creds.loginName}');
    await _saveSignIn(creds);
    return creds;
  }

  /// Saves a fresh sign-in, recovering a secure store that can no longer be
  /// decrypted, and throws [CredentialStorageException] if it still fails —
  /// leaving the device signed out rather than signed in for one run only.
  Future<void> _saveSignIn(NextcloudCredentials creds) async {
    try {
      await _saveCredentials(creds);
      return;
    } catch (e) {
      debugPrint('[AuthService] Failed to save sign-in: $e');
      if (!await resetUnreadableSecureStorage()) {
        _credentials = null;
        throw CredentialStorageException(e);
      }
    }
    try {
      await _saveCredentials(creds);
    } catch (e) {
      _credentials = null;
      throw CredentialStorageException(e);
    }
  }

  Future<void> _saveCredentials(NextcloudCredentials creds) async {
    _clearUnauthorized();
    serverRedirect.value = null;
    await _persistCredentials(creds);
  }

  Future<void> _persistCredentials(NextcloudCredentials creds) async {
    _credentials = creds;
    await _storage.write(
      key: _credentialsKey,
      value: jsonEncode(creds.toJson()),
    );
  }

  /// Take on a credential obtained somewhere other than this device's own
  /// sign-in — a watch receiving its phone's over the Data Layer.
  Future<void> adoptCredentials(NextcloudCredentials creds) =>
      _saveCredentials(creds);

  /// Forget the session on this device, and by default revoke the app
  /// password server-side so it cannot be used again.
  ///
  /// Pass `revoke: false` to forget it locally and leave the password valid.
  /// A watch and its phone share one app password, so a watch that revoked on
  /// its way out would sign the phone out with it — there is no way to say
  /// "only me" to the server, so a device that cannot revoke alone settles for
  /// forgetting.
  Future<void> logout({bool revoke = true}) async {
    if (revoke && _credentials != null) {
      try {
        final uri = Uri.parse(
          '${_credentials!.serverUrl}/ocs/v2.php/core/apppassword',
        );
        await HttpPool.shared.client.delete(
          uri,
          headers: _credentials!.basicAuthHeaders,
        );
      } catch (e) {
        debugPrint('Failed to revoke app password: $e');
      }
    }
    _credentials = null;
    _clearUnauthorized();
    serverRedirect.value = null;
    await _storage.delete(key: _credentialsKey);
  }
}
