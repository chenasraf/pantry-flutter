import 'package:material_ui/material_ui.dart';
import 'package:pantry/theme/app_theme.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/photo.dart';
import 'package:pantry_core/models/share.dart';
import 'package:pantry_core/services/auth_service.dart';
import 'package:pantry_core/services/photo_service.dart';
import 'package:pantry_core/sync/sync_manager.dart';
import 'package:pantry/views/photos/photo_board_controller.dart';
import 'package:pantry_core/widgets/avif_image.dart';
import 'package:pantry/widgets/context_menu.dart';
import 'package:pantry/widgets/search_highlight.dart';
import 'package:pantry/widgets/share_editor_dialog.dart';

class FolderTile extends StatelessWidget {
  final PhotoFolder folder;
  final int photoCount;
  final List<Photo> previewPhotos;
  final int houseId;
  final PhotoBoardController controller;

  const FolderTile({
    super.key,
    required this.folder,
    required this.photoCount,
    required this.previewPhotos,
    required this.houseId,
    required this.controller,
  });

  // Rotation angles for stacked preview cards (bottom to top)
  static const _angles = [-0.08, 0.05, 0.0];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final headers = AuthService.instance.credentials?.basicAuthHeaders ?? {};

    return DragTarget<int>(
      onAcceptWithDetails: (details) {
        controller.movePhotoToFolder(details.data, folder.id);
      },
      builder: (context, candidateData, rejectedData) {
        final isHovering = candidateData.isNotEmpty;
        final actions = _menuActions(context);
        final tile = GestureDetector(
          onTap: () => controller.enterFolder(folder.id),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(SurfaceRadius.tile),
              border: isHovering
                  ? Border.all(color: theme.colorScheme.primary, width: 2)
                  : null,
            ),
            child: Stack(
              children: [
                // Photo stack or folder icon — full bleed
                Positioned.fill(
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: previewPhotos.isNotEmpty
                        ? _buildPhotoStack(theme, headers)
                        : Center(
                            child: Icon(
                              Icons.folder,
                              size: 56,
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                  ),
                ),
                if (photoCount > 0)
                  Positioned(
                    top: 6,
                    left: 6,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.inverseSurface,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        m.photoBoard.photoCount(photoCount),
                        style: TextStyle(
                          fontSize: 11,
                          color: theme.colorScheme.onInverseSurface,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                // Folder name with gradient
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Container(
                    padding: const EdgeInsets.only(
                      left: 6,
                      right: 6,
                      bottom: 6,
                      top: 20,
                    ),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [
                          Colors.black.withAlpha(180),
                          Colors.transparent,
                        ],
                      ),
                    ),
                    child: HighlightedText(
                      folder.name,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: Colors.white,
                      ),
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                if (actions.isNotEmpty)
                  PositionedDirectional(
                    top: 2,
                    end: 2,
                    child: ContextMenuButton(
                      actions: () => _menuActions(context),
                      color: Colors.white,
                      shadows: const [Shadow(blurRadius: 4)],
                    ),
                  ),
              ],
            ),
          ),
        );
        if (actions.isEmpty) return tile;
        return ContextMenuArea(
          actions: () => _menuActions(context),
          child: tile,
        );
      },
    );
  }

  // Renaming a folder is governed by its per-folder edit permission (an editor
  // share on a roles-aware server, else the house-level canMovePhotos).
  // Deleting a folder is never granted by a share, so it stays on the
  // house-level canMovePhotos.
  List<ContextMenuAction> _menuActions(BuildContext context) {
    final canEditFolder = folder.canEditWith(
      controller.permissions.canMovePhotos,
    );
    final canDeleteFolder = controller.permissions.canMovePhotos;
    return [
      if (canEditFolder)
        ContextMenuAction(
          icon: Icons.edit_outlined,
          label: m.photoBoard.renameFolder,
          onSelected: () => _renameFolder(context),
        ),
      if (SyncManager.instance.isOnline &&
          folder.canManageShares(isAdmin: controller.permissions.isAdmin))
        ContextMenuAction(
          icon: Icons.group_add_outlined,
          label: m.sharing.action,
          onSelected: () => showShareEditor(
            context,
            houseId: houseId,
            entity: ShareEntity.photoFolder,
            entityId: folder.id,
          ),
        ),
      if (canDeleteFolder)
        ContextMenuAction(
          icon: Icons.delete_outline,
          label: m.photoBoard.deleteFolder,
          destructive: true,
          onSelected: () => _deleteFolder(context),
        ),
    ];
  }

  Widget _buildPhotoStack(ThemeData theme, Map<String, String> headers) {
    // Show up to 3 photos stacked with slight rotations
    final count = previewPhotos.length;
    final cards = <Widget>[];

    for (var i = 0; i < count; i++) {
      final photo = previewPhotos[count - 1 - i]; // bottom-most first
      final angle =
          _angles[(_angles.length - count + i).clamp(0, _angles.length - 1)];
      // Match the grid tile's size so the folder preview reuses the same
      // cached thumbnail — one prefetched image serves both offline.
      final uri = PhotoService.instance.photoPreviewUri(
        houseId,
        photo.id,
        size: 300,
      );

      cards.add(
        Transform.rotate(
          angle: angle,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              border: Border.all(
                color: theme.colorScheme.outlineVariant,
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(40),
                  blurRadius: 4,
                  offset: const Offset(1, 2),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(5),
              child: AvifNetworkImage(
                imageUrl: uri.toString(),
                headers: headers,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
      );
    }

    return Stack(alignment: Alignment.center, children: cards);
  }

  void _renameFolder(BuildContext context) {
    final textController = TextEditingController(text: folder.name);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(m.photoBoard.renameFolder),
        content: TextField(
          controller: textController,
          autofocus: true,
          decoration: InputDecoration(labelText: m.photoBoard.folderName),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(m.common.cancel),
          ),
          FilledButton(
            onPressed: () {
              final name = textController.text.trim();
              if (name.isNotEmpty) {
                controller.renameFolder(folder, name);
                Navigator.pop(ctx);
              }
            },
            child: Text(m.common.save),
          ),
        ],
      ),
    );
  }

  void _deleteFolder(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(m.photoBoard.deleteFolderConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(m.common.cancel),
          ),
          OutlinedButton(
            onPressed: () {
              Navigator.pop(ctx);
              controller.deleteFolder(folder);
            },
            child: Text(m.photoBoard.deleteFolderKeepPhotos),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(ctx).colorScheme.error,
            ),
            onPressed: () {
              Navigator.pop(ctx);
              controller.deleteFolder(folder, deleteContents: true);
            },
            child: Text(m.photoBoard.deleteFolderDeleteAll),
          ),
        ],
      ),
    );
  }
}
