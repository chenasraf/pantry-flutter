import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantry/views/checklists/swipe_reveal_row.dart';
import 'package:pantry/widgets/context_menu.dart';

import '../helpers/test_app.dart';

void main() {
  setUp(() => SwipeRevealRow.debugUsesPointer = false);
  tearDown(() => SwipeRevealRow.debugUsesPointer = null);

  Widget rowBody({
    VoidCallback? onEdit,
    VoidCallback? onCheck,
    bool withStart = false,
    bool checkSwipeOnly = false,
    TextDirection dir = TextDirection.ltr,
  }) => Directionality(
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
            swipeOnly: checkSwipeOnly,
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
  );

  Widget row({
    VoidCallback? onEdit,
    VoidCallback? onCheck,
    bool withStart = false,
    TextDirection dir = TextDirection.ltr,
  }) => wrapForTest(
    rowBody(onEdit: onEdit, onCheck: onCheck, withStart: withStart, dir: dir),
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

  group('with a pointer', () {
    setUp(() => SwipeRevealRow.debugUsesPointer = true);

    Future<TestGesture> hover(WidgetTester tester, Offset at) async {
      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await mouse.addPointer(location: Offset.zero);
      addTearDown(mouse.removePointer);
      await mouse.moveTo(at);
      await tester.pump();
      return mouse;
    }

    testWidgets('shows the actions only while the pointer is over the row', (
      tester,
    ) async {
      var edited = false;
      await tester.pumpWidget(
        wrapForTest(
          Padding(
            padding: const EdgeInsets.only(top: 100),
            child: Align(
              alignment: Alignment.topCenter,
              child: rowBody(onEdit: () => edited = true),
            ),
          ),
        ),
      );
      expect(find.byIcon(Icons.edit), findsNothing);

      final mouse = await hover(tester, tester.getCenter(find.text('Milk')));
      expect(find.byIcon(Icons.edit), findsOneWidget);
      expect(find.byIcon(Icons.delete), findsOneWidget);

      // On its way to the toolbar, the pointer leaves the row.
      await mouse.moveTo(tester.getCenter(find.byIcon(Icons.edit)));
      await tester.pump(const Duration(milliseconds: 200));
      await tester.tap(find.byIcon(Icons.edit), kind: PointerDeviceKind.mouse);
      await tester.pump();
      expect(edited, isTrue);

      await mouse.moveTo(const Offset(5, 500));
      await tester.pump(const Duration(milliseconds: 200));
      expect(find.byIcon(Icons.edit), findsNothing);
    });

    testWidgets('leaves swipe-only actions out of the toolbar', (tester) async {
      await tester.pumpWidget(
        wrapForTest(
          Padding(
            padding: const EdgeInsets.only(top: 100),
            child: Align(
              alignment: Alignment.topCenter,
              child: rowBody(withStart: true, checkSwipeOnly: true),
            ),
          ),
        ),
      );

      await hover(tester, tester.getCenter(find.text('Milk')));
      expect(find.byIcon(Icons.edit), findsOneWidget);
      expect(find.byIcon(Icons.check), findsNothing);
    });

    testWidgets('moving to the next row takes the last toolbar away at once', (
      tester,
    ) async {
      await tester.pumpWidget(
        wrapForTest(
          Padding(
            padding: const EdgeInsets.only(top: 100),
            child: Column(
              children: [rowBody(), const SizedBox(height: 40), rowBody()],
            ),
          ),
        ),
      );
      final rows = find.text('Milk');

      final mouse = await hover(tester, tester.getCenter(rows.first));
      expect(find.byIcon(Icons.edit), findsOneWidget);

      await mouse.moveTo(tester.getCenter(rows.last));
      await tester.pump();
      expect(find.byIcon(Icons.edit), findsOneWidget);
    });

    testWidgets('keeps the toolbar while its menu is open', (tester) async {
      await tester.pumpWidget(
        wrapForTest(
          Padding(
            padding: const EdgeInsets.only(top: 100),
            child: Align(
              alignment: Alignment.topCenter,
              child: SwipeRevealRow(
                endActions: [
                  SwipeAction.more(
                    label: 'More',
                    tint: Colors.white,
                    background: Colors.grey,
                    menu: () => [
                      ContextMenuAction(
                        icon: Icons.edit,
                        label: 'Edit',
                        onSelected: () {},
                      ),
                    ],
                  ),
                ],
                child: const SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: Text('Milk'),
                ),
              ),
            ),
          ),
        ),
      );

      final mouse = await hover(tester, tester.getCenter(find.text('Milk')));
      await mouse.moveTo(tester.getCenter(find.byIcon(Icons.more_vert)));
      await tester.pump();
      await tester.tap(
        find.byIcon(Icons.more_vert),
        kind: PointerDeviceKind.mouse,
      );
      await tester.pumpAndSettle();
      expect(find.text('Edit'), findsOneWidget);

      await mouse.moveTo(const Offset(5, 500));
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.byIcon(Icons.more_vert), findsOneWidget);

      await tester.tapAt(const Offset(5, 500), kind: PointerDeviceKind.mouse);
      await tester.pumpAndSettle();
      expect(find.text('Edit'), findsNothing);
      expect(find.byIcon(Icons.more_vert), findsNothing);
    });

    testWidgets('leaves the row its full width and height', (tester) async {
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
    });
  });
}
