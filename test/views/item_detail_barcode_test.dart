import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry/views/checklists/item_detail_facts.dart';

void main() {
  testWidgets('shows the barcode left to right, even in an RTL layout', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Directionality(
          textDirection: TextDirection.rtl,
          child: Scaffold(body: BarcodeTile(barcode: '4001724819103')),
        ),
      ),
    );

    expect(
      find.text(m.checklists.viewItem.barcodeLabel.toUpperCase()),
      findsOneWidget,
    );
    final value = tester.widget<SelectableText>(find.byType(SelectableText));
    expect(value.data, '4001724819103');
    expect(value.textDirection, TextDirection.ltr);
  });
}
