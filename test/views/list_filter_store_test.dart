import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantry/views/checklists/list_filter_store.dart';
import 'package:pantry_core/models/list_kind.dart';
import 'package:pantry_core/services/prefs_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const secureStorage = MethodChannel(
    'plugins.it_nomads.com/flutter_secure_storage',
  );
  final store = ListFilterStore.instance;
  final prefs = PrefsService.instance;
  final view = Object();

  setUp(() async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(secureStorage, (_) async => null);
    await prefs.clear();
    store
      ..watch(view, () {})
      ..useHouse(1);
  });

  tearDown(() async {
    store.unwatch(view);
    await prefs.clear();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(secureStorage, null);
  });

  test('checklists and inventories keep their own filters by default', () {
    store.filtersFor(ListKind.checklist).categoryIds.add(3);

    expect(store.filtersFor(ListKind.inventory).categoryIds, isEmpty);
    expect(store.filtersFor(ListKind.checklist).categoryIds, {3});
  });

  test(
    'shared, one set applies to both, starting from the one on screen',
    () async {
      store.filtersFor(ListKind.inventory).labelIds.add(5);
      await prefs.setListFiltersShared(true);

      expect(store.filtersFor(ListKind.inventory).labelIds, {5});
      store.filtersFor(ListKind.inventory).storeIds.add(9);
      expect(store.filtersFor(ListKind.checklist).storeIds, {9});
    },
  );

  test('going back to separate restores each kind its own', () async {
    store.filtersFor(ListKind.checklist).categoryIds.add(3);
    await prefs.setListFiltersShared(true);
    store.filtersFor(ListKind.checklist).categoryIds.add(4);
    await prefs.setListFiltersShared(false);

    expect(store.filtersFor(ListKind.checklist).categoryIds, {3});
    expect(store.filtersFor(ListKind.inventory).categoryIds, isEmpty);
  });

  test('another house starts with no filters', () {
    store.filtersFor(ListKind.checklist).categoryIds.add(3);
    store.useHouse(2);

    expect(store.filtersFor(ListKind.checklist).categoryIds, isEmpty);
  });

  test('other views hear of a change only while filters are shared', () async {
    final other = Object();
    var heard = 0;
    store.watch(other, () => heard++);
    addTearDown(() => store.unwatch(other));

    store.changed(view);
    expect(heard, 0);

    await prefs.setListFiltersShared(true);
    store.changed(view);
    store.changed(other);
    expect(heard, 1);
  });
}
