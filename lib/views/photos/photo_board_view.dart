import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/house.dart';
import 'package:pantry_core/models/photo.dart';
import 'package:pantry_core/services/auth_service.dart';
import 'package:pantry_core/services/photo_service.dart';
import 'package:pantry_core/services/prefs_service.dart';
import 'package:pantry_core/services/server_version_service.dart';
import 'package:pantry_core/utils/photo_sort.dart';
import 'package:pantry/theme/app_theme.dart';
import 'package:pantry/utils/app_toast.dart';
import 'package:pantry/widgets/auto_refresh.dart';
import 'package:pantry_core/widgets/avif_image.dart';
import 'package:pantry/widgets/folder_tile.dart';
import 'package:pantry/widgets/photo_add_actions.dart';
import 'package:pantry/views/home/home_app_bar_spec.dart';
import 'package:pantry/views/home/home_floating_nav.dart';
import 'package:pantry/views/home/nav_slots.dart';
import 'package:pantry/widgets/bottom_edge_switcher.dart';
import 'package:pantry/widgets/context_menu.dart';
import 'package:pantry/widgets/selection_bar.dart';
import 'package:pantry/widgets/photo_selection_actions.dart';
import 'package:pantry/widgets/photo_tile.dart';
import 'package:pantry/widgets/search_field.dart';
import 'package:pantry/widgets/search_highlight.dart';
import 'package:pantry/widgets/overflow_menu.dart';
import 'package:pantry/widgets/sort_picker.dart';
import 'package:pantry/widgets/upload_tile.dart';
import 'package:provider/provider.dart';
import 'package:pantry/views/settings/interface_settings_view.dart';
import 'photo_board_controller.dart';
import 'photo_detail_view.dart';

class PhotoBoardView extends StatefulWidget {
  final int houseId;
  final ValueNotifier<Future<void> Function()?>? refreshHolder;

  /// Vertical scroll controller for the photo grid. Owned by the host so iOS
  /// status-bar-tap can scroll this tab to the top.
  final ScrollController? scrollController;

  /// Slot the shared home AppBar reads from while the photos tab is active.
  final ValueNotifier<HomeAppBarSpec?>? appBarSpecHolder;

  /// Slot for the action this tab contributes to the home floating nav's
  /// trailing button.
  final ValueNotifier<NavPrimaryAction?>? navActionHolder;

  /// Slot for the side button stacked above that one.
  final ValueNotifier<NavPrimaryAction?>? sideActionHolder;

  /// Slot for how much of the bottom edge this tab claims, so the floating
  /// nav steps aside for the selection bar.
  final ValueNotifier<NavEdgeClaim>? edgeClaimHolder;

  const PhotoBoardView({
    super.key,
    required this.houseId,
    this.refreshHolder,
    this.scrollController,
    this.appBarSpecHolder,
    this.navActionHolder,
    this.sideActionHolder,
    this.edgeClaimHolder,
  });

  @override
  State<PhotoBoardView> createState() => _PhotoBoardViewState();
}

class _PhotoBoardViewState extends State<PhotoBoardView> {
  late final _controller = PhotoBoardController(houseId: widget.houseId);

  @override
  void initState() {
    super.initState();
    _controller.addListener(_maybeOpenPendingPhoto);
    _controller.load();
    final holder = widget.refreshHolder;
    if (holder != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        holder.value = _controller.refresh;
      });
    }
  }

  @override
  void dispose() {
    if (widget.refreshHolder?.value == _controller.refresh) {
      widget.refreshHolder?.value = null;
    }
    _controller.removeListener(_maybeOpenPendingPhoto);
    _controller.dispose();
    super.dispose();
  }

  /// Consume a pending photo deep link: once the board is loaded, open that
  /// photo's detail. Cleared whether or not the photo is found, so a stale
  /// request can't reopen on a later load.
  void _maybeOpenPendingPhoto() {
    final id = PhotoService.instance.pendingOpenPhotoId;
    if (id == null || !mounted || _controller.isLoading) return;
    PhotoService.instance.pendingOpenPhotoId = null;
    final photo = _controller.photos.cast<Photo?>().firstWhere(
      (p) => p!.id == id,
      orElse: () => null,
    );
    if (photo == null) return;
    // The viewer pages through the photos the board is currently showing, so
    // the board has to be standing where the photo lives before it opens —
    // otherwise a photo inside a folder opens as whatever is first at the root.
    if (_controller.isTrashMode) unawaited(_controller.setTrashMode(false));
    if (photo.folderId != _controller.currentFolderId) {
      final folderId = photo.folderId;
      folderId == null
          ? _controller.exitFolder()
          : _controller.enterFolder(folderId);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => PhotoDetailView(
            photo: photo,
            houseId: widget.houseId,
            headers: AuthService.instance.credentials?.basicAuthHeaders ?? {},
            controller: _controller,
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    // Keep the controller's view of house capabilities fresh; descendants gate
    // off `controller.permissions`.
    _controller.permissions = context.watch<HousePermissions>();
    return ChangeNotifierProvider.value(
      value: _controller,
      child: _PhotoBoardBody(
        scrollController: widget.scrollController,
        appBarSpecHolder: widget.appBarSpecHolder,
        navActionHolder: widget.navActionHolder,
        sideActionHolder: widget.sideActionHolder,
        edgeClaimHolder: widget.edgeClaimHolder,
      ),
    );
  }
}

class _PhotoBoardBody extends StatelessWidget {
  final ScrollController? scrollController;
  final ValueNotifier<HomeAppBarSpec?>? appBarSpecHolder;
  final ValueNotifier<NavPrimaryAction?>? navActionHolder;
  final ValueNotifier<NavPrimaryAction?>? sideActionHolder;
  final ValueNotifier<NavEdgeClaim>? edgeClaimHolder;

  const _PhotoBoardBody({
    this.scrollController,
    this.appBarSpecHolder,
    this.navActionHolder,
    this.sideActionHolder,
    this.edgeClaimHolder,
  });

  /// Hand the shared home AppBar the folder the board is standing in and the
  /// board's own actions. Deferred a frame so a listenable isn't mutated
  /// mid-build.
  void _publishAppBarSpec(
    BuildContext context,
    PhotoBoardController controller,
  ) {
    final holder = appBarSpecHolder;
    if (holder == null) return;
    final spec = _appBarSpec(context, controller);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!context.mounted) return;
      holder.value = spec;
    });
  }

  HomeAppBarSpec _appBarSpec(
    BuildContext context,
    PhotoBoardController controller,
  ) {
    if (controller.selectMode) {
      final parts = SelectionAppBarParts(
        context: context,
        countLabel: m.photoBoard.selected(controller.selected.length),
        onClose: controller.clearSelection,
        onSelectAll: () => controller.selectAll([
          for (final x
              in controller.isTrashMode
                  ? controller.trashed
                  : controller.visiblePhotos)
            x.id,
        ]),
        onClear: controller.clearSelection,
        actions: PhotoSelection(controller).actions(context),
      );
      return HomeAppBarSpec(
        leading: parts.leading,
        title: parts.title,
        actions: parts.actions,
        hostRefresh: false,
      );
    }

    // The trash banner carries everything else the trash view offers.
    if (controller.isTrashMode) return const HomeAppBarSpec();

    final folder = controller.currentFolder;
    return HomeAppBarSpec(
      leading: folder == null
          ? null
          : IconButton(
              icon: const Icon(Icons.arrow_back),
              tooltip: MaterialLocalizations.of(context).backButtonTooltip,
              onPressed: controller.exitFolder,
            ),
      title: folder == null
          ? null
          : Text(folder.name, overflow: TextOverflow.ellipsis),
      actions: [
        OverflowButton(
          entries: _overflowEntries(controller),
          onSelected: (value, anchor) =>
              _onOverflow(context, controller, value, anchor),
        ),
      ],
    );
  }

  List<OverflowEntry> _overflowEntries(PhotoBoardController controller) {
    final perms = controller.permissions;
    final adds = tabActionInNavButton(PrefsService.instance, 'photos')
        ? const <NavMenuAction>[]
        : controller.addActions;
    return normalizeOverflow([
      // In neither bottom button, adding to the board lives here.
      for (var i = 0; i < adds.length; i++)
        OverflowAction(
          value: 'add:$i',
          icon: adds[i].icon,
          label: adds[i].label,
        ),
      if (adds.isNotEmpty) const OverflowDivider(),
      // Selection mode only enables bulk move/delete — hide it when the user
      // can do neither.
      if (perms.canMovePhotos || perms.canDeletePhotos)
        OverflowAction(
          value: 'select',
          icon: Icons.checklist,
          label: m.photoBoard.selectPhotos,
        ),
      const OverflowDivider(),
      OverflowAction(
        value: 'sort',
        icon: Icons.sort,
        label: '${m.common.sort}: ${photoSortLabel(controller.sortBy)}',
      ),
      OverflowCheckboxAction(
        value: 'folders_first',
        label: m.photoBoard.sort.foldersFirst,
        checked: controller.foldersFirst,
      ),
      if (ServerFeature.photoTrash && perms.canDeletePhotos) ...[
        const OverflowDivider(),
        OverflowAction(
          value: 'view_trash',
          icon: Icons.delete_outline,
          label: m.photoBoard.viewTrash,
        ),
      ],
      const OverflowDivider(),
      OverflowAction(
        value: 'settings',
        icon: Icons.tune,
        label: m.photoBoard.photoSettings,
      ),
    ]);
  }

  Future<void> _onOverflow(
    BuildContext context,
    PhotoBoardController controller,
    String value,
    BuildContext anchor,
  ) async {
    if (value.startsWith('add:')) {
      final adds = controller.addActions;
      final i = int.parse(value.substring(4));
      if (i < adds.length) adds[i].onTap();
      return;
    }
    switch (value) {
      case 'select':
        controller.toggleSelectMode();
      case 'sort':
        final picked = await showSortPicker(
          anchor,
          options: photoSortOptions(),
          selected: controller.sortBy,
        );
        if (picked != null) await controller.setSortBy(picked);
      case 'folders_first':
        await controller.setFoldersFirst(!controller.foldersFirst);
      case 'view_trash':
        await controller.setTrashMode(true);
      case 'settings':
        await InterfacePageView.open(context, InterfacePage.photos);
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<PhotoBoardController>();
    final prefs = context.watch<PrefsService>();
    _publishAppBarSpec(context, controller);
    final selectionBar =
        controller.selectMode && selectionActionsAtBottom(context);
    final bottomSearch =
        controller.bottomSearchOpen &&
        searchInNavButton(context, 'photos') &&
        !selectionBar &&
        !controller.isTrashMode;
    final claimHolder = edgeClaimHolder;
    if (claimHolder != null) {
      final claim = selectionBar || bottomSearch
          ? NavEdgeClaim.whole
          : NavEdgeClaim.none;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) claimHolder.value = claim;
      });
    }

    // A board that couldn't be fetched still has to show what the user just
    // added: offline is exactly when the fetch fails and exactly when an upload
    // is waiting, and a full-screen "failed to load" over it is how a queued
    // photo reads as lost.
    final hasUploads = controller.uploads.isNotEmpty;

    if (controller.isLoading && controller.photos.isEmpty && !hasUploads) {
      return const Center(child: CircularProgressIndicator());
    }

    if (controller.error != null && controller.photos.isEmpty && !hasUploads) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(controller.error!, textAlign: TextAlign.center),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: controller.load,
                child: Text(m.common.retry),
              ),
            ],
          ),
        ),
      );
    }

    final inFolder = controller.currentFolderId != null;
    final inTrash = controller.isTrashMode;

    return AutoRefresh(
      interval: AutoRefresh.durationFromSeconds(prefs.photosRefreshSeconds),
      onRefresh: () =>
          inTrash ? controller.refreshTrash() : controller.refresh(),
      child: PopScope(
        canPop:
            !inFolder && !inTrash && !bottomSearch && !controller.selectMode,
        onPopInvokedWithResult: (didPop, _) {
          if (didPop) return;
          if (controller.selectMode) {
            controller.clearSelection();
            return;
          }
          if (bottomSearch) {
            controller.closeBottomSearch();
            return;
          }
          if (controller.isTrashMode) {
            controller.setTrashMode(false);
            return;
          }
          if (controller.currentFolderId != null) {
            controller.exitFolder();
          }
        },
        child: Stack(
          children: [
            Column(
              children: [
                if (inTrash)
                  _TrashBanner(controller: controller)
                else if (!searchInNavButton(context, 'photos'))
                  Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(12, 8, 12, 0),
                    child: SearchField(
                      controller: controller.searchText,
                      onChanged: controller.setSearch,
                    ),
                  ),
                Expanded(
                  child: RefreshIndicator(
                    onRefresh: inTrash
                        ? controller.refreshTrash
                        : controller.refresh,
                    child: inTrash
                        ? _TrashGrid(
                            controller: controller,
                            scrollController: scrollController,
                          )
                        : NotificationListener<ScrollUpdateNotification>(
                            // Dragging the results puts the keyboard away.
                            onNotification: (n) {
                              if (n.dragDetails != null) {
                                FocusManager.instance.primaryFocus?.unfocus();
                              }
                              return false;
                            },
                            child: SearchHighlightScope(
                              query: controller.search,
                              child: _PhotoGrid(
                                controller: controller,
                                scrollController: scrollController,
                              ),
                            ),
                          ),
                  ),
                ),
              ],
            ),
            PhotoAddActions(
              controller: controller,
              holder: navActionHolder,
              sideHolder: sideActionHolder,
              enabled: !inTrash,
            ),
            PositionedDirectional(
              start: 0,
              end: 0,
              bottom: 0,
              child: BottomEdgeSwitcher(
                child: selectionBar
                    ? SelectionBar(
                        key: const ValueKey('selection'),
                        actions: PhotoSelection(controller).actions(context),
                      )
                    : bottomSearch
                    ? Padding(
                        key: const ValueKey('search'),
                        padding: EdgeInsets.only(
                          bottom: MediaQuery.paddingOf(context).bottom,
                        ),
                        child: BottomSearchBar(
                          onDone: controller.closeBottomSearch,
                          field: SearchField(
                            controller: controller.searchText,
                            onChanged: controller.setSearch,
                            autofocus: true,
                          ),
                        ),
                      )
                    : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TrashBanner extends StatelessWidget {
  final PhotoBoardController controller;

  const _TrashBanner({required this.controller});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      color: AppSurfaces.of(context).raised,
      padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 8, 8),
      child: Row(
        children: [
          Icon(Icons.delete_outline, size: 18, color: cs.onSurfaceVariant),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              m.photoBoard.trashTitle,
              style: TextStyle(color: cs.onSurfaceVariant),
            ),
          ),
          if (controller.trashed.isNotEmpty)
            TextButton.icon(
              onPressed: () => _confirmEmptyTrash(context, controller),
              icon: const Icon(Icons.delete_forever, size: 16),
              label: Text(m.photoBoard.emptyTrash),
            ),
          TextButton.icon(
            onPressed: () => controller.setTrashMode(false),
            icon: const Icon(Icons.close, size: 16),
            label: Text(m.photoBoard.exitTrash),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmEmptyTrash(
    BuildContext context,
    PhotoBoardController controller,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(m.photoBoard.emptyTrashConfirm),
        content: Text(m.photoBoard.emptyTrashConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(m.common.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(m.photoBoard.emptyTrash),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    try {
      await controller.emptyTrash();
    } catch (_) {
      if (context.mounted) {
        showAppToast(
          message: m.photoBoard.emptyTrashFailed,
          kind: ToastKind.error,
        );
      }
    }
  }
}

class _TrashGrid extends StatelessWidget {
  final PhotoBoardController controller;
  final ScrollController? scrollController;

  const _TrashGrid({required this.controller, this.scrollController});

  @override
  Widget build(BuildContext context) {
    final photos = controller.trashed;
    if (photos.isEmpty) {
      return ListView(
        controller: scrollController,
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          const SizedBox(height: 100),
          Center(
            child: Text(
              m.photoBoard.trashEmpty,
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
      );
    }
    return GridView.builder(
      controller: scrollController,
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.fromLTRB(
        8,
        8,
        8,
        16 + MediaQuery.paddingOf(context).bottom,
      ),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 180,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
      ),
      itemCount: photos.length,
      itemBuilder: (context, index) {
        final photo = photos[index];
        return _TrashedPhotoTile(photo: photo, controller: controller);
      },
    );
  }
}

class _TrashedPhotoTile extends StatelessWidget {
  final Photo photo;
  final PhotoBoardController controller;

  const _TrashedPhotoTile({required this.photo, required this.controller});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final uri = PhotoService.instance.photoPreviewUri(
      controller.houseId,
      photo.id,
    );
    final headers = AuthService.instance.credentials?.basicAuthHeaders ?? {};
    final selecting = controller.selectMode;
    final isSelected = controller.selected.contains(photo.id);

    final tile = ClipRRect(
      borderRadius: BorderRadius.circular(SurfaceRadius.tile),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Opacity(
            opacity: 0.7,
            child: AvifNetworkImage(
              imageUrl: uri.toString(),
              headers: headers,
              fit: BoxFit.cover,
              errorWidget: Container(
                color: AppSurfaces.of(context).raised,
                child: const Icon(Icons.broken_image_outlined, size: 32),
              ),
            ),
          ),
          PositionedDirectional(
            top: 4,
            start: 4,
            child: Icon(
              selecting
                  ? (isSelected ? Icons.check_circle : Icons.circle_outlined)
                  : Icons.delete_outline,
              color: selecting && isSelected
                  ? theme.colorScheme.primary
                  : Colors.white,
              size: selecting ? 24 : 20,
              shadows: const [Shadow(blurRadius: 4)],
            ),
          ),
          if (!selecting)
            PositionedDirectional(
              top: 2,
              end: 2,
              child: ContextMenuButton(
                actions: () => _actions(context),
                color: Colors.white,
                shadows: const [Shadow(blurRadius: 4)],
              ),
            ),
        ],
      ),
    );

    if (selecting) {
      return GestureDetector(
        onTap: () => controller.toggleSelection(photo.id),
        child: tile,
      );
    }
    // A trashed photo has nothing to open, so a tap offers what can be done
    // with it, the same menu a long-press, right-click or its ⋮ opens.
    return ContextMenuArea(
      actions: () => _actions(context),
      child: GestureDetector(
        onTapUp: (d) => showContextMenu(
          context,
          position: d.globalPosition,
          actions: _actions(context),
        ),
        child: tile,
      ),
    );
  }

  List<ContextMenuAction> _actions(BuildContext context) => [
    ContextMenuAction(
      icon: Icons.check_circle_outline,
      label: m.common.select,
      onSelected: () => controller.selectAll([photo.id]),
    ),
    ContextMenuAction(
      icon: Icons.restore_from_trash,
      label: m.photoBoard.restore,
      onSelected: () => _restore(context),
    ),
    ContextMenuAction(
      icon: Icons.delete_forever,
      label: m.photoBoard.permanentlyDelete,
      destructive: true,
      onSelected: () => _permanentlyDelete(context),
    ),
  ];

  Future<void> _restore(BuildContext context) async {
    try {
      await controller.restorePhoto(photo);
    } catch (_) {
      if (context.mounted) {
        showAppToast(
          message: m.photoBoard.restoreFailed,
          kind: ToastKind.error,
        );
      }
    }
  }

  Future<void> _permanentlyDelete(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(m.photoBoard.permanentlyDeleteConfirm),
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
      await controller.permanentlyDeletePhoto(photo);
    } catch (_) {
      if (context.mounted) {
        showAppToast(message: m.photoBoard.deleteFailed, kind: ToastKind.error);
      }
    }
  }
}

class _PhotoGrid extends StatelessWidget {
  final PhotoBoardController controller;
  final ScrollController? scrollController;

  const _PhotoGrid({required this.controller, this.scrollController});

  @override
  Widget build(BuildContext context) {
    final folders = controller.visibleFolders;
    final photos = controller.visiblePhotos;

    // An upload draws in the folder it will land in, so a queued one — which
    // may sit there for days — isn't shown twice or in the wrong place.
    final activeUploads = controller.uploads
        .where(
          (t) =>
              (!t.done || t.error != null) &&
              t.folderId == controller.currentFolderId,
        )
        .toList();

    // An upload in flight, waiting on the queue, or failed is the only thing on
    // an otherwise empty board — telling the user there are no photos while
    // their photo sits right there is how it reads as lost.
    final searching = controller.search.isNotEmpty;
    // Inside a folder, a search that comes up short can look through the
    // whole board instead.
    final everywhere = searching && controller.currentFolderId != null
        ? Padding(
            padding: const EdgeInsets.all(12),
            child: Center(
              child: TextButton.icon(
                onPressed: controller.exitFolder,
                icon: const Icon(Icons.travel_explore),
                label: Text(m.photoBoard.searchEverywhere),
              ),
            ),
          )
        : null;

    if (folders.isEmpty && photos.isEmpty && activeUploads.isEmpty) {
      return ListView(
        controller: scrollController,
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          const SizedBox(height: 100),
          Center(
            child: Text(
              searching ? m.common.noSearchResults : m.photoBoard.noPhotos,
            ),
          ),
          ?everywhere,
        ],
      );
    }

    final items = <_GridItem>[];
    if (controller.foldersFirst) {
      for (final f in folders) {
        items.add(_GridItem.folder(f));
      }
    }
    // Insert upload tiles before photos
    for (final t in activeUploads) {
      items.add(_GridItem.upload(t));
    }
    for (final p in photos) {
      if (p.id == controller.draggingId) {
        // Show a placeholder in the dragged photo's current sorted position
        items.add(_GridItem.placeholder());
      } else {
        items.add(_GridItem.photo(p));
      }
    }
    if (!controller.foldersFirst) {
      for (final f in folders) {
        items.add(_GridItem.folder(f));
      }
    }

    final bottom = 16 + MediaQuery.paddingOf(context).bottom;
    return CustomScrollView(
      controller: scrollController,
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        SliverPadding(
          // Trailing room for the floating nav the grid scrolls under.
          padding: EdgeInsets.fromLTRB(
            8,
            8,
            8,
            everywhere == null ? bottom : 0,
          ),
          sliver: SliverGrid.builder(
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 180,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
            ),
            itemCount: items.length,
            itemBuilder: (context, index) => _tile(context, items[index]),
          ),
        ),
        if (everywhere != null)
          SliverPadding(
            padding: EdgeInsets.only(bottom: bottom),
            sliver: SliverToBoxAdapter(child: everywhere),
          ),
      ],
    );
  }

  Widget _tile(BuildContext context, _GridItem item) {
    if (item.folder != null) {
      return FolderTile(
        folder: item.folder!,
        photoCount: controller.folderPhotoCount(item.folder!.id),
        previewPhotos: controller.folderPreviewPhotos(item.folder!.id),
        houseId: controller.houseId,
        controller: controller,
      );
    }
    if (item.isPlaceholder) {
      return Container(decoration: AppSurfaces.of(context).dropTarget());
    }
    if (item.upload != null) {
      return UploadTile(task: item.upload!, controller: controller);
    }
    return PhotoTile(
      photo: item.photo!,
      houseId: controller.houseId,
      controller: controller,
      folderName: controller.searchingEverywhere
          ? controller.folderName(item.photo!.folderId)
          : null,
    );
  }
}

class _GridItem {
  final Photo? photo;
  final PhotoFolder? folder;
  final UploadTask? upload;
  final bool isPlaceholder;

  _GridItem.photo(this.photo)
    : folder = null,
      upload = null,
      isPlaceholder = false;
  _GridItem.folder(this.folder)
    : photo = null,
      upload = null,
      isPlaceholder = false;
  _GridItem.upload(this.upload)
    : photo = null,
      folder = null,
      isPlaceholder = false;
  _GridItem.placeholder()
    : photo = null,
      folder = null,
      upload = null,
      isPlaceholder = true;
}
