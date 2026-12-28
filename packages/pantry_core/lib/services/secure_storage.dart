import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// The one secure-storage handle every caller shares.
///
/// `resetOnError` is off. Left at the plugin's default, Android answers any
/// decrypt or migration fault by deleting every key the app owns — the login
/// and all ~35 preferences, including the pinned certificates that a
/// self-signed server needs to be reachable at all. A read that fails throws
/// instead, and callers degrade to "nothing stored yet": the store is left
/// intact and the user sees the sign-in screen rather than a reset app.
const FlutterSecureStorage secureStorage = _KeyringSafeStorage(
  aOptions: AndroidOptions(resetOnError: false),
);

const _keyringSafePrefix = 'b64:';

/// Encodes [value] so it holds no quote or backslash.
///
/// The Linux plugin keeps every key in one JSON-encoded keyring secret, so a
/// quote in any value becomes `\"` in that secret. An unencrypted GNOME
/// keyring (a login keyring with no password) reads a secret containing
/// backslashes back as empty once it reloads its file (GNOME/gnome-keyring
/// #147, #158), and the plugin then treats the whole store as empty.
@visibleForTesting
String encodeKeyringSafe(String value) =>
    '$_keyringSafePrefix${base64.encode(utf8.encode(value))}';

/// Reverses [encodeKeyringSafe]; a value without its prefix is returned as
/// stored, so values written before encoding was applied still read.
@visibleForTesting
String decodeKeyringSafe(String stored) {
  if (!stored.startsWith(_keyringSafePrefix)) return stored;
  try {
    return utf8.decode(
      base64.decode(stored.substring(_keyringSafePrefix.length)),
    );
  } on FormatException {
    return stored;
  }
}

bool get _encodesValues =>
    !kIsWeb && defaultTargetPlatform == TargetPlatform.linux;

/// [FlutterSecureStorage] that stores values in [encodeKeyringSafe] form on
/// Linux, and rewrites values stored unencoded the first time it is used.
class _KeyringSafeStorage extends FlutterSecureStorage {
  const _KeyringSafeStorage({super.aOptions});

  static Future<void>? _migration;

  /// One unencoded value with a quote is enough to blank the whole secret,
  /// so every such value is rewritten before anything else touches the
  /// store. A failed pass (e.g. a locked keyring) is retried on the next use.
  Future<void> _migrated() {
    if (!_encodesValues) return Future.value();
    return _migration ??= () async {
      try {
        final all = await super.readAll();
        for (final MapEntry(:key, :value) in all.entries) {
          if (value.startsWith(_keyringSafePrefix)) continue;
          await super.write(key: key, value: encodeKeyringSafe(value));
        }
      } catch (e) {
        debugPrint('[SecureStorage] Re-encoding stored values failed: $e');
        _migration = null;
      }
    }();
  }

  @override
  Future<void> write({
    required String key,
    required String? value,
    AppleOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) async {
    await _migrated();
    return super.write(
      key: key,
      value: value != null && _encodesValues ? encodeKeyringSafe(value) : value,
      iOptions: iOptions,
      aOptions: aOptions,
      lOptions: lOptions,
      webOptions: webOptions,
      mOptions: mOptions,
      wOptions: wOptions,
    );
  }

  @override
  Future<String?> read({
    required String key,
    AppleOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) async {
    await _migrated();
    final stored = await super.read(
      key: key,
      iOptions: iOptions,
      aOptions: aOptions,
      lOptions: lOptions,
      webOptions: webOptions,
      mOptions: mOptions,
      wOptions: wOptions,
    );
    return stored != null && _encodesValues
        ? decodeKeyringSafe(stored)
        : stored;
  }

  @override
  Future<Map<String, String>> readAll({
    AppleOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) async {
    await _migrated();
    final all = await super.readAll(
      iOptions: iOptions,
      aOptions: aOptions,
      lOptions: lOptions,
      webOptions: webOptions,
      mOptions: mOptions,
      wOptions: wOptions,
    );
    if (!_encodesValues) return all;
    return all.map((key, value) => MapEntry(key, decodeKeyringSafe(value)));
  }
}

/// Clears the once-per-run re-encoding pass so a test can run it again.
@visibleForTesting
void resetSecureStorageMigration() => _KeyringSafeStorage._migration = null;

/// Shares the plugin's native store with [secureStorage]. Its first call
/// initializes that store, and with `resetOnError` on a key that no longer
/// opens it wipes the data and the key and starts over.
const _resettingStorage = FlutterSecureStorage(
  aOptions: AndroidOptions(resetOnError: true),
);

/// Wipes the store if the plugin reports its data can't be decrypted, and
/// returns whether it did.
///
/// Android keeps the store's key in the Keystore, which neither a backup
/// restore nor a device transfer carries over, so data that arrives that way
/// stays undecryptable and every write fails until it is gone. Only a sign-in
/// calls this: a store that could still be read would have kept the user
/// signed in, so nothing readable is lost. Other platforms never report it.
Future<bool> resetUnreadableSecureStorage() async {
  try {
    final status = await secureStorage.checkUpgradeStatus();
    if (status.state != SecureStorageUpgradeState.legacyDataUnreadable) {
      debugPrint('[SecureStorage] Not resetting: $status');
      return false;
    }
    debugPrint('[SecureStorage] Resetting unreadable store: $status');
    await _resettingStorage.deleteAll();
    return true;
  } catch (e) {
    debugPrint('[SecureStorage] Reset failed: $e');
    return false;
  }
}
