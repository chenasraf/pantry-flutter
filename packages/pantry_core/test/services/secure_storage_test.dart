import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantry_core/services/secure_storage.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const channel = MethodChannel('plugins.it_nomads.com/flutter_secure_storage');
  final stored = <String, String>{};

  setUp(() {
    stored.clear();
    resetSecureStorageMigration();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
          final args = (call.arguments as Map).cast<String, Object?>();
          final key = args['key'] as String?;
          switch (call.method) {
            case 'write':
              stored[key!] = args['value']! as String;
            case 'read':
              return stored[key];
            case 'readAll':
              return Map<String, String>.of(stored);
            case 'delete':
              stored.remove(key);
          }
          return null;
        });
  });

  tearDown(() {
    debugDefaultTargetPlatformOverride = null;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  const credentials = '{"server":"https://cloud.example","pass":"a\\"b"}';

  group('on Linux', () {
    setUp(() => debugDefaultTargetPlatformOverride = TargetPlatform.linux);

    test('stores values without quotes or backslashes', () async {
      await secureStorage.write(key: 'creds', value: credentials);

      expect(stored['creds'], isNot(contains('"')));
      expect(stored['creds'], isNot(contains(r'\')));
      expect(await secureStorage.read(key: 'creds'), credentials);
      expect(await secureStorage.readAll(), {'creds': credentials});
    });

    test('reads and re-encodes values stored unencoded', () async {
      stored['creds'] = credentials;
      stored['theme'] = 'dark';

      expect(await secureStorage.read(key: 'creds'), credentials);
      expect(stored['creds'], encodeKeyringSafe(credentials));
      expect(stored['theme'], encodeKeyringSafe('dark'));
      expect(await secureStorage.readAll(), {
        'creds': credentials,
        'theme': 'dark',
      });
    });

    test('round-trips non-ASCII text', () async {
      await secureStorage.write(key: 'name', value: 'מקרר ✓');
      expect(await secureStorage.read(key: 'name'), 'מקרר ✓');
    });
  });

  test('stores values as given on other platforms', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    await secureStorage.write(key: 'creds', value: credentials);
    expect(stored['creds'], credentials);
    expect(await secureStorage.read(key: 'creds'), credentials);
  });
}
