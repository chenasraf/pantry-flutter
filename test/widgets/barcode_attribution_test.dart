import 'package:material_ui/material_ui.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantry/views/checklists/barcode_attribution.dart';

void main() {
  testWidgets('names and links every Open Facts database', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: BarcodeAttribution())),
    );

    expect(find.textContaining('does not own or control'), findsOneWidget);
    // The private-use split markers must never leak into the rendered text.
    expect(find.textContaining('\u{E000}'), findsNothing);
    expect(find.textContaining('\u{E001}'), findsNothing);

    final rich = tester.widget<Text>(find.byType(Text)).textSpan! as TextSpan;
    final links = [
      for (final span in rich.children!.cast<TextSpan>())
        if (span.recognizer is TapGestureRecognizer) span.text,
    ];
    expect(links, [
      'Open Food Facts',
      'Open Beauty Facts',
      'Open Products Facts',
    ]);
  });
}
