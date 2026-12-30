import 'package:material_ui/material_ui.dart';
import 'package:pantry/theme/app_theme.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/note.dart';
import 'package:pantry_core/models/share.dart';
import 'package:pantry_core/services/auth_service.dart';
import 'package:pantry_core/services/prefs_service.dart';
import 'package:pantry_core/sync/sync_manager.dart';
import 'package:pantry_core/widgets/legacy_material_bridge.dart';
import 'package:pantry_core/utils/color.dart';
import 'package:pantry_core/services/server_version_service.dart';
import 'package:pantry/views/checklists/import_to_list.dart';
import 'package:pantry_core/utils/text_direction.dart';
import 'package:pantry/utils/app_toast.dart';
import 'package:pantry/views/notes/note_detail_view.dart';
import 'package:pantry/views/notes/note_file_sync_actions.dart';
import 'package:pantry/views/notes/note_form_view.dart';
import 'package:pantry/views/notes/notes_controller.dart';
import 'package:pantry/widgets/context_menu.dart';
import 'package:pantry/widgets/note_sync.dart';
import 'package:pantry/widgets/search_highlight.dart';
import 'package:pantry/widgets/share_editor_dialog.dart';
import 'package:pantry/widgets/spaced_markdown.dart';

/// The ground a note is drawn on and the ink that reads over it.
///
/// Every surface that draws a note asks here, so the wall, the tile and the
/// detail view a deep link opens all agree on a note's colour.
({Color ground, Color ink}) noteColours(Note note, ThemeData theme) {
  final ground = parseHexColor(note.color) ?? AppSurfaces.ofTheme(theme).raised;
  return (ground: ground, ink: noteInk(ground));
}

class NoteTile extends StatelessWidget {
  final Note note;
  final NotesController controller;

  const NoteTile({super.key, required this.note, required this.controller});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final (ground: bgColor, ink: textColor) = noteColours(note, theme);

    if (controller.selectMode) {
      final isSelected = controller.selected.contains(note.id);
      return GestureDetector(
        onTap: () => controller.toggleSelection(note.id),
        child: Stack(
          children: [
            _buildCard(context, bgColor, textColor),
            Positioned(
              top: 4,
              left: 4,
              child: Icon(
                isSelected ? Icons.check_circle : Icons.circle_outlined,
                color: isSelected ? theme.colorScheme.primary : textColor,
                size: 24,
              ),
            ),
          ],
        ),
      );
    }

    final prefs = context.watch<PrefsService>();
    final canEdit = note.canEditWith(controller.permissions.canUpdateNotes);
    void open(BuildContext context, Offset _) =>
        _viewNote(context, bgColor, textColor);
    GestureAction gesture(String setting) => gestureActionFor(
      prefs.gestureAction(setting),
      actions: () => _menuActions(context),
      others: {
        'open': open,
        if (canEdit) 'edit': (context, _) => _editNote(context),
        'select': (_, _) => controller.selectAll([note.id]),
      },
      fallback: open,
    );
    final tap = gesture('notes_tap');
    final hold = gesture('notes_long_press');

    final tappableCard = GestureDetector(
      onTapUp: (d) => tap(context, d.globalPosition),
      child: _buildCard(context, bgColor, textColor, showMenu: true),
    );

    // Reordering notes is governed by canUpdateNotes; without it the card is
    // not draggable.
    if (!controller.permissions.canUpdateNotes || !controller.canReorder) {
      return ContextMenuArea(
        actions: () => _menuActions(context),
        onLongPress: hold,
        child: tappableCard,
      );
    }

    return DragTarget<int>(
      onWillAcceptWithDetails: (details) =>
          details.data != note.id && controller.canDropOn(note.id),
      onAcceptWithDetails: (_) {},
      onMove: (_) => controller.hoverReorder(note.id),
      builder: (context, _, _) {
        return DraggableWithMenu<int>(
          data: note.id,
          actions: () => _menuActions(context),
          onHeld: hold,
          onDragStarted: () => controller.startDrag(note.id),
          onDragEnd: controller.endDrag,
          onDragCanceled: controller.cancelDrag,
          feedback: Material(
            elevation: 4,
            borderRadius: BorderRadius.circular(SurfaceRadius.tile),
            child: SizedBox(
              width: 160,
              height: 160,
              child: _buildCard(context, bgColor, textColor),
            ),
          ),
          child: tappableCard,
        );
      },
    );
  }

  Widget _buildCard(
    BuildContext context,
    Color bgColor,
    Color textColor, {
    bool showMenu = false,
  }) {
    final theme = Theme.of(context);
    final titleDir = detectTextDirection(note.title);
    final contentDir = detectTextDirection(note.content);

    return Hero(
      tag: 'note-${note.id}',
      child: Container(
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(SurfaceRadius.tile),
        ),
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                if (note.isPinned) ...[
                  Icon(Icons.push_pin, size: 14, color: textColor),
                  const SizedBox(width: 4),
                ],
                Expanded(
                  child: Directionality(
                    textDirection: titleDir,
                    child: HighlightedText(
                      note.title,
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: textColor,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
                if (showMenu)
                  ContextMenuButton(
                    actions: () => _menuActions(context),
                    color: textColor,
                  ),
              ],
            ),
            if (note.content != null && note.content!.isNotEmpty) ...[
              const SizedBox(height: 6),
              Expanded(
                child: ShaderMask(
                  shaderCallback: (bounds) => LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.white, Colors.white, Colors.transparent],
                    stops: const [0.0, 0.7, 1.0],
                  ).createShader(bounds),
                  blendMode: BlendMode.dstIn,
                  child: Directionality(
                    textDirection: contentDir,
                    child: SpacedMarkdown(
                      data: note.content!,
                      shrinkWrap: false,
                      softLineBreak: true,
                      physics: const NeverScrollableScrollPhysics(),
                      padding: EdgeInsets.zero,
                      onTapLink: (text, href, title) {
                        if (href != null) {
                          launchUrl(Uri.parse(href));
                        }
                      },
                      styleSheet:
                          MarkdownStyleSheet.fromTheme(
                            legacyThemeOf(context),
                          ).copyWith(
                            p: theme.textTheme.bodySmall?.copyWith(
                              color: textColor.withAlpha(200),
                            ),
                            h1: theme.textTheme.titleMedium?.copyWith(
                              color: textColor,
                              fontWeight: FontWeight.bold,
                            ),
                            h2: theme.textTheme.titleSmall?.copyWith(
                              color: textColor,
                              fontWeight: FontWeight.bold,
                            ),
                            h3: theme.textTheme.bodyMedium?.copyWith(
                              color: textColor,
                              fontWeight: FontWeight.bold,
                            ),
                            listBullet: theme.textTheme.bodySmall?.copyWith(
                              color: textColor.withAlpha(200),
                            ),
                            strong: TextStyle(
                              color: textColor,
                              fontWeight: FontWeight.bold,
                            ),
                            em: TextStyle(
                              color: textColor.withAlpha(200),
                              fontStyle: FontStyle.italic,
                            ),
                            code: TextStyle(
                              color: textColor,
                              backgroundColor: textColor.withAlpha(30),
                              fontFamily: 'monospace',
                              fontSize: 12,
                            ),
                            blockquote: theme.textTheme.bodySmall?.copyWith(
                              color: textColor.withAlpha(180),
                              fontStyle: FontStyle.italic,
                            ),
                            a: TextStyle(
                              color: textColor,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                    ),
                  ),
                ),
              ),
            ],
            // Outside the content's Expanded, so the fade that masks the
            // preview's last line does not swallow it.
            if (note.isSynced) ...[
              const SizedBox(height: 6),
              NoteSyncLine(note: note, textColor: textColor),
            ],
          ],
        ),
      ),
    );
  }

  void _viewNote(BuildContext context, Color bgColor, Color textColor) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => NoteDetailView(
          note: note,
          controller: controller,
          bgColor: bgColor,
          textColor: textColor,
        ),
      ),
    );
  }

  List<ContextMenuAction> _menuActions(BuildContext context) {
    final canEdit = note.canEditWith(controller.permissions.canUpdateNotes);
    return [
      ContextMenuAction(
        icon: Icons.check_circle_outline,
        label: m.common.select,
        onSelected: () => controller.selectAll([note.id]),
      ),
      if (canEdit)
        ContextMenuAction(
          icon: Icons.edit_outlined,
          label: m.notesWall.editNote,
          onSelected: () => _editNote(context),
        ),
      if (ServerFeature.notePinning && canEdit)
        ContextMenuAction(
          icon: note.isPinned ? Icons.push_pin_outlined : Icons.push_pin,
          label: note.isPinned ? m.notesWall.unpinNote : m.notesWall.pinNote,
          onSelected: () => controller.togglePin(note),
        ),
      if (canChangeNoteFileSync(controller, note))
        note.syncFileId == null
            ? ContextMenuAction(
                icon: Icons.sync,
                label: m.notesWall.startFileSync,
                onSelected: () => startNoteFileSync(context, controller, note),
              )
            : ContextMenuAction(
                icon: Icons.sync_disabled,
                label: m.notesWall.stopFileSync,
                onSelected: () => stopNoteFileSync(context, controller, note),
              ),
      if (_canImportToList)
        ContextMenuAction(
          icon: Icons.playlist_add,
          label: m.notesWall.importToList,
          onSelected: () => showImportToListDialog(
            context,
            houseId: note.houseId,
            markdown: note.content!,
          ),
        ),
      if (SyncManager.instance.isOnline &&
          note.canManageShares(
            uid: AuthService.instance.knownUserId,
            isAdmin: controller.permissions.isAdmin,
          ))
        ContextMenuAction(
          icon: Icons.group_add_outlined,
          label: m.sharing.action,
          onSelected: () => showShareEditor(
            context,
            houseId: note.houseId,
            entity: ShareEntity.note,
            entityId: note.id,
          ),
        ),
      if (controller.permissions.canDeleteNotes)
        ContextMenuAction(
          icon: Icons.delete_outline,
          label: _softDeleteLabel,
          destructive: true,
          onSelected: () => _confirmDelete(context),
        ),
    ];
  }

  /// Importing a note into a list needs viewable lists to file into, the cap to
  /// add items, and something to import.
  bool get _canImportToList =>
      controller.permissions.canViewLists &&
      controller.permissions.canAddItems &&
      (note.content?.trim().isNotEmpty ?? false);

  String get _softDeleteLabel =>
      ServerFeature.noteTrash ? m.common.remove : m.common.delete;

  void _editNote(BuildContext context) {
    Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => NoteFormView(controller: controller, note: note),
      ),
    );
  }

  void _confirmDelete(BuildContext context) {
    showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(m.notesWall.deleteConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(m.common.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(_softDeleteLabel),
          ),
        ],
      ),
    ).then((confirmed) async {
      if (confirmed != true) return;
      try {
        await controller.deleteNote(note);
        if (!context.mounted) return;
        if (ServerFeature.noteTrash) {
          showUndoToast(
            message: m.notesWall.noteRemoved(1),
            undoLabel: m.checklists.undo,
            onUndo: () => controller.restoreNote(note),
            undoFailedMessage: m.notesWall.restoreFailed,
          );
        } else {
          showAppToast(message: m.notesWall.noteRemoved(1));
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
