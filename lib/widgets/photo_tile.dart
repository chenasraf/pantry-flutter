import 'package:flutter/material.dart';
import 'package:pantry/theme/app_theme.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/photo.dart';
import 'package:pantry_core/services/auth_service.dart';
import 'package:pantry_core/services/photo_service.dart';
import 'package:pantry_core/services/server_version_service.dart';
import 'package:pantry/utils/app_toast.dart';
import 'package:pantry/views/photos/photo_board_controller.dart';
import 'package:pantry/views/photos/photo_detail_view.dart';
import 'package:pantry_core/widgets/avif_image.dart';
import 'package:pantry/widgets/context_menu_region.dart';
import 'package:pantry/widgets/search_highlight.dart';
import 'package:pantry/widgets/tile_menu_button.dart';

class PhotoTile extends StatelessWidget {
  final Photo photo;
  final int houseId;
  final PhotoBoardController controller;

  /// Names the photo's folder on the tile, for results drawn from several.
  final String? folderName;

  const PhotoTile({
    super.key,
    required this.photo,
    required this.houseId,
    required this.controller,
    this.folderName,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final uri = PhotoService.instance.photoPreviewUri(houseId, photo.id);
    final headers = AuthService.instance.credentials?.basicAuthHeaders ?? {};

    if (controller.selectMode) {
      final isSelected = controller.selected.contains(photo.id);
      return GestureDetector(
        onTap: () => controller.toggleSelection(photo.id),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(SurfaceRadius.tile),
          child: Stack(
            fit: StackFit.expand,
            children: [
              AvifNetworkImage(
                imageUrl: uri.toString(),
                headers: headers,
                fit: BoxFit.cover,
                errorWidget: Container(
                  color: AppSurfaces.of(context).raised,
                  child: const Icon(Icons.broken_image_outlined, size: 32),
                ),
              ),
              if (photo.caption != null && photo.caption!.isNotEmpty)
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 4,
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
                      photo.caption!,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: Colors.white,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              Positioned(
                top: 4,
                left: 4,
                child: Icon(
                  isSelected ? Icons.check_circle : Icons.circle_outlined,
                  color: isSelected ? theme.colorScheme.primary : Colors.white,
                  size: 24,
                  shadows: const [Shadow(blurRadius: 4)],
                ),
              ),
            ],
          ),
        ),
      );
    }

    // Reordering moves the photo within/between folders — gated by
    // canMovePhotos, and by a sort the stored order is actually read by.
    if (!controller.permissions.canMovePhotos || !controller.canReorder) {
      return _buildTileContent(context, theme, uri, headers);
    }

    return DragTarget<int>(
      onWillAcceptWithDetails: (details) => details.data != photo.id,
      onAcceptWithDetails: (_) {},
      onMove: (details) {
        controller.hoverReorder(photo.id);
      },
      builder: (context, candidateData, _) {
        return LongPressDraggable<int>(
          data: photo.id,
          onDragStarted: () => controller.startDrag(photo.id),
          onDragEnd: (_) => controller.endDrag(),
          onDraggableCanceled: (_, _) => controller.cancelDrag(),
          feedback: Material(
            elevation: 4,
            borderRadius: BorderRadius.circular(SurfaceRadius.tile),
            child: SizedBox(
              width: 100,
              height: 100,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(SurfaceRadius.tile),
                child: AvifNetworkImage(
                  imageUrl: uri.toString(),
                  headers: headers,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          child: _buildTileContent(context, theme, uri, headers),
        );
      },
    );
  }

  Widget _buildTileContent(
    BuildContext context,
    ThemeData theme,
    Uri uri,
    Map<String, String> headers,
  ) {
    final menuItems = _menuItems();
    final hasMenu = menuItems.isNotEmpty;
    final tile = GestureDetector(
      onTap: () => _showPhotoDetail(context, uri, headers),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(SurfaceRadius.tile),
        child: Stack(
          fit: StackFit.expand,
          children: [
            AvifNetworkImage(
              imageUrl: uri.toString(),
              headers: headers,
              fit: BoxFit.cover,
              errorWidget: Container(
                color: AppSurfaces.of(context).raised,
                child: const Icon(Icons.broken_image_outlined, size: 32),
              ),
            ),
            if (folderName case final name?)
              PositionedDirectional(
                top: 4,
                start: 4,
                end: hasMenu ? 32 : 4,
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: _FolderBadge(name: name),
                ),
              ),
            if (hasMenu)
              Positioned(
                top: 2,
                right: 2,
                child: TileMenuButton(
                  items: menuItems,
                  onSelected: (value) => _onMenuSelected(context, value),
                ),
              ),
            if (photo.caption != null && photo.caption!.isNotEmpty)
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [Colors.black.withAlpha(180), Colors.transparent],
                    ),
                  ),
                  child: HighlightedText(
                    photo.caption!,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: Colors.white,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
    if (!hasMenu) return tile;
    return ContextMenuRegion<String>(
      itemBuilder: _menuItems,
      onSelected: (value) => _onMenuSelected(context, value),
      child: tile,
    );
  }

  List<PopupMenuEntry<String>> _menuItems() => [
    if (photo.canEditWith(controller.permissions.canUpdatePhotos))
      PopupMenuItem(
        value: 'caption',
        child: Row(
          children: [
            const Icon(Icons.edit, size: 18),
            const SizedBox(width: 8),
            Text(m.photoBoard.caption),
          ],
        ),
      ),
    if (controller.permissions.canDeletePhotos)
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

  String get _softDeleteLabel =>
      ServerFeature.photoTrash ? m.common.remove : m.common.delete;

  void _onMenuSelected(BuildContext context, String value) {
    switch (value) {
      case 'caption':
        _editCaption(context);
      case 'delete':
        _confirmDelete(context);
    }
  }

  void _showPhotoDetail(
    BuildContext context,
    Uri previewUri,
    Map<String, String> headers,
  ) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => PhotoDetailView(
          photo: photo,
          houseId: houseId,
          headers: headers,
          controller: controller,
        ),
      ),
    );
  }

  void _editCaption(BuildContext context) {
    final textController = TextEditingController(text: photo.caption ?? '');
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(m.photoBoard.caption),
        content: TextField(
          controller: textController,
          autofocus: true,
          textCapitalization: TextCapitalization.sentences,
          decoration: InputDecoration(labelText: m.photoBoard.caption),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(m.common.cancel),
          ),
          FilledButton(
            onPressed: () {
              controller.updateCaption(photo, textController.text.trim());
              Navigator.pop(ctx);
            },
            child: Text(m.common.save),
          ),
        ],
      ),
    );
  }

  void _confirmDelete(BuildContext context) {
    showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(m.photoBoard.deleteConfirm),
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
        await controller.deletePhoto(photo);
        if (!context.mounted) return;
        if (ServerFeature.photoTrash) {
          showUndoToast(
            message: m.photoBoard.photoRemoved(1),
            undoLabel: m.checklists.undo,
            onUndo: () => controller.restorePhoto(photo),
            undoFailedMessage: m.photoBoard.restoreFailed,
          );
        } else {
          showAppToast(message: m.photoBoard.photoRemoved(1));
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
}

class _FolderBadge extends StatelessWidget {
  final String name;

  const _FolderBadge({required this.name});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(4, 2, 6, 2),
      decoration: BoxDecoration(
        color: Colors.black.withAlpha(150),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.folder_outlined, size: 12, color: Colors.white),
          const SizedBox(width: 3),
          Flexible(
            child: HighlightedText(
              name,
              style: Theme.of(
                context,
              ).textTheme.labelSmall?.copyWith(color: Colors.white),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
