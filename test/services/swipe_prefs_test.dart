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

  test('each swipe setting starts on its default', () {
    expect(prefs.swipeAction('checklist_right'), 'done');
    expect(prefs.swipeAction('checklist_left'), 'delete');
    expect(prefs.swipeAction('inventory_right'), 'renew');
    expect(prefs.swipeAction('inventory_left'), 'delete');
    expect(prefs.swipeAction('shopping_right'), 'none');
  });

  test('a choice is kept across a reload, per screen and side', () async {
    await prefs.setSwipeAction('checklist_right', 'edit');
    await prefs.setSwipeAction('inventory_left', 'archive');
    await prefs.load();

    expect(prefs.swipeAction('checklist_right'), 'edit');
    expect(prefs.swipeAction('inventory_left'), 'archive');
    expect(prefs.swipeAction('inventory_right'), 'renew');
  });

  test('a choice a side does not offer is ignored', () async {
    await prefs.setSwipeAction('checklist_left', 'edit');
    await prefs.setSwipeAction('shopping_right', 'renew');

    expect(prefs.swipeAction('checklist_left'), 'delete');
    expect(prefs.swipeAction('shopping_right'), 'none');
  });

  group('tap and long-press per area', () {
    test('notes and photos open on tap and show the menu on long-press', () {
      expect(prefs.gestureAction('notes_tap'), 'open');
      expect(prefs.gestureAction('notes_long_press'), 'menu');
      expect(prefs.gestureAction('photos_tap'), 'open');
      expect(prefs.gestureAction('photos_long_press'), 'menu');
    });

    test(
      'changing long-press in notes leaves lists and photos alone',
      () async {
        await prefs.setGestureAction('notes_long_press', 'select');
        await prefs.load();

        expect(prefs.gestureAction('notes_long_press'), 'select');
        expect(prefs.gestureAction('photos_long_press'), 'menu');
        expect(prefs.defaultItemLongPressAction, 'menu');
      },
    );

    test('a choice an area does not offer is ignored', () async {
      await prefs.setGestureAction('photos_tap', 'edit');

      expect(prefs.gestureAction('photos_tap'), 'open');
    });
  });
}
