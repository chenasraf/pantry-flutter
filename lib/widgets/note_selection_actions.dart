import 'package:flutter/material.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/services/server_version_service.dart';
import 'package:pantry/utils/app_toast.dart';
import 'package:pantry/views/notes/notes_controller.dart';
import 'package:pantry/widgets/selection_bar.dart';

/// What selected notes can be acted on with, for [SelectionBar] and the
/// selection AppBar to lay out.
class NoteSelection {
  final NotesController controller;

  const NoteSelection(this.controller);

  SelectionActions actions(BuildContext context) => SelectionActions(
    primary: [
      if (controller.permissions.canDeleteNotes)
        SelectionAction(
          icon: Icons.delete_outlined,
          label: ServerFeature.noteTrash ? m.common.remove : m.common.delete,
          onTap: controller.selected.isEmpty
              ? null
              : () => _confirmDelete(context),
        ),
    ],
  );

  void _confirmDelete(BuildContext context) {
    final count = controller.selected.length;
    showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(m.notesWall.deleteSelectedConfirm(count)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(m.common.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(
              ServerFeature.noteTrash ? m.common.remove : m.common.delete,
            ),
          ),
        ],
      ),
    ).then((confirmed) async {
      if (confirmed != true) return;
      try {
        final snapshot = controller.notes
            .where((n) => controller.selected.contains(n.id))
            .toList();
        final deletedIds = await controller.deleteSelected();
        final deleted = snapshot
            .where((n) => deletedIds.contains(n.id))
            .toList();
        if (!context.mounted) return;
        if (ServerFeature.noteTrash && deleted.isNotEmpty) {
          showUndoToast(
            message: m.notesWall.noteRemoved(deleted.length),
            undoLabel: m.checklists.undo,
            onUndo: () async {
              for (final n in deleted) {
                await controller.restoreNote(n);
              }
            },
            undoFailedMessage: m.notesWall.restoreFailed,
          );
        } else {
          showAppToast(message: m.notesWall.noteRemoved(count));
        }
      } catch (e) {
        if (context.mounted) {
          showAppToast(
            message: m.notesWall.deleteFailed,
            kind: ToastKind.error,
          );
        }
      }
    });
  }
}
