import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:pantry_core/services/prefs_service.dart';
import 'package:pantry_core/sync/sync_manager.dart';
import 'package:pantry/views/checklists/checklist_item_tile.dart';
import 'package:pantry/views/checklists/checklists_controller.dart';
import 'package:pantry/views/checklists/swipe_reveal_row.dart';

import '../helpers/test_app.dart';
import '../helpers/test_models.dart';

/// A full swipe on a list item runs the first action of that side, and the
/// swipe settings decide which action that is.
void main() {
  const storageChannel = MethodChannel(
    'plugins.it_nomads.com/flutter_secure_storage',
  );
  late ChecklistsController controller;
  late List<String> ran;

  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(storageChannel, (_) async => null);
    SyncManager.instance.setOnline(false);
    controller = ChecklistsController(houseId: 1);
    SwipeRevealRow.debugUsesPointer = false;
    ran = [];
  });

  tearDown(() async {
    SwipeRevealRow.debugUsesPointer = null;
    controller.dispose();
    await PrefsService.instance.clear();
    SyncManager.instance.setOnline(true);
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(storageChannel, null);
  });

  Future<void> pumpRow(WidgetTester tester) async {
    await tester.pumpWidget(
      wrapForTest(
        ChangeNotifierProvider<ChecklistsController>.value(
          value: controller,
          child: ListView(
            children: [
              ChecklistItemTile(
                item: makeListItem(id: 1, name: 'Milk'),
                category: null,
                houseId: 1,
                isCardsView: false,
                onToggle: (_) => ran.add('done'),
                onView: (_) => ran.add('view'),
                onEdit: (_) => ran.add('edit'),
                onArchive: (_) => ran.add('archive'),
                onDelete: (_) => ran.add('delete'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Waits for the row to come back in too, as it does when the action
  /// leaves it on screen.
  Future<void> fullSwipe(WidgetTester tester, double dx) async {
    await tester.drag(find.text('Milk'), Offset(dx, 0));
    await tester.pumpAndSettle();
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();
  }

  testWidgets('right checks the item off and left removes it by default', (
    tester,
  ) async {
    await pumpRow(tester);

    await fullSwipe(tester, 700);
    await fullSwipe(tester, -700);

    expect(ran, ['done', 'delete']);
  });

  testWidgets('each side runs what its setting picks', (tester) async {
    await PrefsService.instance.setSwipeAction('checklist_right', 'edit');
    await PrefsService.instance.setSwipeAction('checklist_left', 'archive');
    await pumpRow(tester);

    await fullSwipe(tester, 700);
    await fullSwipe(tester, -700);

    expect(ran, ['edit', 'archive']);
  });

  testWidgets('a swipe right set to nothing does not move the row', (
    tester,
  ) async {
    await PrefsService.instance.setSwipeAction('checklist_right', 'none');
    await pumpRow(tester);

    await fullSwipe(tester, 700);

    expect(ran, isEmpty);
    expect(
      tester.state<SwipeRevealRowState>(find.byType(SwipeRevealRow)).offset,
      0,
    );
  });
}
