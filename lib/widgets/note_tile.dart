import 'package:flutter/material.dart';
import 'package:pantry/theme/app_theme.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/note.dart';
import 'package:pantry_core/utils/color.dart';
import 'package:pantry_core/services/server_version_service.dart';
import 'package:pantry/views/checklists/import_to_list.dart';
import 'package:pantry_core/utils/text_direction.dart';
import 'package:pantry/utils/app_toast.dart';
import 'package:pantry/views/notes/note_detail_view.dart';
import 'package:pantry/views/notes/note_file_sync_actions.dart';
import 'package:pantry/views/notes/note_form_view.dart';
import 'package:pantry/views/notes/notes_controller.dart';
import 'package:pantry/widgets/context_menu_region.dart';
import 'package:pantry/widgets/note_sync.dart';
import 'package:pantry/widgets/search_highlight.dart';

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

    final hasMenu = _menuItems().isNotEmpty;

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

    Widget tappableCard = GestureDetector(
      onTap: () => _viewNote(context, bgColor, textColor),
      child: _buildCard(context, bgColor, textColor, showMenu: hasMenu),
    );
    if (hasMenu) {
      tappableCard = ContextMenuRegion<String>(
        itemBuilder: _menuItems,
        onSelected: (value) => _onMenuSelected(context, value),
        child: tappableCard,
      );
    }

    // Reordering notes is governed by canUpdateNotes; without it the card is
    // not draggable.
    if (!controller.permissions.canUpdateNotes || !controller.canReorder) {
      return tappableCard;
    }

    return DragTarget<int>(
      onWillAcceptWithDetails: (details) =>
          details.data != note.id && controller.canDropOn(note.id),
      onAcceptWithDetails: (_) {},
      onMove: (_) => controller.hoverReorder(note.id),
      builder: (context, _, _) {
        return LongPressDraggable<int>(
          data: note.id,
          onDragStarted: () => controller.startDrag(note.id),
          onDragEnd: (_) => controller.endDrag(),
          onDraggableCanceled: (_, _) => controller.cancelDrag(),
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
                  PopupMenuButton<String>(
                    icon: Icon(Icons.more_vert, size: 20, color: textColor),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    itemBuilder: (_) => _menuItems(),
                    onSelected: (value) => _onMenuSelected(context, value),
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
                    child: Markdown(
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
                      styleSheet: MarkdownStyleSheet.fromTheme(theme).copyWith(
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

  List<PopupMenuEntry<String>> _menuItems() => [
    if (note.canEditWith(controller.permissions.canUpdateNotes))
      PopupMenuItem(
        value: 'edit',
        child: Row(
          children: [
            const Icon(Icons.edit, size: 18),
            const SizedBox(width: 8),
            Text(m.notesWall.editNote),
          ],
        ),
      ),
    if (ServerFeature.notePinning &&
        note.canEditWith(controller.permissions.canUpdateNotes))
      PopupMenuItem(
        value: 'pin',
        child: Row(
          children: [
            Icon(
              note.isPinned ? Icons.push_pin_outlined : Icons.push_pin,
              size: 18,
            ),
            const SizedBox(width: 8),
            Text(note.isPinned ? m.notesWall.unpinNote : m.notesWall.pinNote),
          ],
        ),
      ),
    if (canChangeNoteFileSync(controller, note))
      PopupMenuItem(
        value: note.syncFileId == null ? 'start_sync' : 'stop_sync',
        child: Row(
          children: [
            Icon(
              note.syncFileId == null ? Icons.sync : Icons.sync_disabled,
              size: 18,
            ),
            const SizedBox(width: 8),
            Text(
              note.syncFileId == null
                  ? m.notesWall.startFileSync
                  : m.notesWall.stopFileSync,
            ),
          ],
        ),
      ),
    if (_canImportToList)
      PopupMenuItem(
        value: 'import_to_list',
        child: Row(
          children: [
            const Icon(Icons.playlist_add, size: 18),
            const SizedBox(width: 8),
            Text(m.notesWall.importToList),
          ],
        ),
      ),
    if (controller.permissions.canDeleteNotes)
      PopupMenuItem(
        value: 'delete',
        child: Row(
          children: [
            const Icon(Icons.delete, size: 18),
            const SizedBox(width: 8),
            Text(_softDeleteLabel),
          ],
        ),
      ),
  ];

  /// Importing a note into a list needs viewable lists to file into, the cap to
  /// add items, and something to import.
  bool get _canImportToList =>
      controller.permissions.canViewLists &&
      controller.permissions.canAddItems &&
      (note.content?.trim().isNotEmpty ?? false);

  String get _softDeleteLabel =>
      ServerFeature.noteTrash ? m.common.remove : m.common.delete;

  void _onMenuSelected(BuildContext context, String value) {
    switch (value) {
      case 'edit':
        _editNote(context);
      case 'pin':
        controller.togglePin(note);
      case 'start_sync':
        startNoteFileSync(context, controller, note);
      case 'stop_sync':
        stopNoteFileSync(context, controller, note);
      case 'import_to_list':
        final content = note.content;
        if (content != null && content.trim().isNotEmpty) {
          showImportToListDialog(
            context,
            houseId: note.houseId,
            markdown: content,
          );
        }
      case 'delete':
        _confirmDelete(context);
    }
  }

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
