import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pantry_core/services/prefs_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const secureStorage = MethodChannel(
    'plugins.it_nomads.com/flutter_secure_storage',
  );
  final storage = <String, String>{};
  final prefs = PrefsService.instance;

  setUp(() async {
    storage.clear();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(secureStorage, (call) async {
          final args = (call.arguments as Map?) ?? const {};
          switch (call.method) {
            case 'readAll':
              return Map<String, String>.from(storage);
            case 'write':
              storage[args['key'] as String] = args['value'] as String;
              return null;
            case 'delete':
              storage.remove(args['key'] as String);
              return null;
            case 'deleteAll':
              storage.clear();
              return null;
          }
          return null;
        });
    await prefs.clear();
  });

  tearDown(() async {
    await prefs.clear();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(secureStorage, null);
  });

  test(
    'defaults to the tab action on the main button and search beside it',
    () {
      for (final tab in PrefsService.navButtonTabs) {
        expect(prefs.navMainButton(tab), 'action');
        expect(prefs.navSideButton(tab), 'search');
      }
    },
  );

  test('picking what the other button holds swaps the two', () async {
    await prefs.setNavButton('lists', main: true, value: 'search');

    expect(prefs.navMainButton('lists'), 'search');
    expect(prefs.navSideButton('lists'), 'action');
  });

  test('nothing can sit in both buttons', () async {
    await prefs.setNavButton('notes', main: true, value: 'none');
    await prefs.setNavButton('notes', main: false, value: 'none');

    expect(prefs.navMainButton('notes'), 'none');
    expect(prefs.navSideButton('notes'), 'none');
  });

  test('each tab keeps its own choice', () async {
    await prefs.setNavButton('photos', main: false, value: 'none');

    expect(prefs.navSideButton('photos'), 'none');
    expect(prefs.navSideButton('notes'), 'search');
  });

  test('a turned-off Start shopping button carries over as an empty main '
      'button', () async {
    storage['start_shopping_fab_enabled'] = 'false';
    await prefs.load();

    expect(prefs.navMainButton('lists'), 'none');
    expect(prefs.navMainButton('notes'), 'action');
  });

  test('the choice survives a reload', () async {
    await prefs.setNavButton('lists', main: false, value: 'action');
    await prefs.load();

    expect(prefs.navMainButton('lists'), 'search');
    expect(prefs.navSideButton('lists'), 'action');
  });
}
