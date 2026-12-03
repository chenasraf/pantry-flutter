import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantry/utils/form_factor.dart';
import 'package:pantry/widgets/adaptive_panel.dart';

import '../helpers/test_app.dart';

void main() {
  tearDown(() => InputKindService.instance.debugForced = null);

  Future<void> openForm(WidgetTester tester, Size size, InputKind kind) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    InputKindService.instance.debugForced = kind;
    await tester.pumpWidget(
      wrapForTest(
        Builder(
          builder: (context) => TextButton(
            onPressed: () => showSheetOrDialog<void>(
              context,
              builder: (_) => const Text('Form'),
            ),
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  testWidgets('a form rises in a sheet on a narrow touch screen', (
    tester,
  ) async {
    await openForm(tester, const Size(400, 800), InputKind.touch);

    expect(find.byType(BottomSheet), findsOneWidget);
    expect(find.byType(Dialog), findsNothing);
  });

  testWidgets('a form opens as a dialog on a wide window', (tester) async {
    await openForm(tester, const Size(1200, 800), InputKind.touch);

    expect(find.byType(Dialog), findsOneWidget);
    expect(find.byType(BottomSheet), findsNothing);
  });

  testWidgets('with a pointer, a form opens as a dialog at any width', (
    tester,
  ) async {
    await openForm(tester, const Size(400, 800), InputKind.pointer);

    expect(find.byType(Dialog), findsOneWidget);
  });
}
