import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pantry/views/checklists/swipe_reveal_row.dart';
import 'package:pantry/views/checklists/switcher_trash_stage.dart';
import 'package:pantry/widgets/context_menu.dart';

import '../helpers/test_app.dart';
import '../helpers/test_models.dart';

/// A trashed or archived list works like any other row: swipe, long-press and
/// its ⋮ reach the same actions, and while selecting a tap picks it.
void main() {
  late List<String> ran;

  setUp(() {
    ran = [];
    SwipeRevealRow.debugUsesPointer = false;
  });
  tearDown(() => SwipeRevealRow.debugUsesPointer = null);

  Widget tile({bool? selected}) => wrapForTest(
    Builder(
      builder: (context) => TrashedListTile(
        list: makeChecklistList(id: 1, name: 'Groceries'),
        selected: selected,
        onTap: () => ran.add('tap'),
        actions: () => [
          ContextMenuAction(
            icon: Icons.restore_from_trash,
            label: 'Restore',
            onSelected: () => ran.add('restore'),
          ),
        ],
        startActions: [
          listSwipeAction(
            context,
            icon: Icons.restore_from_trash,
            label: 'Restore',
            positive: true,
            onPressed: () => ran.add('restore'),
          ),
        ],
      ),
    ),
  );

  testWidgets('long-press and its ⋮ open the same menu', (tester) async {
    await tester.pumpWidget(tile());

    await tester.longPress(find.text('Groceries'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(PopupMenuItem<int>, 'Restore'), findsOneWidget);
    await tester.tapAt(const Offset(5, 500));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.more_vert));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(PopupMenuItem<int>, 'Restore'));
    await tester.pumpAndSettle();
    expect(ran, ['restore']);
  });

  testWidgets('a full swipe toward the end restores it', (tester) async {
    await tester.pumpWidget(tile());

    await tester.drag(find.text('Groceries'), const Offset(700, 0));
    await tester.pumpAndSettle();
    await tester.pump(const Duration(milliseconds: 500));

    expect(ran, ['restore']);
  });

  testWidgets('while selecting, a tap picks it and nothing else is offered', (
    tester,
  ) async {
    await tester.pumpWidget(tile(selected: false));

    expect(find.byIcon(Icons.more_vert), findsNothing);
    expect(find.byIcon(Icons.radio_button_unchecked), findsOneWidget);
    await tester.tap(find.text('Groceries'));
    expect(ran, ['tap']);
  });
}
