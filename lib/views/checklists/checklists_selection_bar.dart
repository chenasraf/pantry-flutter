import 'package:material_ui/material_ui.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/checklist.dart';
import 'package:pantry_core/utils/entity_icons.dart';
import 'package:pantry/utils/app_toast.dart';
import 'package:pantry/widgets/selection_bar.dart';
import 'checklists_controller.dart';
import 'item_picker_dialogs.dart';

/// The batch actions on multi-selected items, each enabled per the
/// controller's permission/writability gating, driving the batch endpoints
/// with a target/category picker and a result toast (including the skipped
/// count). [SelectionBar] and the selection AppBar lay them out.
class ChecklistSelection {
  final ChecklistsController controller;

  const ChecklistSelection(this.controller);

  /// Trash offers restore + permanent delete and archive offers unarchive +
  /// permanent delete. The active view puts the tidying actions on the bar
  /// and moving and copying behind its ⋮.
  SelectionActions actions(BuildContext context) {
    SelectionAction action(
      IconData icon,
      String label,
      bool enabled,
      VoidCallback onTap,
    ) => SelectionAction(
      icon: icon,
      label: label,
      onTap: enabled ? onTap : null,
    );

    if (controller.isTrashMode) {
      return SelectionActions(
        primary: [
          action(
            Icons.restore_from_trash,
            m.checklists.restoreItem,
            controller.canBatchRestore,
            () => _restore(context),
          ),
          action(
            Icons.delete_forever,
            m.checklists.batch.delete,
            controller.canBatchDelete,
            () => _delete(context, permanent: true),
          ),
        ],
      );
    }
    if (controller.isArchiveMode) {
      return SelectionActions(
        primary: [
          action(
            Icons.unarchive_outlined,
            m.checklists.batch.unarchive,
            controller.canBatchArchive,
            () => _unarchive(context),
          ),
          action(
            Icons.delete_forever,
            m.checklists.batch.delete,
            controller.canBatchDelete,
            () => _delete(context, permanent: true),
          ),
        ],
      );
    }
    return SelectionActions(
      primary: [
        action(
          EntityIcons.category,
          m.checklists.batch.category,
          controller.canBatchCategory,
          () => _category(context),
        ),
        if (controller.hasLabelsFeature)
          action(
            EntityIcons.label,
            m.checklists.batch.labels,
            controller.canBatchLabels,
            () => _labels(context),
          ),
        action(
          Icons.archive_outlined,
          m.checklists.batch.archive,
          controller.canBatchArchive,
          () => _archive(context),
        ),
        action(
          Icons.delete_outline,
          m.checklists.batch.delete,
          controller.canBatchDelete,
          () => _delete(context),
        ),
      ],
      more: [
        action(
          Icons.drive_file_move_outlined,
          m.checklists.batch.move,
          controller.canBatchMove,
          () => _move(context),
        ),
        action(
          Icons.copy_outlined,
          m.checklists.batch.copy,
          controller.canBatchCopy,
          () => _copy(context),
        ),
        if (controller.hasStoresFeature)
          action(
            EntityIcons.store,
            m.checklists.batch.stores,
            controller.canBatchStores,
            () => _stores(context),
          ),
      ],
    );
  }

  // The batch actions are optimistic and go through the offline sync queue, so
  // the outcome is reconciled later rather than awaited here. Each shows an
  // immediate toast; move / delete / set-category also offer Undo, driven
  // from the pre-action item snapshots captured before the selection clears.

  /// Valid move/copy targets: every list except the synthetic All-lists entry
  /// and the current list (a no-op target).
  List<ChecklistList> _targetLists() {
    final currentId = controller.isMetaMode ? null : controller.currentList?.id;
    return controller.lists
        .where((l) => !isAllListsId(l.id) && l.id != currentId)
        .toList();
  }

  static bool _spansLists(List<ListItem> items) =>
      items.map((i) => i.listId).toSet().length > 1;

  Future<void> _move(BuildContext context) async {
    final affected = List.of(controller.selectedItems);
    final targets = _targetLists();
    if (targets.isEmpty) return;
    final targetId = await pickTargetList(
      context,
      title: m.checklists.batch.moveTitle,
      lists: targets,
    );
    if (targetId == null) return;
    controller.batchMove(targetId);
    _showUndo(
      m.checklists.batch.moved(affected.length),
      () => controller.undoBatchMove(affected),
    );
  }

  Future<void> _copy(BuildContext context) async {
    final count = controller.selectedCount;
    final targets = _targetLists();
    if (targets.isEmpty) return;
    final targetId = await pickTargetList(
      context,
      title: m.checklists.batch.copyTitle,
      lists: targets,
    );
    if (targetId == null) return;
    controller.batchCopy(targetId);
    // Copy is additive and non-destructive — no undo, just a confirmation.
    showAppToast(message: m.checklists.batch.copied(count));
  }

  Future<void> _category(BuildContext context) async {
    final affected = List.of(controller.selectedItems);
    final cats = controller.categoriesForItems(affected);
    final choice = await pickCategory(
      context,
      categories: cats,
      emptyHint: cats.isEmpty && _spansLists(affected)
          ? m.checklists.batch.noSharedCategories
          : null,
    );
    if (choice == null) return;
    final categoryId = choice == kBatchClearCategory ? null : choice;
    controller.batchSetCategory(categoryId);
    _showUndo(
      m.checklists.batch.categorySet(affected.length),
      () => controller.undoBatchSetCategory(affected),
    );
  }

  Future<void> _stores(BuildContext context) async {
    final affected = List.of(controller.selectedItems);
    final choice = await pickStores(context, stores: controller.sortedStores);
    if (choice == null) return;
    controller.batchSetStores(choice);
    _showUndo(
      m.checklists.batch.storesSet(affected.length),
      () => controller.undoBatchSetStores(affected),
    );
  }

  Future<void> _labels(BuildContext context) async {
    final affected = List.of(controller.selectedItems);
    final labels = controller.labelsForItems(affected);
    final choice = await pickLabels(
      context,
      labels: labels,
      emptyText: _spansLists(affected)
          ? m.checklists.batch.noSharedLabels
          : null,
    );
    if (choice == null) return;
    controller.batchSetLabels(choice);
    _showUndo(
      m.checklists.batch.labelsSet(affected.length),
      () => controller.undoBatchSetLabels(affected),
    );
  }

  Future<void> _delete(BuildContext context, {bool permanent = false}) async {
    final affected = List.of(controller.selectedItems);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(m.checklists.batch.deleteConfirmTitle),
        // A permanent delete (from trash/archive) can't be undone, so its
        // confirmation says so instead of offering the "restore from trash"
        // reassurance the soft delete gives.
        content: Text(
          permanent
              ? m.checklists.permanentlyDeleteConfirmBody
              : m.checklists.batch.deleteConfirmBody(affected.length),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(m.common.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(m.common.delete),
          ),
        ],
      ),
    );
    if (ok != true) return;
    controller.batchDelete(permanent: permanent);
    // A permanent delete has no undo path.
    if (permanent) {
      showAppToast(message: m.checklists.batch.deleted(affected.length));
      return;
    }
    _showUndo(
      m.checklists.batch.deleted(affected.length),
      () => controller.undoBatchDelete(affected),
    );
  }

  Future<void> _archive(BuildContext context) async {
    final affected = List.of(controller.selectedItems);
    controller.batchArchive();
    _showUndo(
      m.checklists.batch.archived(affected.length),
      () => controller.undoBatchArchive(affected),
    );
  }

  Future<void> _unarchive(BuildContext context) async {
    final affected = List.of(controller.selectedItems);
    controller.batchUnarchive();
    _showUndo(
      m.checklists.batch.unarchived(affected.length),
      () => controller.undoBatchUnarchive(affected),
    );
  }

  Future<void> _restore(BuildContext context) async {
    final affected = List.of(controller.selectedItems);
    controller.batchRestore();
    _showUndo(
      m.checklists.batch.restored(affected.length),
      () => controller.undoBatchRestore(affected),
    );
  }

  /// Shows a confirmation toast with an Undo action for a batch operation.
  void _showUndo(String message, VoidCallback onUndo) {
    showUndoToast(
      message: message,
      undoLabel: m.checklists.undo,
      onUndo: () async => onUndo(),
    );
  }
}
