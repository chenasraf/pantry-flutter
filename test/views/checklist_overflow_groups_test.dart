import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/services/prefs_service.dart';
import 'package:pantry_core/services/server_version_service.dart';
import 'package:pantry_core/utils/version.dart';
import 'package:pantry/views/checklists/checklists_body_controller.dart';
import 'package:pantry/views/checklists/checklists_controller.dart';
import 'package:pantry/widgets/overflow_grid.dart';
import 'package:pantry/widgets/overflow_menu.dart';

import 'package:pantry/utils/form_factor.dart';

import '../helpers/test_app.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const secureStorage = MethodChannel(
    'plugins.it_nomads.com/flutter_secure_storage',
  );
  final storage = <String, String>{};

  late ChecklistsController domain;
  late ChecklistsBodyController body;

  setUp(() {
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
    ServerVersionService.instance.debugSeed(
      pantryVersion: Version.parse('0.25.0'),
    );
    domain = ChecklistsController(houseId: 1);
    body = ChecklistsBodyController(
      domain: domain,
      scrollController: null,
      appBarSpecHolder: null,
    );
  });

  tearDown(() async {
    body.dispose();
    domain.dispose();
    await PrefsService.instance.clear();
    ServerVersionService.instance.debugSeed();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(secureStorage, null);
  });

  test('groups keep their order and drop the empty ones', () {
    final ids = body.overflowGroups().map((g) => g.id).toList();

    // No list is open, so the list's own actions aren't offered.
    expect(ids, containsAllInOrder(['view', 'shopping']));
    expect(ids, isNot(contains('list')));
    expect(ids, isNot(contains('select')));
  });

  test('the grid inlines sort choices; the list collapses them to one row', () {
    final grid = body.overflowGroups().firstWhere((g) => g.id == 'view');
    expect(grid.entries.whereType<OverflowRadioAction>(), isNotEmpty);

    final list = body.overflowItems();
    expect(list.whereType<OverflowRadioAction>(), isEmpty);
    expect(
      list.whereType<OverflowAction>().map((a) => a.value),
      contains('sort'),
    );
  });

  test('the view group ends with a link to the display settings', () {
    final view = body.overflowGroups().firstWhere((g) => g.id == 'view');
    final last = view.entries.last as OverflowAction;

    expect(last.value, 'display_settings');
    expect(last.label, m.checklists.menu.moreDisplaySettings);
  });

  test('the list style heads its groups', () async {
    // With Start shopping in neither bottom button it joins history, making a
    // two-row group.
    await PrefsService.instance.setNavButton(
      'lists',
      main: true,
      value: 'none',
    );
    final headers = body.overflowItems().whereType<OverflowHeader>().map(
      (h) => h.label,
    );

    expect(headers, contains(m.checklists.menu.shopping));
  });

  test('groups on the toolbar are left out of the overflow', () {
    final values = body
        .overflowItems({'view', 'shopping'})
        .map(overflowEntryValue)
        .toList();

    expect(values, isNot(contains('sort')));
    expect(values, isNot(contains('shopping_history')));
  });

  test('the menu style persists and rejects unknown values', () async {
    final prefs = PrefsService.instance;
    expect(prefs.listMenuStyle, 'grid');

    await prefs.setListMenuStyle('list');
    await prefs.setListMenuStyle('bogus');
    await prefs.load();

    expect(prefs.listMenuStyle, 'list');
  });

  group('where the menu opens', () {
    setUp(() => InputKindService.instance.debugForced = InputKind.touch);
    tearDown(() => InputKindService.instance.debugForced = null);

    Future<void> openMenu(WidgetTester tester, Size size, String style) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await PrefsService.instance.setListMenuStyle(style);
      await tester.pumpWidget(
        wrapForTest(
          Align(
            alignment: Alignment.topRight,
            child: Builder(
              builder: (context) => IconButton(
                icon: const Icon(Icons.more_vert),
                onPressed: () => body.showOverflow(context),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.byIcon(Icons.more_vert));
      await tester.pumpAndSettle();
    }

    bool gridIsPopover(WidgetTester tester) =>
        tester.widget<OverflowGridPanel>(find.byType(OverflowGridPanel)).dense;

    testWidgets('the grid drops in a sheet on a narrow window', (tester) async {
      await openMenu(tester, const Size(400, 800), 'grid');
      expect(gridIsPopover(tester), isFalse);
    });

    testWidgets('the grid hangs from the button on a wide window', (
      tester,
    ) async {
      await openMenu(tester, const Size(1200, 800), 'grid');
      expect(gridIsPopover(tester), isTrue);
    });

    testWidgets('the list drops from the top on a narrow touch screen', (
      tester,
    ) async {
      await openMenu(tester, const Size(400, 800), 'list');
      final row = tester.getTopLeft(find.byType(OverflowSheetRow).first);
      expect(find.byType(BottomSheet), findsNothing);
      expect(row.dx, lessThan(100));
      expect(row.dy, lessThan(400));
    });

    testWidgets('with a pointer, a narrow window hangs the list from the '
        'button', (tester) async {
      InputKindService.instance.debugForced = InputKind.pointer;
      await openMenu(tester, const Size(400, 800), 'list');
      final row = tester.getTopLeft(find.byType(OverflowSheetRow).first);
      expect(row.dx, greaterThan(100));
    });

    testWidgets('the list hangs from the button on a wide window', (
      tester,
    ) async {
      await openMenu(tester, const Size(1200, 800), 'list');
      expect(find.byType(BottomSheet), findsNothing);
      expect(find.byType(OverflowSheetRow), findsWidgets);
    });
  });
}
