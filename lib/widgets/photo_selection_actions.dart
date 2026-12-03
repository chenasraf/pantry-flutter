import 'package:material_ui/material_ui.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/services/server_version_service.dart';
import 'package:pantry/utils/app_toast.dart';
import 'package:pantry/views/photos/photo_board_controller.dart';
import 'package:pantry/widgets/selection_bar.dart';

/// What selected photos can be acted on with, for [SelectionBar] and the
/// selection AppBar to lay out.
class PhotoSelection {
  final PhotoBoardController controller;

  const PhotoSelection(this.controller);

  SelectionActions actions(BuildContext context) {
    final none = controller.selected.isEmpty;
    final perms = controller.permissions;
    if (controller.isTrashMode) {
      return SelectionActions(
        primary: [
          SelectionAction(
            icon: Icons.restore_from_trash,
            label: m.photoBoard.restore,
            onTap: none ? null : () => _restore(context),
          ),
          SelectionAction(
            icon: Icons.delete_forever,
            label: m.photoBoard.permanentlyDelete,
            onTap: none ? null : () => _confirmPermanentDelete(context),
          ),
        ],
      );
    }
    return SelectionActions(
      primary: [
        if (perms.canMovePhotos)
          SelectionAction(
            icon: Icons.drive_file_move_outlined,
            label: m.checklists.batch.move,
            onTap: none ? null : () => _showMoveDialog(context),
          ),
        if (perms.canDeletePhotos)
          SelectionAction(
            icon: Icons.delete_outlined,
            label: ServerFeature.photoTrash ? m.common.remove : m.common.delete,
            onTap: none ? null : () => _confirmDelete(context),
          ),
      ],
    );
  }

  Future<void> _restore(BuildContext context) async {
    try {
      await controller.restoreSelected();
    } catch (_) {
      showAppToast(message: m.photoBoard.restoreFailed, kind: ToastKind.error);
    }
  }

  Future<void> _confirmPermanentDelete(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          m.photoBoard.deleteSelectedConfirm(controller.selected.length),
        ),
        content: Text(m.photoBoard.permanentlyDeleteConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(m.common.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(m.photoBoard.permanentlyDelete),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    try {
      await controller.permanentlyDeleteSelected();
    } catch (_) {
      showAppToast(message: m.photoBoard.deleteFailed, kind: ToastKind.error);
    }
  }

  void _confirmDelete(BuildContext context) {
    final count = controller.selected.length;
    showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(m.photoBoard.deleteSelectedConfirm(count)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(m.common.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(
              ServerFeature.photoTrash ? m.common.remove : m.common.delete,
            ),
          ),
        ],
      ),
    ).then((confirmed) async {
      if (confirmed != true) return;
      try {
        final snapshot = controller.photos
            .where((p) => controller.selected.contains(p.id))
            .toList();
        final deletedIds = await controller.deleteSelected();
        final deleted = snapshot
            .where((p) => deletedIds.contains(p.id))
            .toList();
        if (!context.mounted) return;
        if (ServerFeature.photoTrash && deleted.isNotEmpty) {
          showUndoToast(
            message: m.photoBoard.photoRemoved(deleted.length),
            undoLabel: m.checklists.undo,
            onUndo: () async {
              for (final p in deleted) {
                await controller.restorePhoto(p);
              }
            },
            undoFailedMessage: m.photoBoard.restoreFailed,
          );
        } else {
          showAppToast(message: m.photoBoard.photoRemoved(count));
        }
      } catch (e) {
        if (context.mounted) {
          showAppToast(
            message: m.photoBoard.deleteFailed,
            kind: ToastKind.error,
          );
        }
      }
    });
  }

  void _showMoveDialog(BuildContext context) {
    final folders = controller.folders;
    showDialog(
      context: context,
      builder: (ctx) => SimpleDialog(
        title: Text(m.photoBoard.folderName),
        children: [
          // Move to root option
          if (controller.currentFolderId != null)
            SimpleDialogOption(
              onPressed: () {
                Navigator.pop(ctx);
                controller.moveSelectedToFolder(null);
              },
              child: const Row(
                children: [
                  Icon(Icons.home_outlined, size: 20),
                  SizedBox(width: 12),
                  Text('Root'),
                ],
              ),
            ),
          ...folders.map(
            (f) => SimpleDialogOption(
              onPressed: () {
                Navigator.pop(ctx);
                controller.moveSelectedToFolder(f.id);
              },
              child: Row(
                children: [
                  const Icon(Icons.folder, size: 20),
                  const SizedBox(width: 12),
                  Text(f.name),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
