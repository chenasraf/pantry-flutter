import 'package:material_ui/material_ui.dart';
import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/house.dart';
import 'package:pantry_core/models/note.dart';
import 'package:pantry_core/services/note_service.dart';
import 'package:pantry_core/services/pending_note_share_service.dart';
import 'package:pantry_core/services/prefs_service.dart';
import 'package:pantry_core/services/server_version_service.dart';
import 'package:pantry/theme/app_theme.dart';
import 'package:pantry/utils/app_toast.dart';
import 'package:pantry/widgets/auto_refresh.dart';
import 'package:pantry/widgets/nav_action_offer.dart';
import 'package:pantry_core/utils/note_sort.dart';
import 'package:pantry/widgets/note_selection_actions.dart';
import 'package:pantry/widgets/note_tile.dart';
import 'package:pantry/widgets/overflow_menu.dart';
import 'package:pantry/widgets/sort_picker.dart';
import 'package:pantry/widgets/search_field.dart';
import 'package:pantry/widgets/search_highlight.dart';
import 'package:pantry/views/home/home_app_bar_spec.dart';
import 'package:pantry/views/home/home_floating_nav.dart';
import 'package:pantry/views/home/nav_slots.dart';
import 'package:pantry/widgets/bottom_edge_switcher.dart';
import 'package:pantry/widgets/context_menu.dart';
import 'package:pantry/widgets/selection_bar.dart';
import 'package:provider/provider.dart';
import 'package:pantry/views/settings/interface_settings_view.dart';
import 'note_detail_view.dart';
import 'note_file_sync_actions.dart';
import 'note_form_view.dart';
import 'notes_controller.dart';

class NotesWallView extends StatefulWidget {
  final int houseId;
  final ValueNotifier<Future<void> Function()?>? refreshHolder;

  /// Vertical scroll controller for the notes grid. Owned by the host so iOS
  /// status-bar-tap can scroll this tab to the top.
  final ScrollController? scrollController;

  /// Slot the shared home AppBar reads from while the notes tab is active.
  final ValueNotifier<HomeAppBarSpec?>? appBarSpecHolder;

  /// Slot for the action this tab contributes to the home floating nav's
  /// trailing button.
  final ValueNotifier<NavPrimaryAction?>? navActionHolder;

  /// Slot for the side button stacked above that one.
  final ValueNotifier<NavPrimaryAction?>? sideActionHolder;

  /// Slot for how much of the bottom edge this tab claims, so the floating
  /// nav steps aside for the selection bar.
  final ValueNotifier<NavEdgeClaim>? edgeClaimHolder;

  const NotesWallView({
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
  State<NotesWallView> createState() => _NotesWallViewState();
}

class _NotesWallViewState extends State<NotesWallView> {
  late final _controller = NotesController(houseId: widget.houseId);

  @override
  void initState() {
    super.initState();
    _controller.addListener(_maybeOpenPendingNote);
    _controller.load();
    final holder = widget.refreshHolder;
    if (holder != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        holder.value = _controller.refresh;
      });
    }
    PendingNoteShareService.instance.addListener(_handlePendingShare);
    WidgetsBinding.instance.addPostFrameCallback((_) => _handlePendingShare());
  }

  @override
  void dispose() {
    if (widget.refreshHolder?.value == _controller.refresh) {
      widget.refreshHolder?.value = null;
    }
    PendingNoteShareService.instance.removeListener(_handlePendingShare);
    _controller.removeListener(_maybeOpenPendingNote);
    _controller.dispose();
    super.dispose();
  }

  /// Consume a pending note deep link: once the wall is loaded, open that
  /// note. Cleared whether or not the note is found, so a stale request can't
  /// reopen on a later load.
  void _maybeOpenPendingNote() {
    final id = NoteService.instance.pendingOpenNoteId;
    if (id == null || !mounted || _controller.isLoading) return;
    NoteService.instance.pendingOpenNoteId = null;
    final note = _controller.notes.cast<Note?>().firstWhere(
      (n) => n!.id == id,
      orElse: () => null,
    );
    if (note == null) return;
    // Off the notification, not into it: the wall may be mid-rebuild when the
    // load that answered the link lands.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final colours = noteColours(note, Theme.of(context));
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => NoteDetailView(
            note: note,
            controller: _controller,
            bgColor: colours.ground,
            textColor: colours.ink,
          ),
        ),
      );
    });
  }

  void _handlePendingShare() {
    final share = PendingNoteShareService.instance.takeForHouse(widget.houseId);
    if (share == null || !mounted) return;
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => NoteFormView(
          controller: _controller,
          prefillContent: share.content,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Keep the controller's view of house capabilities fresh; descendants gate
    // off `controller.permissions`.
    _controller.permissions = context.watch<HousePermissions>();
    return ChangeNotifierProvider.value(
      value: _controller,
      child: _NotesWallBody(
        scrollController: widget.scrollController,
        appBarSpecHolder: widget.appBarSpecHolder,
        navActionHolder: widget.navActionHolder,
        sideActionHolder: widget.sideActionHolder,
        edgeClaimHolder: widget.edgeClaimHolder,
      ),
    );
  }
}

class _NotesWallBody extends StatelessWidget {
  final ScrollController? scrollController;
  final ValueNotifier<HomeAppBarSpec?>? appBarSpecHolder;
  final ValueNotifier<NavPrimaryAction?>? navActionHolder;
  final ValueNotifier<NavPrimaryAction?>? sideActionHolder;
  final ValueNotifier<NavEdgeClaim>? edgeClaimHolder;

  const _NotesWallBody({
    this.scrollController,
    this.appBarSpecHolder,
    this.navActionHolder,
    this.sideActionHolder,
    this.edgeClaimHolder,
  });

  /// Hand the shared home AppBar the wall's own actions. Deferred a frame so a
  /// listenable isn't mutated mid-build.
  void _publishAppBarSpec(BuildContext context, NotesController controller) {
    final holder = appBarSpecHolder;
    if (holder == null) return;
    final spec = _appBarSpec(context, controller);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!context.mounted) return;
      holder.value = spec;
    });
  }

  HomeAppBarSpec _appBarSpec(BuildContext context, NotesController controller) {
    if (controller.selectMode) {
      final parts = SelectionAppBarParts(
        context: context,
        countLabel: m.notesWall.selected(controller.selected.length),
        onClose: controller.clearSelection,
        onSelectAll: () => controller.selectAll([
          for (final x
              in controller.isTrashMode
                  ? controller.trashed
                  : controller.visibleNotes)
            x.id,
        ]),
        onClear: controller.clearSelection,
        actions: NoteSelection(controller).actions(context),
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

    return HomeAppBarSpec(
      actions: [
        OverflowButton(
          entries: _overflowEntries(context, controller),
          onSelected: (value, anchor) =>
              _onOverflow(context, controller, value, anchor),
        ),
      ],
    );
  }

  List<OverflowEntry> _overflowEntries(
    BuildContext context,
    NotesController controller,
  ) {
    final adds = tabActionInNavButton(PrefsService.instance, 'notes')
        ? const <NavMenuAction>[]
        : _addActions(context, controller);
    return normalizeOverflow([
      // In neither bottom button, adding a note lives here.
      for (var i = 0; i < adds.length; i++)
        OverflowAction(
          value: 'add:$i',
          icon: adds[i].icon,
          label: adds[i].label,
        ),
      if (adds.isNotEmpty) const OverflowDivider(),
      // Selection mode only enables bulk delete.
      if (controller.permissions.canDeleteNotes)
        OverflowAction(
          value: 'select',
          icon: Icons.checklist,
          label: m.notesWall.selectNotes,
        ),
      const OverflowDivider(),
      OverflowAction(
        value: 'sort',
        icon: Icons.sort,
        label: '${m.common.sort}: ${noteSortLabel(controller.sortBy)}',
      ),
      if (ServerFeature.noteTrash && controller.permissions.canDeleteNotes) ...[
        const OverflowDivider(),
        OverflowAction(
          value: 'view_trash',
          icon: Icons.delete_outline,
          label: m.notesWall.viewTrash,
        ),
      ],
      const OverflowDivider(),
      OverflowAction(
        value: 'settings',
        icon: Icons.tune,
        label: m.notesWall.noteSettings,
      ),
    ]);
  }

  Future<void> _onOverflow(
    BuildContext context,
    NotesController controller,
    String value,
    BuildContext anchor,
  ) async {
    if (value.startsWith('add:')) {
      final adds = _addActions(context, controller);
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
          options: noteSortOptions(),
          selected: controller.sortBy,
        );
        if (picked != null) await controller.setSortBy(picked);
      case 'view_trash':
        await controller.setTrashMode(true);
      case 'settings':
        await InterfacePageView.open(context, InterfacePage.notes);
    }
  }

  List<NavMenuAction> _addActions(
    BuildContext context,
    NotesController controller,
  ) => [
    if (!controller.isTrashMode && controller.permissions.canCreateNotes)
      (
        icon: Icons.note_add_outlined,
        label: m.notesWall.newNote,
        onTap: () => _createNote(context, controller),
      ),
    if (!controller.isTrashMode && canImportNoteFromFile(controller))
      (
        icon: Icons.file_open_outlined,
        label: m.notesWall.importFromNextcloud,
        onTap: () => importNoteFromFile(context, controller),
      ),
  ];

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<NotesController>();
    final prefs = context.watch<PrefsService>();
    _publishAppBarSpec(context, controller);
    final selectionBar =
        controller.selectMode && selectionActionsAtBottom(context);
    final bottomSearch =
        controller.bottomSearchOpen &&
        searchInNavButton(context, 'notes') &&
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
    return NavActionOffer(
      holder: navActionHolder,
      sideHolder: sideActionHolder,
      tab: 'notes',
      onSearch: controller.isTrashMode ? null : controller.openBottomSearch,
      searchActive: controller.search.isNotEmpty,
      actions: _addActions(context, controller),
      child: _content(context, controller, prefs),
    );
  }

  Widget _content(
    BuildContext context,
    NotesController controller,
    PrefsService prefs,
  ) {
    if (controller.isLoading && controller.notes.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (controller.error != null && controller.notes.isEmpty) {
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

    final inTrash = controller.isTrashMode;

    return AutoRefresh(
      interval: AutoRefresh.durationFromSeconds(prefs.notesRefreshSeconds),
      onRefresh: () =>
          inTrash ? controller.refreshTrash() : controller.refresh(),
      child: PopScope(
        canPop:
            !inTrash && !controller.bottomSearchOpen && !controller.selectMode,
        onPopInvokedWithResult: (didPop, _) {
          if (didPop) return;
          if (controller.selectMode) {
            controller.clearSelection();
          } else if (controller.bottomSearchOpen) {
            controller.closeBottomSearch();
          } else if (controller.isTrashMode) {
            controller.setTrashMode(false);
          }
        },
        child: Stack(
          children: [
            Column(
              children: [
                if (inTrash)
                  _TrashBanner(controller: controller)
                else if (!searchInNavButton(context, 'notes'))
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
                              child: _NotesGrid(
                                controller: controller,
                                scrollController: scrollController,
                              ),
                            ),
                          ),
                  ),
                ),
              ],
            ),
            PositionedDirectional(
              start: 0,
              end: 0,
              bottom: 0,
              child: BottomEdgeSwitcher(
                child:
                    (controller.selectMode && selectionActionsAtBottom(context))
                    ? SelectionBar(
                        key: const ValueKey('selection'),
                        actions: NoteSelection(controller).actions(context),
                      )
                    : (controller.bottomSearchOpen &&
                          searchInNavButton(context, 'notes') &&
                          !inTrash)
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

  void _createNote(BuildContext context, NotesController controller) {
    Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (_) => NoteFormView(controller: controller)),
    );
  }
}

class _NotesGrid extends StatelessWidget {
  final NotesController controller;
  final ScrollController? scrollController;

  const _NotesGrid({required this.controller, this.scrollController});

  @override
  Widget build(BuildContext context) {
    final notes = controller.visibleNotes;

    if (notes.isEmpty) {
      return ListView(
        controller: scrollController,
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          const SizedBox(height: 100),
          Center(
            child: Text(
              controller.notes.isEmpty
                  ? m.notesWall.noNotes
                  : m.common.noSearchResults,
            ),
          ),
        ],
      );
    }

    return GridView.builder(
      controller: scrollController,
      physics: const AlwaysScrollableScrollPhysics(),
      // Trailing room for the floating nav the grid scrolls under.
      padding: EdgeInsets.fromLTRB(
        8,
        8,
        8,
        16 + MediaQuery.paddingOf(context).bottom,
      ),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 220,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        childAspectRatio: 1.0,
      ),
      itemCount: notes.length + (controller.draggingId != null ? 0 : 0),
      itemBuilder: (context, index) {
        final note = notes[index];
        if (note.id == controller.draggingId) {
          return Container(decoration: AppSurfaces.of(context).dropTarget());
        }
        return NoteTile(note: note, controller: controller);
      },
    );
  }
}

class _TrashBanner extends StatelessWidget {
  final NotesController controller;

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
              m.notesWall.trashTitle,
              style: TextStyle(color: cs.onSurfaceVariant),
            ),
          ),
          if (controller.trashed.isNotEmpty)
            TextButton.icon(
              onPressed: () => _confirmEmptyTrash(context, controller),
              icon: const Icon(Icons.delete_forever, size: 16),
              label: Text(m.notesWall.emptyTrash),
            ),
          TextButton.icon(
            onPressed: () => controller.setTrashMode(false),
            icon: const Icon(Icons.close, size: 16),
            label: Text(m.notesWall.exitTrash),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmEmptyTrash(
    BuildContext context,
    NotesController controller,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(m.notesWall.emptyTrashConfirm),
        content: Text(m.notesWall.emptyTrashConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(m.common.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(m.notesWall.emptyTrash),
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
          message: m.notesWall.emptyTrashFailed,
          kind: ToastKind.error,
        );
      }
    }
  }
}

class _TrashGrid extends StatelessWidget {
  final NotesController controller;
  final ScrollController? scrollController;

  const _TrashGrid({required this.controller, this.scrollController});

  @override
  Widget build(BuildContext context) {
    final notes = controller.trashed;
    if (notes.isEmpty) {
      return ListView(
        controller: scrollController,
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          const SizedBox(height: 100),
          Center(
            child: Text(
              m.notesWall.trashEmpty,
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
        maxCrossAxisExtent: 220,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        childAspectRatio: 1.0,
      ),
      itemCount: notes.length,
      itemBuilder: (context, index) {
        final note = notes[index];
        return _TrashedNoteTile(note: note, controller: controller);
      },
    );
  }
}

class _TrashedNoteTile extends StatelessWidget {
  final Note note;
  final NotesController controller;

  const _TrashedNoteTile({required this.note, required this.controller});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tile = AppSurfaces.of(context).thumbnail();
    final bgColor = _parseColor(note.color) ?? tile.color!;
    final textColor = bgColor.computeLuminance() > 0.5
        ? Colors.black87
        : Colors.white;
    final selecting = controller.selectMode;
    final isSelected = controller.selected.contains(note.id);

    final card = Opacity(
      opacity: 0.65,
      child: Container(
        padding: const EdgeInsetsDirectional.fromSTEB(12, 12, 4, 12),
        decoration: tile.copyWith(color: bgColor),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                if (selecting)
                  Icon(
                    isSelected ? Icons.check_circle : Icons.circle_outlined,
                    color: isSelected ? theme.colorScheme.primary : textColor,
                    size: 18,
                  )
                else
                  Icon(Icons.delete_outline, color: textColor, size: 16),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    note.title,
                    style: TextStyle(
                      color: textColor,
                      fontWeight: FontWeight.w700,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (!selecting)
                  ContextMenuButton(
                    actions: () => _actions(context),
                    color: textColor,
                  ),
              ],
            ),
            if (note.content != null && note.content!.isNotEmpty) ...[
              const SizedBox(height: 6),
              Expanded(
                child: Padding(
                  padding: const EdgeInsetsDirectional.only(end: 8),
                  child: Text(
                    note.content!,
                    style: TextStyle(color: textColor, fontSize: 12),
                    overflow: TextOverflow.fade,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );

    if (selecting) {
      return GestureDetector(
        onTap: () => controller.toggleSelection(note.id),
        child: card,
      );
    }
    // A trashed note has nothing to open, so a tap offers what can be done
    // with it, the same menu a long-press, right-click or its ⋮ opens.
    return ContextMenuArea(
      actions: () => _actions(context),
      child: GestureDetector(
        onTapUp: (d) => showContextMenu(
          context,
          position: d.globalPosition,
          actions: _actions(context),
        ),
        child: card,
      ),
    );
  }

  List<ContextMenuAction> _actions(BuildContext context) => [
    ContextMenuAction(
      icon: Icons.check_circle_outline,
      label: m.common.select,
      onSelected: () => controller.selectAll([note.id]),
    ),
    ContextMenuAction(
      icon: Icons.restore_from_trash,
      label: m.notesWall.restore,
      onSelected: () => _restore(context),
    ),
    ContextMenuAction(
      icon: Icons.delete_forever,
      label: m.notesWall.permanentlyDelete,
      destructive: true,
      onSelected: () => _permanentlyDelete(context),
    ),
  ];

  Color? _parseColor(String? hex) {
    if (hex == null || hex.isEmpty) return null;
    var h = hex.replaceFirst('#', '');
    if (h.length == 6) h = 'FF$h';
    final v = int.tryParse(h, radix: 16);
    return v != null ? Color(v) : null;
  }

  Future<void> _restore(BuildContext context) async {
    try {
      await controller.restoreNote(note);
    } catch (_) {
      if (context.mounted) {
        showAppToast(message: m.notesWall.restoreFailed, kind: ToastKind.error);
      }
    }
  }

  Future<void> _permanentlyDelete(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(m.notesWall.permanentlyDeleteConfirm),
        content: Text(m.notesWall.permanentlyDeleteConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(m.common.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(m.notesWall.permanentlyDelete),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    try {
      await controller.permanentlyDeleteNote(note);
    } catch (_) {
      if (context.mounted) {
        showAppToast(message: m.notesWall.deleteFailed, kind: ToastKind.error);
      }
    }
  }
}
