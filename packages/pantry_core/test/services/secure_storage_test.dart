import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:pantry_core/services/auth_service.dart';
import 'package:pantry_core/services/cert_trust_service.dart';
import 'package:pantry_core/services/prefs_service.dart';
import 'package:pantry_core/services/secure_storage.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const channel = MethodChannel('plugins.it_nomads.com/flutter_secure_storage');

  void mockFailingStore() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          channel,
          (call) async => throw PlatformException(
            code: 'Exception encountered',
            message: 'javax.crypto.BadPaddingException',
          ),
        );
  }

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  test('android never resets the store on error', () {
    expect(secureStorage.aOptions.toMap()['resetOnError'], 'false');
  });

  test(
    'a store that will not decrypt leaves the app logged out, not reset',
    () async {
      mockFailingStore();

      await AuthService.instance.loadCredentials();
      await PrefsService.instance.load();
      await CertTrustService.instance.load();

      expect(AuthService.instance.isLoggedIn, isFalse);
      expect(PrefsService.instance.lastHouseId, isNull);
    },
  );

  group('signing in to a store that will not decrypt', () {
    http.Client acceptsCredentials() =>
        MockClient((_) async => http.Response('{}', 200));

    Future<NextcloudCredentials?> signIn() => http.runWithClient(
      () => AuthService.instance.loginWithAppPassword(
        'https://cloud.example.com',
        'alice',
        'app-password',
      ),
      acceptsCredentials,
    );

    /// A store whose writes fail until a `resetOnError` call wipes it, as an
    /// Android store restored without its Keystore key does.
    List<MethodCall> mockStore({required String upgradeState}) {
      final calls = <MethodCall>[];
      var wiped = false;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (call) async {
            calls.add(call);
            final options = (call.arguments as Map)['options'] as Map;
            switch (call.method) {
              case 'checkUpgradeStatus':
                return {'state': upgradeState, 'reason': 'decryptFailed'};
              case 'deleteAll' when options['resetOnError'] == 'true':
                wiped = true;
                return null;
              case 'write' when wiped:
                return null;
              default:
                throw PlatformException(
                  code: 'Exception encountered',
                  message: 'javax.crypto.BadPaddingException',
                );
            }
          });
      return calls;
    }

    tearDown(() {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (_) async => null);
      return AuthService.instance.logout(revoke: false);
    });

    test('resets the store and saves the sign-in', () async {
      final calls = mockStore(upgradeState: 'legacyDataUnreadable');

      final creds = await signIn();

      expect(creds, isNotNull);
      expect(AuthService.instance.isLoggedIn, isTrue);
      expect(calls.map((c) => c.method), [
        'write',
        'checkUpgradeStatus',
        'deleteAll',
        'write',
      ]);
    });

    test('leaves a store the plugin can read alone', () async {
      final calls = mockStore(upgradeState: 'ok');

      await expectLater(signIn(), throwsA(isA<CredentialStorageException>()));

      expect(AuthService.instance.isLoggedIn, isFalse);
      expect(calls.map((c) => c.method), isNot(contains('deleteAll')));
    });
  });
}
