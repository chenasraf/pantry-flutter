import 'package:material_ui/material_ui.dart';
import 'package:pantry/theme/app_theme.dart';
import 'package:provider/provider.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/photo.dart';
import 'package:pantry_core/models/share.dart';
import 'package:pantry_core/services/auth_service.dart';
import 'package:pantry_core/services/photo_service.dart';
import 'package:pantry_core/services/prefs_service.dart';
import 'package:pantry_core/services/server_version_service.dart';
import 'package:pantry_core/sync/sync_manager.dart';
import 'package:pantry/utils/app_toast.dart';
import 'package:pantry/utils/image_actions.dart';
import 'package:pantry/views/photos/photo_board_controller.dart';
import 'package:pantry/views/photos/photo_detail_view.dart';
import 'package:pantry_core/widgets/avif_image.dart';
import 'package:pantry/widgets/context_menu.dart';
import 'package:pantry/widgets/search_highlight.dart';
import 'package:pantry/widgets/share_editor_dialog.dart';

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

    final prefs = context.watch<PrefsService>();
    void open(BuildContext context, Offset _) =>
        _showPhotoDetail(context, uri, headers);
    GestureAction gesture(String setting) => gestureActionFor(
      prefs.gestureAction(setting),
      actions: () => _menuActions(context),
      others: {
        'open': open,
        'select': (_, _) => controller.selectAll([photo.id]),
      },
      fallback: open,
    );
    final tap = gesture('photos_tap');
    final hold = gesture('photos_long_press');

    // Reordering moves the photo within/between folders — gated by
    // canMovePhotos, and by a sort the stored order is actually read by.
    if (!controller.permissions.canMovePhotos || !controller.canReorder) {
      return ContextMenuArea(
        actions: () => _menuActions(context),
        onLongPress: hold,
        child: _buildTileContent(context, theme, uri, headers, tap),
      );
    }

    return DragTarget<int>(
      onWillAcceptWithDetails: (details) => details.data != photo.id,
      onAcceptWithDetails: (_) {},
      onMove: (details) {
        controller.hoverReorder(photo.id);
      },
      builder: (context, candidateData, _) {
        return DraggableWithMenu<int>(
          data: photo.id,
          actions: () => _menuActions(context),
          onHeld: hold,
          onDragStarted: () => controller.startDrag(photo.id),
          onDragEnd: controller.endDrag,
          onDragCanceled: controller.cancelDrag,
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
          child: _buildTileContent(context, theme, uri, headers, tap),
        );
      },
    );
  }

  Widget _buildTileContent(
    BuildContext context,
    ThemeData theme,
    Uri uri,
    Map<String, String> headers,
    GestureAction tap,
  ) {
    return GestureDetector(
      onTapUp: (d) => tap(context, d.globalPosition),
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
                end: 32,
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: _FolderBadge(name: name),
                ),
              ),
            PositionedDirectional(
              top: 2,
              end: 2,
              child: ContextMenuButton(
                actions: () => _menuActions(context),
                color: Colors.white,
                shadows: const [Shadow(blurRadius: 4)],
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
  }

  List<ContextMenuAction> _menuActions(BuildContext context) => [
    ContextMenuAction(
      icon: Icons.check_circle_outline,
      label: m.common.select,
      onSelected: () => controller.selectAll([photo.id]),
    ),
    ContextMenuAction(
      icon: Icons.download_outlined,
      label: m.imageActions.download,
      onSelected: () => saveImage(_source),
    ),
    if (canShareImages)
      ContextMenuAction(
        icon: Icons.adaptive.share,
        label: m.imageActions.share,
        onSelected: () => shareImage(_source, anchor: context),
      ),
    if (photo.canEditWith(controller.permissions.canUpdatePhotos))
      ContextMenuAction(
        icon: Icons.edit_outlined,
        label: m.photoBoard.caption,
        onSelected: () => _editCaption(context),
      ),
    if (SyncManager.instance.isOnline &&
        photo.canManageShares(
          uid: AuthService.instance.knownUserId,
          isAdmin: controller.permissions.isAdmin,
        ))
      ContextMenuAction(
        icon: Icons.group_add_outlined,
        label: m.sharing.action,
        onSelected: () => showShareEditor(
          context,
          houseId: houseId,
          entity: ShareEntity.photo,
          entityId: photo.id,
        ),
      ),
    if (controller.permissions.canDeletePhotos)
      ContextMenuAction(
        icon: Icons.delete_outline,
        label: _softDeleteLabel,
        destructive: true,
        onSelected: () => _confirmDelete(context),
      ),
  ];

  ImageSource get _source =>
      () => PhotoService.instance.downloadPhoto(houseId, photo.id);

  String get _softDeleteLabel =>
      ServerFeature.photoTrash ? m.common.remove : m.common.delete;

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
