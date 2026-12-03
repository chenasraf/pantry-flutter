import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/checklist.dart';
import 'package:pantry_core/services/prefs_service.dart';
import 'package:pantry_core/sync/sync_manager.dart';
import 'package:pantry/views/checklists/checklists_controller.dart';
import 'package:pantry/views/checklists/item_form_view.dart';
import 'package:pantry/widgets/markdown_editor.dart';

import '../helpers/test_models.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const secureStorage = MethodChannel(
    'plugins.it_nomads.com/flutter_secure_storage',
  );
  late ChecklistsController controller;

  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(secureStorage, (_) async => null);
    SyncManager.instance.setOnline(false);
    controller = ChecklistsController(houseId: 1);
  });

  tearDown(() async {
    controller.dispose();
    await PrefsService.instance.clear();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(secureStorage, null);
  });

  Future<void> pumpForm(WidgetTester tester, {ListItem? item}) async {
    tester.view.physicalSize = const Size(500, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ChangeNotifierProvider<PrefsService>.value(
        value: PrefsService.instance,
        child: MaterialApp(
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
            FlutterQuillLocalizations.delegate,
          ],
          home: ItemFormView(controller: controller, item: item),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Finder chip(String label) => find.widgetWithText(ActionChip, label);

  testWidgets('a new plain item starts with the core fields and the chips', (
    tester,
  ) async {
    await pumpForm(tester);

    expect(
      find.text(m.checklists.itemForm.addDetails.toUpperCase()),
      findsOneWidget,
    );
    expect(find.byType(MarkdownEditor), findsNothing);
    expect(chip(m.checklists.itemForm.description), findsOneWidget);
    expect(chip(m.checklists.itemForm.image), findsOneWidget);
    expect(
      find.text(m.checklists.itemForm.category.toUpperCase()),
      findsOneWidget,
    );
  });

  testWidgets('a chip adds its section and leaves the row', (tester) async {
    await pumpForm(tester);

    await tester.tap(chip(m.checklists.itemForm.description));
    await tester.pumpAndSettle();

    expect(find.byType(MarkdownEditor), findsOneWidget);
    expect(chip(m.checklists.itemForm.description), findsNothing);
  });

  testWidgets('an item with a description shows it straight away', (
    tester,
  ) async {
    await pumpForm(
      tester,
      item: makeListItem(name: 'Milk', description: 'Oat, not dairy'),
    );

    expect(find.byType(MarkdownEditor), findsOneWidget);
    expect(chip(m.checklists.itemForm.description), findsNothing);
  });
}
