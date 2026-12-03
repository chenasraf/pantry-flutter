import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/category.dart' as models;
import 'package:pantry_core/models/store.dart' as models;
import 'package:pantry_core/models/label.dart' as models;
import 'package:pantry_core/models/checklist.dart';
import 'package:pantry_core/models/item_lifecycle.dart';
import 'package:pantry_core/services/prefs_service.dart';
import 'package:pantry/theme/app_theme.dart';
import 'package:pantry/views/checklists/checklist_density.dart';
import 'package:pantry/widgets/context_menu.dart';
import 'checklist_item_tile_parts.dart';
import 'inventory_row_parts.dart';
import 'swipe_reveal_row.dart';

class ChecklistItemTile extends StatefulWidget {
  final ListItem item;
  final models.Category? category;

  /// Stores attached to this item, resolved and name-ordered by the caller.
  /// Rendered as one chip each in the meta row.
  final List<models.Store> stores;

  /// Labels attached to this item, resolved and sort-ordered by the caller.
  /// Rendered as one chip each in the meta row (store-chip styling).
  final List<models.Label> labels;
  final int houseId;
  final bool isCardsView;
  final bool trashMode;
  final bool archiveMode;
  final ValueChanged<ListItem> onToggle;
  final ValueChanged<ListItem> onView;

  /// Edit the item's fields. Null when the user lacks the edit-lists
  /// capability — the edit swipe action and tap-to-edit fall back to view.
  final ValueChanged<ListItem>? onEdit;

  /// When false, the done/undone checkbox is shown but disabled (greyed).
  /// Mirrors `canCheckItems`: viewing is allowed, toggling completion is not.
  final bool canCheck;

  /// Whether the item can be checked off at all. When false the row has no
  /// checkbox, and a "done" tap or long-press opens the item instead.
  final bool checkable;
  final ValueChanged<ListItem>? onMove;
  final ValueChanged<ListItem>? onCopy;
  final ValueChanged<ListItem>? onDelete;
  final ValueChanged<ListItem>? onRestore;
  final ValueChanged<ListItem>? onPermanentDelete;

  /// Archive an active item / return an archived one. [onArchive] appears as a
  /// swipe action in the active view; [onUnarchive] in the archive view.
  final ValueChanged<ListItem>? onArchive;
  final ValueChanged<ListItem>? onUnarchive;

  /// Puts an item this member unlinked from their Tasks back in it.
  final ValueChanged<ListItem>? onSyncToTasks;

  /// When non-null, render the author's avatar at the trailing end of the
  /// row. Controlled by the user's "Show who added each item" preference and
  /// gated on the item actually having an `addedBy` value.
  final String? addedByUserId;
  final String? addedByDisplayName;

  /// When non-null (the All-lists view), render a chip identifying the list
  /// this item belongs to. Suppressed in per-list views where it would be
  /// redundant.
  final ItemListBadge? listBadge;

  /// Suppress the per-row category chip. Set while the list is grouped under
  /// sticky category headers (category sort), where the chip would just repeat
  /// the header above it.
  final bool hideCategory;

  /// Store context for the price chip. When non-null (store-grouped views), the
  /// chip resolves this store's price, falling back to the store-less price;
  /// null (flat/category views) shows the store-less price. See
  /// `resolveItemPrice`.
  final int? priceStoreContext;

  /// Multi-select state. When true, tapping the row toggles [selected] via
  /// [onSelectToggle], swipe actions are suppressed, and the leading control
  /// becomes a selection circle. When false, a non-null [onSelect] starts a
  /// selection with this item, from the row's menu or a long-press.
  final bool selectionMode;
  final bool selected;
  final ValueChanged<ListItem>? onSelectToggle;
  final ValueChanged<ListItem>? onSelect;

  /// Whether a long-press lifts the row for reordering. The list then opens
  /// the row's long-press action itself when the row is put back down in
  /// place, so the row leaves long-press alone.
  final bool reorderable;

  /// An image the sync queue is still holding for this item, drawn in place of
  /// the server's while it waits. See [ChecklistTileRowContent.pendingImage].
  final File? pendingImage;

  /// Suggestion flavor: the row is rendered without a checkbox, swipe actions,
  /// or selection affordance — just the name + meta chips as a single tap
  /// target. Backs the compose bar's "reuse an existing item" suggestions.
  final bool suggestion;
  final VoidCallback? onSuggestionTap;

  /// Marks a reuse suggestion as coming from the archive: the row shows an
  /// "Archived" badge, and reusing it unarchives the item. Only meaningful when
  /// [suggestion] is true.
  final bool archived;

  /// On a suggestion from the list's templates: the names of those templates,
  /// shown on a trailing badge.
  final List<String>? fromTemplates;

  /// On an inventory item: what the row's stock controls change. See
  /// [ChecklistTileRowContent.inventory].
  final InventoryRowActions? inventory;

  /// See [ChecklistTileRowContent.onUnpinQuantity].
  final VoidCallback? onUnpinQuantity;

  const ChecklistItemTile({
    super.key,
    required this.item,
    required this.category,
    this.stores = const [],
    this.labels = const [],
    required this.houseId,
    required this.isCardsView,
    required this.onToggle,
    required this.onView,
    this.onDelete,
    this.onEdit,
    this.canCheck = true,
    this.checkable = true,
    this.onMove,
    this.onCopy,
    this.trashMode = false,
    this.archiveMode = false,
    this.onRestore,
    this.onPermanentDelete,
    this.onArchive,
    this.onUnarchive,
    this.onSyncToTasks,
    this.addedByUserId,
    this.addedByDisplayName,
    this.listBadge,
    this.hideCategory = false,
    this.priceStoreContext,
    this.selectionMode = false,
    this.selected = false,
    this.onSelectToggle,
    this.onSelect,
    this.reorderable = false,
    this.pendingImage,
    this.suggestion = false,
    this.onSuggestionTap,
    this.archived = false,
    this.fromTemplates,
    this.inventory,
    this.onUnpinQuantity,
  });

  /// A read-only tile used as a reuse suggestion in the compose bar: name and
  /// meta chips only, no checkbox/swipe/selection. Tapping it runs [onTap].
  const ChecklistItemTile.suggestion({
    super.key,
    required this.item,
    required this.category,
    this.stores = const [],
    this.labels = const [],
    required this.houseId,
    required VoidCallback onTap,
    this.pendingImage,
    this.archived = false,
    this.fromTemplates,
  }) : isCardsView = false,
       onToggle = _noop,
       onView = _noop,
       onDelete = null,
       onEdit = null,
       canCheck = false,
       checkable = false,
       onMove = null,
       onCopy = null,
       trashMode = false,
       archiveMode = false,
       onRestore = null,
       onPermanentDelete = null,
       onArchive = null,
       onUnarchive = null,
       onSyncToTasks = null,
       addedByUserId = null,
       addedByDisplayName = null,
       listBadge = null,
       hideCategory = false,
       priceStoreContext = null,
       selectionMode = false,
       selected = false,
       onSelectToggle = null,
       onSelect = null,
       reorderable = false,
       suggestion = true,
       onSuggestionTap = onTap,
       inventory = null,
       onUnpinQuantity = null;

  static void _noop(ListItem _) {}

  /// Everything the row can do, in the order its menu lists them, keyed by the
  /// names the swipe settings use.
  Map<String, SwipeAction> rowActions(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final surfaces = AppSurfaces.of(context);
    // Pre-blend each tint onto cs.surface for an opaque background: a
    // translucent one would let the foreground row's chips and text bleed
    // through the revealed action.
    Color tintedSurface(Color tint, double alpha) =>
        Color.alphaBlend(tint.withValues(alpha: alpha), cs.surface);

    if (trashMode || archiveMode) {
      return {
        if (trashMode && onRestore != null)
          'restore': SwipeAction(
            icon: Icons.restore_from_trash,
            label: m.checklists.restoreItem,
            tint: surfaces.success,
            background: tintedSurface(surfaces.success, 0.16),
            onPressed: () => onRestore!(item),
            carriesRow: true,
          ),
        if (archiveMode && onUnarchive != null)
          'unarchive': SwipeAction(
            icon: Icons.unarchive_outlined,
            label: m.checklists.unarchiveItem,
            tint: surfaces.success,
            background: tintedSurface(surfaces.success, 0.16),
            onPressed: () => onUnarchive!(item),
            carriesRow: true,
          ),
        if (onPermanentDelete != null)
          'deleteForever': SwipeAction(
            icon: Icons.delete_forever,
            label: m.checklists.permanentlyDeleteItem,
            tint: SwipeActionColors.delete,
            background: tintedSurface(SwipeActionColors.delete, 0.2),
            onPressed: () => onPermanentDelete!(item),
            carriesRow: true,
          ),
      };
    }

    final onRenew = inventory?.onRenew;
    return {
      if (inventory?.renewTo != null && onRenew != null)
        'renew': SwipeAction(
          icon: Icons.autorenew,
          label: m.stock.renewAction,
          tint: cs.primary,
          background: tintedSurface(cs.primary, 0.14),
          onPressed: onRenew,
        ),
      'view': SwipeAction(
        icon: Icons.visibility_outlined,
        label: m.checklists.swipeView,
        tint: SwipeActionColors.view,
        background: tintedSurface(SwipeActionColors.view, 0.16),
        onPressed: () => onView(item),
      ),
      if (onEdit != null)
        'edit': SwipeAction(
          icon: Icons.edit_outlined,
          label: m.checklists.swipeEdit,
          tint: cs.onSurfaceVariant,
          background: tintedSurface(cs.onSurface, 0.07),
          onPressed: () => onEdit!(item),
        ),
      if (onMove != null)
        'move': SwipeAction(
          icon: Icons.drive_file_move_outlined,
          label: m.checklists.swipeMove,
          tint: SwipeActionColors.move,
          background: tintedSurface(SwipeActionColors.move, 0.18),
          onPressed: () => onMove!(item),
        ),
      if (onCopy != null)
        'copy': SwipeAction(
          icon: Icons.copy_outlined,
          label: m.checklists.swipeCopy,
          tint: SwipeActionColors.copy,
          background: tintedSurface(SwipeActionColors.copy, 0.18),
          onPressed: () => onCopy!(item),
        ),
      if (onSyncToTasks != null)
        'tasks': SwipeAction(
          icon: Icons.event_repeat,
          label: m.checklists.tasksSync.swipeSyncToTasks,
          tint: SwipeActionColors.tasks,
          background: tintedSurface(SwipeActionColors.tasks, 0.18),
          onPressed: () => onSyncToTasks!(item),
        ),
      if (onArchive != null)
        'archive': SwipeAction(
          icon: Icons.archive_outlined,
          label: m.checklists.swipeArchive,
          tint: SwipeActionColors.archive,
          background: tintedSurface(SwipeActionColors.archive, 0.18),
          onPressed: () => onArchive!(item),
          carriesRow: true,
        ),
      if (onDelete != null)
        'delete': SwipeAction(
          icon: Icons.delete_outline,
          label: m.checklists.swipeDelete,
          tint: SwipeActionColors.delete,
          background: tintedSurface(SwipeActionColors.delete, 0.2),
          onPressed: () => onDelete!(item),
          carriesRow: true,
        ),
    };
  }

  /// The row's menu, the same from a long-press, a right-click or its ⋮.
  List<ContextMenuAction> menuActions(BuildContext context) => [
    if (onSelect case final select?)
      ContextMenuAction(
        icon: Icons.check_circle_outline,
        label: m.common.select,
        onSelected: () => select(item),
      ),
    for (final a in rowActions(context).values)
      ContextMenuAction(
        icon: a.icon,
        label: a.label,
        destructive: a.tint == SwipeActionColors.delete,
        onSelected: a.run,
      ),
  ];

  @override
  State<ChecklistItemTile> createState() => _ChecklistItemTileState();
}

class _ChecklistItemTileState extends State<ChecklistItemTile> {
  final _swipeKey = GlobalKey<SwipeRevealRowState>();

  void _toggleAndCloseSwipe() {
    _swipeKey.currentState?.close();
    widget.onToggle(widget.item);
  }

  /// What the row reveals swiped toward its end (start) and its start (end).
  /// A full swipe runs the first of a side, so each side leads with the action
  /// its swipe setting picks for this kind of list.
  (List<SwipeAction>, List<SwipeAction>) _swipeSides(
    BuildContext context,
    PrefsService prefs, {
    required bool canCheck,
  }) {
    final item = widget.item;
    final actions = widget.rowActions(context);
    if (widget.trashMode || widget.archiveMode) {
      return (
        [?actions['restore'], ?actions['unarchive']],
        [?actions['deleteForever']],
      );
    }

    final cs = Theme.of(context).colorScheme;
    final surfaces = AppSurfaces.of(context);
    Color tintedSurface(Color tint, double alpha) =>
        Color.alphaBlend(tint.withValues(alpha: alpha), cs.surface);
    final kind = widget.inventory != null ? 'inventory' : 'checklist';

    final right = prefs.swipeAction('${kind}_right');
    final SwipeAction? start = switch (right) {
      'done' when canCheck => SwipeAction(
        icon: item.done ? Icons.radio_button_unchecked : Icons.check,
        label: item.done ? m.checklists.swipeUncheck : m.checklists.swipeCheck,
        tint: surfaces.success,
        background: tintedSurface(surfaces.success, 0.16),
        onPressed: () => widget.onToggle(item),
        carriesRow: true,
        swipeOnly: true,
      ),
      _ => actions[right],
    };

    final left = prefs.swipeAction('${kind}_left');
    final other = left == 'delete' ? 'archive' : 'delete';
    return (
      [?start],
      [
        ?actions[left],
        ?actions[other],
        SwipeAction.more(
          label: m.common.more,
          tint: cs.onSurfaceVariant,
          background: tintedSurface(cs.onSurface, 0.07),
          menu: () => widget.menuActions(context),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final item = widget.item;
    final cat = widget.category;
    final prefs = context.watch<PrefsService>();
    final tapAction = prefs.defaultItemTapAction;
    final longPressAction = prefs.defaultItemLongPressAction;
    final density = ChecklistDensity.fromPref(prefs.checklistDensity);
    final swipeEnabled = prefs.swipeActionsEnabled;
    final canCheck = widget.canCheck && widget.checkable;

    final catColor = cat != null
        ? (_parseColor(cat.color) ?? cs.primary)
        : cs.onSurfaceVariant;

    // Suggestion flavor short-circuits the swipe/selection machinery — a plain
    // tappable row that mirrors the normal layout minus the checkbox.
    if (widget.suggestion) {
      return ChecklistTileRowContent(
        item: item,
        category: cat,
        stores: widget.stores,
        labels: widget.labels,
        catColor: catColor,
        houseId: widget.houseId,
        isCardsView: false,
        trashMode: false,
        archiveMode: false,
        density: density,
        addedByUserId: null,
        addedByDisplayName: null,
        listBadge: null,
        hideCategory: false,
        onCheckboxTap: null,
        onRowTap: widget.onSuggestionTap,
        onRowLongPress: null,
        selectionMode: false,
        selected: false,
        pendingImage: widget.pendingImage,
        suggestion: true,
        archived: widget.archived,
        fromTemplates: widget.fromTemplates,
      );
    }

    final surfaces = AppSurfaces.of(context);

    final selecting = widget.selectionMode;

    // Swipe actions are suppressed while selecting — the row tap toggles
    // selection and there's no foreground gesture to reveal them.
    final (startActions, endActions) = selecting
        ? (const <SwipeAction>[], const <SwipeAction>[])
        : _swipeSides(context, prefs, canCheck: canCheck);

    final VoidCallback? rowTap;
    if (selecting) {
      rowTap = () => widget.onSelectToggle?.call(item);
    } else if (widget.trashMode || widget.archiveMode) {
      rowTap = () => widget.onView(item);
    } else {
      rowTap = switch (tapAction) {
        'done' => canCheck ? _toggleAndCloseSwipe : () => widget.onView(item),
        'edit' =>
          widget.onEdit != null
              ? () => widget.onEdit!(item)
              : () => widget.onView(item),
        'none' => null,
        _ => () => widget.onView(item),
      };
    }

    // Long-press honors the user's chosen action. The row's menu (the
    // default) comes from the ContextMenuArea below. A row lifted for
    // reordering leaves long-press to the list, which runs the action when the
    // row is put back down in place.
    final VoidCallback? rowLongPress;
    if (selecting || widget.reorderable || longPressAction == 'menu') {
      rowLongPress = null;
    } else if (longPressAction == 'multiselect') {
      rowLongPress = widget.onSelect != null
          ? () => widget.onSelect!(item)
          : null;
    } else if (widget.trashMode || widget.archiveMode) {
      rowLongPress = () => widget.onView(item);
    } else {
      rowLongPress = switch (longPressAction) {
        'done' => canCheck ? _toggleAndCloseSwipe : () => widget.onView(item),
        'edit' =>
          widget.onEdit != null
              ? () => widget.onEdit!(item)
              : () => widget.onView(item),
        'none' => null,
        _ => () => widget.onView(item),
      };
    }

    final content = ChecklistTileRowContent(
      item: item,
      category: cat,
      stores: widget.stores,
      labels: widget.labels,
      catColor: catColor,
      houseId: widget.houseId,
      isCardsView: widget.isCardsView,
      trashMode: widget.trashMode,
      archiveMode: widget.archiveMode,
      density: density,
      addedByUserId: widget.addedByUserId,
      addedByDisplayName: widget.addedByDisplayName,
      listBadge: widget.listBadge,
      hideCategory: widget.hideCategory,
      priceStoreContext: widget.priceStoreContext,
      onCheckboxTap: canCheck ? _toggleAndCloseSwipe : null,
      onRowTap: rowTap,
      onRowLongPress: rowLongPress,
      selectionMode: selecting,
      selected: widget.selected,
      pendingImage: widget.pendingImage,
      checkable: widget.checkable,
      inventory: widget.inventory,
      onUnpinQuantity: widget.onUnpinQuantity,
    );

    // In selection mode the row toggles selection and shows no swipe actions,
    // so skip the action wrapper entirely. When the user has turned swipe
    // actions off, a trailing ⋮ opens the row's menu instead.
    final Widget body;
    if (selecting) {
      body = content;
    } else {
      body = ContextMenuArea(
        actions: () => widget.menuActions(context),
        longPress: longPressAction == 'menu' && !widget.reorderable,
        child: swipeEnabled
            ? SwipeRevealRow(
                key: _swipeKey,
                startActions: startActions,
                endActions: endActions,
                density: density,
                child: content,
              )
            : ChecklistTileOverflowMenuRow(
                actions: () => widget.menuActions(context),
                density: density,
                child: content,
              ),
      );
    }

    if (widget.isCardsView) {
      // Foreground border paints on top of the (already-clipped) child so
      // the rounded corners stay crisp. Painting the border under the
      // child — the default for BoxDecoration — let the swipe row's
      // Material surface antialias over it at the corners and erase them.
      final card = surfaces.card();
      return Container(
        margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
        decoration: BoxDecoration(
          color: card.color,
          borderRadius: card.borderRadius,
        ),
        foregroundDecoration: BoxDecoration(
          border: card.border,
          borderRadius: card.borderRadius,
        ),
        clipBehavior: Clip.antiAlias,
        child: body,
      );
    }
    return body;
  }

  static Color? _parseColor(String hex) {
    if (hex.isEmpty) return null;
    hex = hex.replaceFirst('#', '');
    if (hex.length == 6) hex = 'FF$hex';
    final value = int.tryParse(hex, radix: 16);
    return value != null ? Color(value) : null;
  }
}
