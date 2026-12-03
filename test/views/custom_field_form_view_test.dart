import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantry/views/checklists/item_form_fields.dart';
import 'package:pantry/views/custom_fields/custom_field_form_view.dart';
import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/custom_field.dart';

import '../helpers/test_app.dart';

void main() {
  Future<List<CustomFieldFormResult?>> open(
    WidgetTester tester, {
    FieldDefinition? initial,
  }) async {
    final results = <CustomFieldFormResult?>[];
    await tester.pumpWidget(
      wrapForTest(
        Builder(
          builder: (context) => TextButton(
            onPressed: () async => results.add(
              await Navigator.of(context).push<CustomFieldFormResult>(
                MaterialPageRoute(
                  builder: (_) => CustomFieldFormView(
                    houseId: 1,
                    lists: const [],
                    initial: initial,
                  ),
                ),
              ),
            ),
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    return results;
  }

  DockedSaveBar saveBar(WidgetTester tester) =>
      tester.widget<DockedSaveBar>(find.byType(DockedSaveBar));

  testWidgets('a new field saves once it has a name', (tester) async {
    final results = await open(tester);

    expect(find.text(m.customFields.addTitle), findsOneWidget);
    expect(saveBar(tester).onSave, isNull);
    expect(find.byTooltip(m.common.delete), findsNothing);

    await tester.enterText(find.byType(TextField).first, 'Best before');
    await tester.pump();
    await tester.pump();
    expect(saveBar(tester).onSave, isNotNull);

    saveBar(tester).onSave!();
    await tester.pumpAndSettle();

    final saved = results.single as CustomFieldSaved;
    expect(saved.draft.name, 'Best before');
  });

  testWidgets('an existing field can be deleted from its form', (tester) async {
    final results = await open(
      tester,
      initial: FieldDefinition(
        id: 4,
        houseId: 1,
        name: 'Brand',
        type: FieldType.text,
        sortOrder: 0,
        createdAt: 0,
        updatedAt: 0,
      ),
    );

    expect(find.text(m.customFields.editTitle), findsOneWidget);
    await tester.tap(find.byTooltip(m.common.delete));
    await tester.pumpAndSettle();

    expect(results.single, isA<CustomFieldDeleted>());
  });
}
