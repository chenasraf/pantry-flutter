import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/services/prefs_service.dart';
import 'package:pantry/views/checklists/item_compose_bar.dart';
import 'package:pantry/views/checklists/item_draft.dart';

import '../helpers/test_app.dart';
import '../helpers/test_models.dart';

void main() {
  const secureStorage = MethodChannel(
    'plugins.it_nomads.com/flutter_secure_storage',
  );
  final dairy = makeCategory(id: 12, name: 'Dairy');
  final bakery = makeCategory(id: 13, name: 'Bakery', sortOrder: 1);
  late List<ComposeSubmission> submitted;
  late List<ExpandedDraft> expanded;

  setUp(() {
    submitted = [];
    expanded = [];
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(secureStorage, (_) async => null);
  });

  tearDown(() async {
    await PrefsService.instance.clear();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(secureStorage, null);
  });

  /// The add bar, with a full form that [form] stands in for: it edits the
  /// draft it's given and says whether it was saved.
  Widget bar(bool Function(ExpandedDraft draft) form) => wrapForTest(
    ItemComposeBar(
      listName: 'Groceries',
      houseId: 1,
      listId: 7,
      categories: [dairy, bakery],
      initiallyFocused: true,
      onSubmit: (s) async {
        submitted.add(s);
        return true;
      },
      onExpand: (draft) async {
        expanded.add(draft);
        return form(draft);
      },
    ),
  );

  Future<void> typeAndExpand(WidgetTester tester, String text) async {
    await tester.enterText(find.byType(TextField).first, text);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip(m.checklists.compose.expand));
    await tester.pumpAndSettle();
  }

  testWidgets('expanding hands the form what was read from the typing', (
    tester,
  ) async {
    await tester.pumpWidget(bar((_) => false));
    await tester.pumpAndSettle();

    await typeAndExpand(tester, '2 L milk');

    expect(expanded.single.name, 'milk');
    expect(expanded.single.quantity, '2 L');
    expect(expanded.single.listId, 7);
  });

  testWidgets('a saved form is added as the form left it', (tester) async {
    await tester.pumpWidget(
      bar((draft) {
        draft.draft
          ..name = 'Oat milk'
          ..quantity = '1 L'
          ..categoryId = dairy.id;
        return true;
      }),
    );
    await tester.pumpAndSettle();

    await typeAndExpand(tester, '2 L milk');

    final added = submitted.single;
    expect(added.name, 'Oat milk');
    expect(added.quantity, '1 L');
    expect(added.categoryId, dairy.id);
    expect(find.text('2 L milk'), findsNothing);
  });

  testWidgets('a cancelled form adds nothing and keeps the typing', (
    tester,
  ) async {
    await tester.pumpWidget(bar((_) => false));
    await tester.pumpAndSettle();

    await typeAndExpand(tester, '2 L milk');

    expect(submitted, isEmpty);
    expect(find.text('2 L milk'), findsOneWidget);
  });
}
