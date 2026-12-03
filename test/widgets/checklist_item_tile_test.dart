import 'dart:convert';
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:pantry_core/services/prefs_service.dart';
import 'package:pantry/views/checklists/checklist_item_tile.dart';
import 'package:pantry/widgets/image_preview.dart';
import 'package:pantry/widgets/item_thumb.dart';
import 'package:pantry_core/widgets/avif_image.dart';

import '../helpers/test_app.dart';
import '../helpers/test_models.dart';

Widget _tile({required bool isCardsView, required bool withMeta}) {
  return ChecklistItemTile(
    item: makeListItem(
      name: 'Milk',
      categoryId: withMeta ? 1 : null,
      quantity: withMeta ? '2 L' : null,
    ),
    category: withMeta ? makeCategory(id: 1, name: 'Dairy') : null,
    houseId: 1,
    isCardsView: isCardsView,
    onToggle: (_) {},
    onView: (_) {},
    onEdit: (_) {},
    onDelete: (_) {},
  );
}

void main() {
  // Regression: the checkbox tap target must not request an unbounded height.
  // A ListView gives its children an unbounded main-axis extent, the same
  // condition that previously threw "BoxConstraints forces an infinite height".
  for (final cardsView in [false, true]) {
    for (final withMeta in [false, true]) {
      testWidgets('renders in a ListView without infinite-height error '
          '(cards=$cardsView, meta=$withMeta)', (tester) async {
        await tester.pumpWidget(
          wrapForTest(
            ChangeNotifierProvider<PrefsService>.value(
              value: PrefsService.instance,
              child: ListView(
                children: [_tile(isCardsView: cardsView, withMeta: withMeta)],
              ),
            ),
          ),
        );

        expect(tester.takeException(), isNull);
        expect(find.text('Milk'), findsOneWidget);
      });
    }
  }

  testWidgets('tapping the checkbox toggles the item', (tester) async {
    ListItemTapRecorder recorder = ListItemTapRecorder();
    await tester.pumpWidget(
      wrapForTest(
        ChangeNotifierProvider<PrefsService>.value(
          value: PrefsService.instance,
          child: ListView(
            children: [
              ChecklistItemTile(
                item: makeListItem(name: 'Milk'),
                category: null,
                houseId: 1,
                isCardsView: false,
                onToggle: recorder.onToggle,
                onView: recorder.onView,
                onEdit: recorder.onEdit,
                onDelete: (_) {},
              ),
            ],
          ),
        ),
      ),
    );

    // Tap near the left edge, level with the box — the padding band that used
    // to fall through to the row's (view) tap action.
    final tile = tester.getRect(find.byType(ChecklistItemTile));
    await tester.tapAt(Offset(tile.left + 6, tile.center.dy));
    await tester.pump();

    expect(recorder.toggled, 1);
    expect(recorder.viewed, 0);
  });

  testWidgets('archive mode shows the archive glyph, not a checkbox', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrapForTest(
        ChangeNotifierProvider<PrefsService>.value(
          value: PrefsService.instance,
          child: ListView(
            children: [
              ChecklistItemTile(
                item: makeListItem(name: 'Milk', archivedAt: 1000),
                category: null,
                houseId: 1,
                isCardsView: false,
                archiveMode: true,
                onToggle: (_) {},
                onView: (_) {},
                onUnarchive: (_) {},
                onPermanentDelete: (_) {},
              ),
            ],
          ),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
    // The archive view is read-only: the leading control is an archive glyph
    // rather than the completion checkbox.
    expect(find.byIcon(Icons.archive_outlined), findsOneWidget);
  });

  testWidgets('archive-mode row tap opens the read-only view', (tester) async {
    ListItemTapRecorder recorder = ListItemTapRecorder();
    await tester.pumpWidget(
      wrapForTest(
        ChangeNotifierProvider<PrefsService>.value(
          value: PrefsService.instance,
          child: ListView(
            children: [
              ChecklistItemTile(
                item: makeListItem(name: 'Milk', archivedAt: 1000),
                category: null,
                houseId: 1,
                isCardsView: false,
                archiveMode: true,
                onToggle: recorder.onToggle,
                onView: recorder.onView,
                onUnarchive: (_) {},
              ),
            ],
          ),
        ),
      ),
    );

    await tester.tap(find.text('Milk'));
    await tester.pump();

    expect(recorder.viewed, 1);
    expect(recorder.toggled, 0);
  });

  testWidgets('suggestion variant renders name + meta, no checkbox, and taps', (
    tester,
  ) async {
    var taps = 0;
    await tester.pumpWidget(
      wrapForTest(
        ChangeNotifierProvider<PrefsService>.value(
          value: PrefsService.instance,
          child: ListView(
            children: [
              ChecklistItemTile.suggestion(
                item: makeListItem(
                  name: 'Milk',
                  categoryId: 1,
                  quantity: '2 L',
                ),
                category: makeCategory(id: 1, name: 'Dairy'),
                houseId: 1,
                onTap: () => taps++,
              ),
            ],
          ),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
    expect(find.text('Milk'), findsOneWidget);
    // Meta chips still render so the suggestion reads like a real row.
    expect(find.text('Dairy'), findsOneWidget);
    expect(find.text('2 L'), findsOneWidget);
    // No checkbox: tapping anywhere on the row (including the leading edge)
    // runs the reuse tap, never a toggle.
    final tile = tester.getRect(find.byType(ChecklistItemTile));
    await tester.tapAt(Offset(tile.left + 6, tile.center.dy));
    await tester.pump();
    expect(taps, 1);
  });

  testWidgets('category chip shows by default, hidden when hideCategory', (
    tester,
  ) async {
    Widget tileWith({required bool hideCategory}) => wrapForTest(
      ChangeNotifierProvider<PrefsService>.value(
        value: PrefsService.instance,
        child: ListView(
          children: [
            ChecklistItemTile(
              item: makeListItem(name: 'Milk', categoryId: 1),
              category: makeCategory(id: 1, name: 'Dairy'),
              houseId: 1,
              isCardsView: false,
              hideCategory: hideCategory,
              onToggle: (_) {},
              onView: (_) {},
              onDelete: (_) {},
            ),
          ],
        ),
      ),
    );

    await tester.pumpWidget(tileWith(hideCategory: false));
    expect(find.text('Dairy'), findsOneWidget);

    await tester.pumpWidget(tileWith(hideCategory: true));
    // Under grouped category headers the per-row chip is redundant, so the
    // category name no longer renders on the row itself.
    expect(find.text('Dairy'), findsNothing);
  });

  testWidgets('an image still waiting to upload draws from the local file', (
    tester,
  ) async {
    final blob = File(
      '${Directory.systemTemp.createTempSync('pantry_tile').path}/shot.jpg',
    )..writeAsBytesSync(_onePixelPng);
    addTearDown(() => blob.parent.deleteSync(recursive: true));

    await tester.pumpWidget(
      wrapForTest(
        ChangeNotifierProvider<PrefsService>.value(
          value: PrefsService.instance,
          child: ListView(
            children: [
              ChecklistItemTile(
                // No imageFileId: the server has never seen this picture.
                item: makeListItem(name: 'Milk'),
                category: null,
                houseId: 1,
                isCardsView: false,
                pendingImage: blob,
                onToggle: (_) {},
                onView: (_) {},
              ),
            ],
          ),
        ),
      ),
    );

    expect(find.byType(AvifFileImage), findsOneWidget);
    expect(find.byType(AvifNetworkImage), findsNothing);
  });

  testWidgets('tapping the picture opens it instead of the item', (
    tester,
  ) async {
    final blob = File(
      '${Directory.systemTemp.createTempSync('pantry_tile').path}/shot.jpg',
    )..writeAsBytesSync(_onePixelPng);
    addTearDown(() => blob.parent.deleteSync(recursive: true));

    final recorder = ListItemTapRecorder();
    await tester.pumpWidget(
      wrapForTest(
        ChangeNotifierProvider<PrefsService>.value(
          value: PrefsService.instance,
          child: ListView(
            children: [
              ChecklistItemTile(
                item: makeListItem(name: 'Milk'),
                category: null,
                houseId: 1,
                isCardsView: false,
                pendingImage: blob,
                onToggle: recorder.onToggle,
                onView: recorder.onView,
              ),
            ],
          ),
        ),
      ),
    );

    await tester.tap(find.byType(ItemThumb));
    await tester.pumpAndSettle();

    expect(find.byType(ImagePreview), findsOneWidget);
    expect(recorder.viewed, 0);
    expect(recorder.toggled, 0);
  });
}

/// Smallest thing the decoder will accept, so the tile's image actually
/// resolves instead of falling through to the broken-image placeholder.
final _onePixelPng = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mP8z8BQDwAEhQGAhKmMIQAAAABJRU5ErkJggg==',
);

class ListItemTapRecorder {
  int toggled = 0;
  int viewed = 0;
  int edited = 0;
  void onToggle(dynamic _) => toggled++;
  void onView(dynamic _) => viewed++;
  void onEdit(dynamic _) => edited++;
}
