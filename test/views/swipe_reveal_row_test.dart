import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantry/views/checklists/swipe_reveal_row.dart';

import '../helpers/test_app.dart';

void main() {
  setUp(() => SwipeRevealRow.debugPinActions = false);
  tearDown(() => SwipeRevealRow.debugPinActions = null);

  Widget row({
    VoidCallback? onEdit,
    VoidCallback? onCheck,
    bool withStart = false,
    TextDirection dir = TextDirection.ltr,
  }) => wrapForTest(
    Directionality(
      textDirection: dir,
      child: SwipeRevealRow(
        startActions: [
          if (withStart)
            SwipeAction(
              icon: Icons.check,
              label: 'Check',
              tint: Colors.white,
              background: Colors.green,
              onPressed: onCheck ?? () {},
            ),
        ],
        endActions: [
          SwipeAction(
            icon: Icons.edit,
            label: 'Edit',
            tint: Colors.white,
            background: Colors.blue,
            onPressed: onEdit ?? () {},
          ),
          SwipeAction(
            icon: Icons.delete,
            label: 'Remove',
            tint: Colors.white,
            background: Colors.red,
            onPressed: () {},
          ),
        ],
        child: const SizedBox(
          width: double.infinity,
          height: 56,
          child: Text('Milk'),
        ),
      ),
    ),
  );

  double offsetOf(WidgetTester tester) =>
      tester.state<SwipeRevealRowState>(find.byType(SwipeRevealRow)).offset;

  /// Both end actions at the normal density's width.
  const endWidth = 2 * 62.0;

  Future<void> open(WidgetTester tester, {double dx = -300}) async {
    await tester.drag(find.text('Milk'), Offset(dx, 0));
    await tester.pumpAndSettle();
    expect(offsetOf(tester), -endWidth);
  }

  testWidgets('swiping over the open buttons closes the row', (tester) async {
    await tester.pumpWidget(row());
    await open(tester);

    await tester.drag(find.text('Edit'), const Offset(300, 0));
    await tester.pumpAndSettle();

    expect(offsetOf(tester), 0);
  });

  testWidgets('in RTL, swiping over the open buttons closes the row', (
    tester,
  ) async {
    await tester.pumpWidget(row(dir: TextDirection.rtl));
    await open(tester, dx: 300);

    await tester.drag(find.text('Edit'), const Offset(-300, 0));
    await tester.pumpAndSettle();

    expect(offsetOf(tester), 0);
  });

  testWidgets('a short swipe over the buttons snaps back open', (tester) async {
    await tester.pumpWidget(row());
    await open(tester);

    await tester.drag(find.text('Edit'), const Offset(30, 0));
    await tester.pumpAndSettle();

    expect(offsetOf(tester), -endWidth);
  });

  testWidgets('tapping an open button still runs it and closes the row', (
    tester,
  ) async {
    var edited = false;
    await tester.pumpWidget(row(onEdit: () => edited = true));
    await open(tester);

    await tester.tap(find.text('Edit'));
    await tester.pumpAndSettle();

    expect(edited, isTrue);
    expect(offsetOf(tester), 0);
  });

  testWidgets('a full swipe runs the first action of that side', (
    tester,
  ) async {
    var edited = false;
    await tester.pumpWidget(row(onEdit: () => edited = true));

    await tester.drag(find.text('Milk'), const Offset(-600, 0));
    await tester.pumpAndSettle();

    expect(edited, isTrue);
    expect(offsetOf(tester), 0);
  });

  testWidgets('the first action fills with its colour once a full swipe '
      'will run it, and lets go of it when pulled back', (tester) async {
    await tester.pumpWidget(row());
    Color? fillOf(String label) => tester
        .widget<Material>(
          find
              .ancestor(of: find.text(label), matching: find.byType(Material))
              .first,
        )
        .color;

    final gesture = await tester.startGesture(
      tester.getCenter(find.text('Milk')),
    );
    await gesture.moveBy(const Offset(-20, 0));
    await gesture.moveBy(const Offset(-200, 0));
    await tester.pumpAndSettle();
    expect(fillOf('Edit'), Colors.blue);

    await gesture.moveBy(const Offset(-400, 0));
    await tester.pumpAndSettle();
    expect(fillOf('Edit'), Colors.white);

    await gesture.moveBy(const Offset(400, 0));
    await tester.pumpAndSettle();
    expect(fillOf('Edit'), Colors.blue);
    await gesture.up();
    await tester.pumpAndSettle();
  });

  testWidgets('the row moves with the swipe only when the side leads with '
      'an action that takes it away', (tester) async {
    Widget sided({required bool carries}) => wrapForTest(
      SwipeRevealRow(
        endActions: [
          SwipeAction(
            icon: Icons.delete,
            label: 'Remove',
            tint: Colors.white,
            background: Colors.red,
            carriesRow: carries,
            onPressed: () {},
          ),
        ],
        child: const SizedBox(
          width: double.infinity,
          height: 56,
          child: Text('Milk'),
        ),
      ),
    );

    for (final carries in [true, false]) {
      await tester.pumpWidget(sided(carries: carries));
      final before = tester.getTopLeft(find.text('Milk')).dx;
      final gesture = await tester.startGesture(
        tester.getCenter(find.text('Milk')),
      );
      await gesture.moveBy(const Offset(-20, 0));
      await gesture.moveBy(const Offset(-100, 0));
      await tester.pump();

      final moved = before - tester.getTopLeft(find.text('Milk')).dx;
      expect(moved, carries ? greaterThan(0) : 0, reason: 'carries: $carries');
      await gesture.moveBy(const Offset(120, 0));
      await gesture.up();
      await tester.pumpAndSettle();
    }
  });

  testWidgets('swiping the other way reveals the start side', (tester) async {
    var checked = false;
    await tester.pumpWidget(
      row(withStart: true, onCheck: () => checked = true),
    );

    await tester.drag(find.text('Milk'), const Offset(300, 0));
    await tester.pumpAndSettle();
    expect(offsetOf(tester), 62);
    expect(find.text('Check'), findsOneWidget);

    await tester.drag(find.text('Milk'), const Offset(600, 0));
    await tester.pumpAndSettle();
    expect(checked, isTrue);
  });

  testWidgets('a side with no actions does not move', (tester) async {
    await tester.pumpWidget(row());

    await tester.drag(find.text('Milk'), const Offset(300, 0));
    await tester.pumpAndSettle();

    expect(offsetOf(tester), 0);
  });

  group('with the actions pinned', () {
    setUp(() => SwipeRevealRow.debugPinActions = true);

    testWidgets('a row sized by a LayoutBuilder keeps its height', (
      tester,
    ) async {
      await tester.pumpWidget(
        wrapForTest(
          Align(
            alignment: AlignmentDirectional.topStart,
            child: SwipeRevealRow(
              endActions: [
                SwipeAction(
                  icon: Icons.edit,
                  label: 'Edit',
                  tint: Colors.white,
                  background: Colors.blue,
                  onPressed: () {},
                ),
              ],
              child: LayoutBuilder(
                builder: (context, constraints) =>
                    const SizedBox(height: 120, child: Text('Milk')),
              ),
            ),
          ),
        ),
      );

      expect(tester.takeException(), isNull);
      expect(tester.getSize(find.byType(SwipeRevealRow)).height, 120);
      expect(tester.getSize(find.byType(InkWell)).height, 120);
    });
  });
}
