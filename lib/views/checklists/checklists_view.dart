import 'dart:async';

import 'package:flutter/foundation.dart' show setEquals;
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/store.dart' as models;
import 'package:pantry_core/models/label.dart' as models;
import 'package:pantry_core/models/checklist.dart';
import 'package:pantry_core/models/house.dart';
import 'package:pantry_core/models/list_recurrence.dart';
import 'package:pantry_core/models/shopping_estimate.dart';
import 'package:pantry_core/services/checklist_service.dart';
import 'package:pantry_core/services/prefs_service.dart';
import 'package:pantry_core/services/server_version_service.dart';
import 'package:pantry_core/utils/stock_rules.dart';
import 'package:pantry_core/sync/sync_manager.dart';
import 'package:pantry_core/utils/price.dart';
import 'package:pantry/utils/form_factor.dart';
import 'package:pantry/widgets/auto_refresh.dart';
import 'package:pantry/views/home/home_app_bar_spec.dart';
import 'package:pantry/views/home/home_floating_nav.dart';
import 'package:pantry/views/home/home_nav_rail.dart';
import 'package:pantry/widgets/search_highlight.dart';
import 'package:pantry/widgets/bottom_edge_switcher.dart';
import 'package:pantry/widgets/selection_bar.dart';
import 'package:pantry/widgets/search_field.dart';
import 'package:pantry/views/home/nav_slots.dart';
import 'checklist_item_list.dart';
import 'checklist_item_tile.dart';
import 'checklists_banners.dart';
import 'checklists_body_controller.dart';
import 'checklists_controller.dart';
import 'checklists_empty_states.dart';
import 'checklists_filter_bar.dart';
import 'checklists_search_footer.dart';
import 'package:pantry_core/utils/search_operators.dart';
import 'checklists_selection_bar.dart';
import 'item_compose_bar.dart';
import 'item_defaults_view.dart';
import 'package:pantry/utils/item_modal_route.dart';
import 'item_form_view.dart';
import 'progress_hero.dart';
import 'swipe_reveal_row.dart';
import 'package:pantry/utils/app_toast.dart';
import 'package:pantry/views/onboarding/app_tour.dart';

class ChecklistsView extends StatefulWidget {
  final int houseId;
  final ValueNotifier<Future<void> Function()?>? refreshHolder;

  /// Slot the shared home AppBar reads from while the checklists tab is
  /// active. ChecklistsView writes a fresh spec whenever any state that
  /// affects the AppBar changes (list switched, search toggled, sort changed,
  /// etc.).
  final ValueNotifier<HomeAppBarSpec?>? appBarSpecHolder;

  /// Vertical scroll controller for the items list. Owned by the host so iOS
  /// status-bar-tap can scroll this tab to the top via the host's
  /// [WidgetsBindingObserver.handleStatusBarTap].
  final ScrollController? scrollController;

  /// Slot for the action this tab contributes to the home floating nav's
  /// trailing button.
  final ValueNotifier<NavPrimaryAction?>? navActionHolder;

  /// Slot for the side button stacked above that one.
  final ValueNotifier<NavPrimaryAction?>? sideActionHolder;

  /// How much of the bottom edge this tab is using, so the floating nav can
  /// share the row with a resting compose bar and get out of the way of a
  /// focused one.
  final ValueNotifier<NavEdgeClaim>? edgeClaimHolder;

  /// Slot the side rail reads this view's lists from, to nest them under its
  /// destination.
  final ValueNotifier<HomeNavListsSpec?>? navListsHolder;

  /// Pins the view to one kind of list, for the Inventories tab. Null shows
  /// every kind but [excludedKinds], switched between in the list switcher.
  final ListKind? section;

  /// Kinds a lists view leaves to a tab of their own.
  final Set<ListKind> excludedKinds;

  const ChecklistsView({
    super.key,
    required this.houseId,
    this.refreshHolder,
    this.appBarSpecHolder,
    this.scrollController,
    this.navActionHolder,
    this.sideActionHolder,
    this.edgeClaimHolder,
    this.navListsHolder,
    this.section,
    this.excludedKinds = const {},
  });

  @override
  State<ChecklistsView> createState() => _ChecklistsViewState();
}

class _ChecklistsViewState extends State<ChecklistsView>
    with WidgetsBindingObserver {
  late final _controller = ChecklistsController(
    houseId: widget.houseId,
    section: widget.section,
  )..excludedKinds = widget.excludedKinds;

  /// Polls the server on the user-configured checklist interval (default 30s)
  /// so the list stays current without a pull-to-refresh. Paused while
  /// backgrounded (a fresh refresh fires on resume); soft views route through a
  /// silent in-place refresh so they don't flash a spinner mid-read. A `null`
  /// interval means auto-refresh is off.
  Timer? _backgroundRefreshTimer;
  Duration? _activeRefreshInterval;

  Duration? get _refreshInterval => AutoRefresh.durationFromSeconds(
    PrefsService.instance.checklistRefreshSeconds,
  );

  @override
  void initState() {
    super.initState();
    _controller.load();
    WidgetsBinding.instance.addObserver(this);
    _activeRefreshInterval = _refreshInterval;
    _startBackgroundRefreshTimer();
    // Restart the timer when the user changes the checklist refresh interval.
    PrefsService.instance.addListener(_onPrefsChanged);
    final holder = widget.refreshHolder;
    if (holder != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        holder.value = _controller.refresh;
      });
    }
  }

  void _startBackgroundRefreshTimer() {
    _backgroundRefreshTimer?.cancel();
    final interval = _refreshInterval;
    if (interval == null) {
      _backgroundRefreshTimer = null;
      return;
    }
    _backgroundRefreshTimer = Timer.periodic(interval, (_) {
      if (_controller.isSoftView) {
        _controller.refreshSoftView();
      } else {
        _controller.poll();
      }
    });
  }

  void _onPrefsChanged() {
    final interval = _refreshInterval;
    if (interval == _activeRefreshInterval) return;
    _activeRefreshInterval = interval;
    _startBackgroundRefreshTimer();
  }

  void _stopBackgroundRefreshTimer() {
    _backgroundRefreshTimer?.cancel();
    _backgroundRefreshTimer = null;
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        // Skip the resume refresh when auto-refresh is off — "off" means no
        // automatic server calls, only manual pull-to-refresh.
        if (_refreshInterval != null) _controller.poll();
        _startBackgroundRefreshTimer();
      case AppLifecycleState.hidden:
      case AppLifecycleState.paused:
      case AppLifecycleState.detached:
        _stopBackgroundRefreshTimer();
      case AppLifecycleState.inactive:
        break;
    }
  }

  @override
  void didUpdateWidget(ChecklistsView old) {
    super.didUpdateWidget(old);
    // Leaving a now-excluded kind switches lists, which notifies; that waits
    // for the frame being built to finish.
    if (!setEquals(widget.excludedKinds, old.excludedKinds)) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _controller.excludedKinds = widget.excludedKinds;
      });
    }
  }

  @override
  void dispose() {
    PrefsService.instance.removeListener(_onPrefsChanged);
    _stopBackgroundRefreshTimer();
    WidgetsBinding.instance.removeObserver(this);
    if (widget.refreshHolder?.value == _controller.refresh) {
      widget.refreshHolder?.value = null;
    }
    // NOTE: we intentionally do NOT clear `appBarSpecHolder.value` here.
    // Mutating a listenable during dispose triggers ValueListenableBuilder to
    // call setState while the framework's element tree is locked (during
    // unmount), which throws. The spec gets overwritten the next time a
    // ChecklistsView mounts, and home_view's `isChecklistsTab` guard makes
    // any stale spec value irrelevant when we're not on tab 0.
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Keep the controller's view of house capabilities fresh; descendants
    // (sheets, item tiles, the compose bar) gate off `controller.permissions`.
    _controller.permissions = context.watch<HousePermissions>();
    return ChangeNotifierProvider.value(
      value: _controller,
      child: _Body(
        appBarSpecHolder: widget.appBarSpecHolder,
        scrollController: widget.scrollController,
        navActionHolder: widget.navActionHolder,
        sideActionHolder: widget.sideActionHolder,
        edgeClaimHolder: widget.edgeClaimHolder,
        navListsHolder: widget.navListsHolder,
      ),
    );
  }
}

class _Body extends StatefulWidget {
  final ValueNotifier<HomeAppBarSpec?>? appBarSpecHolder;
  final ScrollController? scrollController;
  final ValueNotifier<NavPrimaryAction?>? navActionHolder;
  final ValueNotifier<NavPrimaryAction?>? sideActionHolder;
  final ValueNotifier<NavEdgeClaim>? edgeClaimHolder;
  final ValueNotifier<HomeNavListsSpec?>? navListsHolder;

  const _Body({
    this.appBarSpecHolder,
    this.scrollController,
    this.navActionHolder,
    this.sideActionHolder,
    this.edgeClaimHolder,
    this.navListsHolder,
  });

  @override
  State<_Body> createState() => _BodyState();
}

class _BodyState extends State<_Body> {
  late final ChecklistsBodyController _body;

  @override
  void initState() {
    super.initState();
    _body = ChecklistsBodyController(
      domain: context.read<ChecklistsController>(),
      scrollController: widget.scrollController,
      appBarSpecHolder: widget.appBarSpecHolder,
    );
    _body.attach();
    // Drop whatever the previous tab body left in the nav slot. An offer from
    // this one looks identical and would be discarded as unchanged, leaving the
    // button wired to a body that is gone.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      widget.navActionHolder?.value = null;
      widget.sideActionHolder?.value = null;
    });
  }

  @override
  void dispose() {
    _body.dispose();
    super.dispose();
  }

  /// The lists the rail draws, in the order the switcher shows them and with
  /// the same "All lists" and "All inventories" entries at the head of their
  /// kind — only the kinds this view opens.
  HomeNavListsSpec _buildNavListsSpec(ChecklistsController controller) {
    final realLists = ServerFeature.checklistSort
        ? controller.sortedLists
        : controller.lists;
    final kinds = controller.shownKinds;
    return HomeNavListsSpec(
      lists: [
        for (final kind in const [ListKind.checklist, ListKind.inventory])
          if (kinds.contains(kind) && controller.hasAllView(kind))
            allListsSentinel(controller.houseId, kind: kind),
        ...realLists.where(
          (l) => !isAllListsId(l.id) && kinds.contains(l.kind),
        ),
      ],
      currentListId: controller.currentList?.id,
      onSelect: (list) {
        if (controller.currentList?.id == list.id) return;
        controller.selectList(list);
      },
      kinds: kinds,
      onSelectKind: ServerFeature.listKinds && kinds.length > 1
          ? controller.selectKind
          : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<ChecklistsBodyController>.value(
      value: _body,
      child: Builder(
        builder: (context) {
          final controller = context.watch<ChecklistsController>();
          final body = context.watch<ChecklistsBodyController>();

          // Offer the lists to the side rail, which nests them under the
          // checklists destination. Published ahead of the states below so a
          // house with nothing loaded yet empties the rail instead of leaving
          // the previous house's lists sitting in it.
          final navLists = _buildNavListsSpec(controller);
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted) return;
            widget.navListsHolder?.value = navLists;
          });

          if (controller.isLoading && controller.lists.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }
          if (controller.error != null && controller.lists.isEmpty) {
            return ChecklistsErrorView(
              message: controller.error!,
              onRetry: controller.load,
            );
          }
          if (controller.lists.isEmpty ||
              (controller.currentList == null && ServerFeature.listKinds)) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (!mounted) return;
              widget.appBarSpecHolder?.value = body.buildAppBarSpec(
                context,
                null,
              );
              widget.navActionHolder?.value = null;
              widget.sideActionHolder?.value = null;
            });
            return ChecklistsNoListsEmptyState(
              kind: controller.kind,
              onCreate: () => body.openSwitcher(context),
            );
          }

          final list = controller.currentList;
          final isMeta = controller.isMetaMode;
          // The per-list filter only exists in the "All" views, where it
          // narrows by the lists of the view's kind. Outside them, an empty
          // set means it never narrows anything.
          final kindListIds = {
            for (final l in controller.listsOfKind(controller.kind)) l.id,
          };
          final selectedListIds = isMeta
              ? PrefsService.instance.checklistListFilter.intersection(
                  kindListIds,
                )
              : const <int>{};
          final filteredItems = body.applyFilters(
            controller.items,
            selectedListIds,
          );
          final activeItems = filteredItems.where((i) => !i.done).toList();
          final doneItems = filteredItems.where((i) => i.done).toList();
          final archivedMatches = body.archivedMatches(selectedListIds);
          body.visibleItemIds = [for (final i in filteredItems) i.id];
          final selectionBarShown =
              controller.selectionMode && selectionActionsAtBottom(context);
          final searchAllLists =
              body.search.isNotEmpty && body.canSearchAllLists
              ? body.searchAllLists
              : null;
          // Inventories are left out: their quantity is what's on hand, not
          // what to buy. With a single store filtered, prices resolve against
          // that store as they do on a trip there.
          final estimate =
              ServerFeature.itemPrice &&
                  !controller.isInventoryKind &&
                  !controller.isSoftView
              ? formatShoppingEstimate(
                  estimateItemsTotal(
                    activeItems,
                    body.selectedStoreIds.length == 1
                        ? body.selectedStoreIds.first
                        : null,
                  ),
                )
              : null;
          final prefs = context.watch<PrefsService>();
          // Drag-to-reorder is only meaningful under custom sort, and only when
          // the active partition is the full set: reordering writes sort_order
          // across the partition, so a category/search filter (or the
          // cross-list meta view) would persist a partial, wrong order. Gate it
          // to the unfiltered case. It also requires a long-press action that
          // shares long-press with the drag (the menu or multi-select); any
          // other choice frees long-press for it.
          final baseReorderable =
              const {
                'menu',
                'multiselect',
              }.contains(prefs.defaultItemLongPressAction) &&
              !isMeta &&
              !controller.isSoftView &&
              !controller.selectionMode &&
              body.selectedCategoryIds.isEmpty &&
              !body.noCategorySelected &&
              body.selectedStoreIds.isEmpty &&
              !body.noStoreSelected &&
              body.selectedLabelIds.isEmpty &&
              !body.noLabelSelected &&
              !body.priceFilter.isActive &&
              !(controller.isInventoryKind && body.stockFilterActive) &&
              body.search.isEmpty &&
              controller.isCurrentListWritable;
          final canReorder =
              controller.effectiveSortBy == 'custom' && baseReorderable;
          // Within-group drag: category/store sort, gated on the server
          // ordering within groups by sort_order. Constrained to the dragged
          // item's own category block / store column by the per-group
          // reorderables.
          final canReorderGroups =
              baseReorderable &&
              controller.canReorderWithinGroups &&
              (controller.effectiveSortBy == 'category' ||
                  controller.effectiveSortBy == 'store');
          final total = controller.items
              .where((i) => i.deletedAt == null)
              .length;
          final done = controller.items.where((i) => i.done).length;

          final isCards = prefs.checklistView == 'cards';
          final doneCollapsed = prefs.checklistDoneCollapsed;
          final isEmptyList =
              controller.items.isEmpty && !controller.isSoftView;

          // Only categories that have at least one item on this list (excluding
          // trashed items) belong in the filter row — there's no value in
          // letting the user filter by a category that produces zero results.
          // Sort order is preserved from `controller.sortedCategories`.
          final activeCategoryIds = <int>{
            for (final i in controller.items)
              if (i.deletedAt == null && i.categoryId != null) i.categoryId!,
          };
          final filterCategories = controller.sortedCategories
              .where((c) => activeCategoryIds.contains(c.id))
              .toList();
          // The "No category" chip only earns a spot when there's actually an
          // uncategorized item to filter down to.
          final hasUncategorized = controller.items.any(
            (i) => i.deletedAt == null && i.categoryId == null,
          );

          // Store filter mirrors categories, gated on the capability. Only
          // stores with at least one (non-trashed) item on this list are
          // offered.
          final storesEnabled = ServerFeature.stores;
          final activeStoreIds = <int>{
            if (storesEnabled)
              for (final i in controller.items)
                if (i.deletedAt == null) ...i.storeIds,
          };
          final filterStores = storesEnabled
              ? controller.sortedStores
                    .where((s) => activeStoreIds.contains(s.id))
                    .toList()
              : const <models.Store>[];
          final hasNoStoreItems =
              storesEnabled &&
              controller.items.any(
                (i) => i.deletedAt == null && i.storeIds.isEmpty,
              );
          // Offer the store filter only when there's something to filter by.
          final showStoreFilter =
              storesEnabled && (filterStores.isNotEmpty || hasNoStoreItems);

          // Label filter mirrors stores, gated on the `labels` capability. Only
          // labels with at least one (non-trashed) item on this list are
          // offered.
          final labelsEnabled = ServerFeature.labels;
          final activeLabelIds = <int>{
            if (labelsEnabled)
              for (final i in controller.items)
                if (i.deletedAt == null) ...i.labelIds,
          };
          final filterLabels = labelsEnabled
              ? controller.sortedLabels
                    .where((l) => activeLabelIds.contains(l.id))
                    .toList()
              : const <models.Label>[];
          final hasNoLabelItems =
              labelsEnabled &&
              controller.items.any(
                (i) => i.deletedAt == null && i.labelIds.isEmpty,
              );
          final showLabelFilter =
              labelsEnabled && (filterLabels.isNotEmpty || hasNoLabelItems);

          // Price filter mirrors the store gate (and the web app): shown only
          // when the server supports prices and at least one (non-trashed) item
          // actually carries one.
          final showPriceFilter =
              ServerFeature.itemPrice &&
              controller.items.any((i) => i.deletedAt == null && i.hasPrice);

          final showStockFilter =
              controller.isInventoryKind && ServerFeature.inventoryStock;
          final stockNeedsRestockCount = showStockFilter
              ? controller.items
                    .where((i) => i.deletedAt == null && i.needsStockRestock)
                    .length
              : 0;
          if (showStockFilter &&
              controller.section ==
                  ChecklistService.instance.pendingLinkSection &&
              ChecklistService.instance.pendingNeedsRestockFilter &&
              !controller.isLoading) {
            ChecklistService.instance.pendingNeedsRestockFilter = false;
            WidgetsBinding.instance.addPostFrameCallback(
              (_) => body.showNeedsRestock(),
            );
          }
          final stockInStockCount = showStockFilter
              ? controller.items.where((i) => i.deletedAt == null).length -
                    stockNeedsRestockCount
              : 0;

          // The per-list filter (All-lists view only) offers every list, even
          // ones with no items in the current view — unlike categories, an
          // empty list is still a meaningful thing to focus on.
          final filterLists = isMeta
              ? controller.sortedListsOfKind(controller.kind)
              : const <ChecklistList>[];

          // Start / resume shopping, offered to the bottom buttons. A live
          // trip extends the button into a labelled pill, which is what
          // separates "resume" from "start" at a glance. In neither button, it
          // lives in the overflow menu instead.
          final shoppingAction =
              ServerFeature.shopping &&
                  controller.isChecklistKind &&
                  !controller.isSoftView
              ? NavPrimaryAction(
                  icon: body.shoppingSession != null
                      ? Icons.play_arrow
                      : Icons.shopping_cart,
                  label: body.shoppingSession != null
                      ? m.shopping.resumeShopping
                      : m.shopping.startShopping,
                  extended: body.shoppingSession != null,
                  onTap: () => body.openShopping(context),
                )
              : null;
          final slots = resolveNavSlots(
            context,
            tab: 'lists',
            action: shoppingAction,
            search: NavPrimaryAction(
              icon: Icons.search,
              label: m.common.search,
              // Lit while anything narrows the list, typed or picked.
              badge:
                  body.searchCtrl.text.trim().isNotEmpty ||
                  body.filtersActive(selectedListIds),
              tourStep: TourStep.navSearch,
              onTap: () {
                body.openBottomSearch();
                AppTour.instance.reached(TourStep.navSearch);
              },
            ),
          );
          body.searchAtBottom = slots.searchAtBottom;
          if (TourActiveScope.of(context)) {
            final motion = bottomEdgeMotion(context);
            AppTour.instance
              ..prepareWith(
                TourStep.navSearch,
                slots.searchAtBottom
                    ? () {
                        body.closeBottomSearch();
                        return Future.delayed(motion);
                      }
                    : null,
              )
              ..prepareWith(
                TourStep.searchField,
                slots.searchAtBottom
                    ? () {
                        body.openBottomSearch();
                        return Future.delayed(motion);
                      }
                    : null,
              );
          }
          final bottomSearch =
              slots.searchAtBottom &&
              body.bottomSearchOpen &&
              !selectionBarShown;
          final composeOnTop = prefs.composeBarOnTop;
          final showCompose =
              !controller.isSoftView &&
              !controller.selectionMode &&
              list != null &&
              controller.canAddItemsHere;
          // A focused compose bar and the selection bar each take the whole
          // bottom edge, and the nav gets out of the way rather than stacking.
          // A resting compose bar only asks the nav not to stack on top of it.
          final edgeClaim =
              body.composeActive || selectionBarShown || bottomSearch
              ? NavEdgeClaim.whole
              : showCompose && !composeOnTop
              ? NavEdgeClaim.shared
              : NavEdgeClaim.none;

          // Push the current AppBar contents up to the shared home AppBar slot,
          // and the nav's share of this tab alongside it. Done in a post-frame
          // callback so we don't mutate a listenable during build, which would
          // trigger a rebuild storm.
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted) return;
            widget.appBarSpecHolder?.value = body.buildAppBarSpec(
              context,
              list,
            );
            widget.navActionHolder?.value = slots.main;
            widget.sideActionHolder?.value = slots.side;
            widget.edgeClaimHolder?.value = edgeClaim;
          });

          return PopScope(
            canPop: !bottomSearch,
            onPopInvokedWithResult: (didPop, _) {
              if (!didPop) body.closeBottomSearch();
            },
            child: LayoutBuilder(
              builder: (context, constraints) {
                // The add-item bar overlays the list via a Stack so its
                // expanding trays grow over the rows instead of being squeezed
                // by them. The maxHeight ceiling funnels down to the bar's
                // internal Flexible+scroll view, which scrolls only when even
                // that isn't enough (tiny screen + keyboard up).
                Widget composeBar(
                  ChecklistList list,
                  double maxHeight,
                ) => ConstrainedBox(
                  constraints: BoxConstraints(maxHeight: maxHeight),
                  child: Builder(
                    builder: (context) {
                      final meta = controller.isMetaMode;
                      // In meta mode, drop the synthetic from the picker —
                      // it's not a real target — and offer the lists of the
                      // view's kind.
                      final realLists = meta
                          ? controller.listsOfKind(list.kind)
                          : null;
                      // Heal an orphaned selection (target list was
                      // deleted since last add) by clearing it silently.
                      if (meta &&
                          body.composeTargetListId != null &&
                          !realLists!.any(
                            (l) => l.id == body.composeTargetListId,
                          )) {
                        body.composeTargetListId = null;
                      }
                      // Existing items on the target list, surfaced as
                      // fuzzy "reuse instead of duplicate" suggestions
                      // while typing. Gated on the reuse capability and
                      // the check permission — reuse un-checks a done
                      // item.
                      final reuseTargetId = meta
                          ? body.composeTargetListId
                          : list.id;
                      final reuseActive =
                          ServerFeature.reuseExistingItems &&
                          controller.permissions.canCheckItems &&
                          reuseTargetId != null;
                      final reuseCandidates = reuseActive
                          ? [
                              for (final i in controller.items)
                                if (i.deletedAt == null &&
                                    i.listId == reuseTargetId)
                                  i,
                            ]
                          : const <ListItem>[];
                      // Archived items join the reuse pool only when the
                      // user opts in and the server advertises the
                      // capability; the controller fetches them lazily and
                      // keeps them live.
                      final suggestArchived =
                          reuseActive &&
                          ServerFeature.prefSuggestArchivedItems &&
                          prefs.suggestArchivedItems;
                      final archivedReuseCandidates = suggestArchived
                          ? controller.archivedReuseCandidates(reuseTargetId)
                          : const <ListItem>[];
                      // Drawing a template item happens on the server, so its
                      // suggestions are offered only while online.
                      final drawFromTemplates =
                          reuseTargetId != null &&
                          controller.drawsFromTemplates(reuseTargetId) &&
                          controller.permissions.canAddItems &&
                          SyncManager.instance.isOnline;
                      return TourTarget(
                        step: TourStep.compose,
                        child: ItemComposeBar(
                          key: body.composeKey,
                          listName: list.name,
                          houseId: controller.houseId,
                          listId: meta ? null : list.id,
                          recurrenceEnabled: list.kind.hasRecurrence,
                          stockKind:
                              !list.kind.isChecklist &&
                                  ServerFeature.inventoryStock
                              ? list.kind
                              : null,
                          expiryLeadDays: controller.expiryLeadDaysFor(
                            (meta ? body.composeTargetListId : null) ?? list.id,
                          ),
                          recurrenceDefault: meta
                              ? ListRecurrenceDefault.neutral
                              : list.recurrenceDefault,
                          onRecurrenceUsed: meta
                              ? null
                              : ({
                                  required kind,
                                  rrule,
                                  required repeatFromCompletion,
                                }) => controller.setListRecurrenceDefault(
                                  kind: kind,
                                  rrule: rrule,
                                  repeatFromCompletion: repeatFromCompletion,
                                ),
                          // In All-lists mode the picked target's defaults
                          // apply, so the item starts the way that list's own
                          // composer would start it.
                          itemDefaults:
                              (meta
                                      ? realLists!
                                            .where(
                                              (l) =>
                                                  l.id ==
                                                  body.composeTargetListId,
                                            )
                                            .firstOrNull
                                      : list)
                                  ?.activeItemDefaults,
                          onItemDefaultsUsed: controller.updateItemDefaults,
                          onEditItemDefaults: (listId) {
                            final target = controller.lists
                                .where((l) => l.id == listId)
                                .firstOrNull;
                            if (target == null) return;
                            body.composeKey.currentState?.dismissKeepingDraft();
                            showItemDefaults(context, controller, target);
                          },
                          categories: controller.categoriesForList(
                            meta ? body.composeTargetListId : list.id,
                          ),
                          stores: ServerFeature.stores
                              ? controller.sortedStores
                              : const [],
                          labels: ServerFeature.labels
                              ? controller.labelsForList(
                                  meta ? body.composeTargetListId : list.id,
                                )
                              : const [],
                          customFieldDefs: controller.customFieldDefs,
                          priceEnabled: ServerFeature.itemPrice,
                          perStorePriceEnabled: ServerFeature.itemPricePerStore,
                          lastCurrency: controller.lastCurrency,
                          initiallyFocused: false,
                          targetLists: realLists,
                          selectedTargetListId: meta
                              ? body.composeTargetListId
                              : null,
                          onTargetListChanged: body.setComposeTargetListId,
                          reuseCandidates: reuseCandidates,
                          buildReuseSuggestion: (item, onTap, fromTemplates) =>
                              ChecklistItemTile.suggestion(
                                item: item,
                                category: item.categoryId != null
                                    ? controller.categories[item.categoryId]
                                    : null,
                                stores: controller.storesFor(item),
                                labels: controller.labelsFor(item),
                                pendingImage: controller.pendingItemImage(
                                  item.id,
                                ),
                                houseId: controller.houseId,
                                onTap: onTap,
                                archived:
                                    fromTemplates == null &&
                                    item.archivedAt != null,
                                fromTemplates: fromTemplates,
                              ),
                          onReuseExisting: (item) =>
                              body.reuseFromSuggestion(context, item),
                          archivedReuseCandidates: archivedReuseCandidates,
                          onArchivedSearchStarted: suggestArchived
                              ? controller.ensureArchivedReuseLoaded
                              : null,
                          templateSuggestions: drawFromTemplates
                              ? controller.templateSuggestions(reuseTargetId)
                              : const [],
                          onTemplateSearchStarted: drawFromTemplates
                              ? controller.ensureTemplateSuggestionsLoaded
                              : null,
                          onPickTemplateItem: drawFromTemplates
                              ? (item, targetListId) => body.drawFromTemplate(
                                  item,
                                  targetListId: targetListId,
                                )
                              : null,
                          onTop: composeOnTop,
                          onActiveChanged: body.setComposeActive,
                          onRequestCreateCategory:
                              controller.permissions.canEditLists
                              ? () => body.createCategory(
                                  context,
                                  defaultListId: meta
                                      ? body.composeTargetListId
                                      : list.id,
                                )
                              : null,
                          onRequestCreateStore:
                              ServerFeature.stores &&
                                  controller.permissions.canEditLists
                              ? () => body.createStore(context)
                              : null,
                          onRequestCreateLabel:
                              ServerFeature.labels &&
                                  controller.permissions.canEditLists
                              ? () => body.createLabel(
                                  context,
                                  defaultListId: meta
                                      ? body.composeTargetListId
                                      : list.id,
                                )
                              : null,
                          onExpand: (draft) async =>
                              await Navigator.of(context).push<bool>(
                                itemModalRoute(
                                  context,
                                  ItemFormView(
                                    controller: controller,
                                    expanded: draft,
                                  ),
                                ),
                              ) ==
                              true,
                          onSubmit: (s) async {
                            final targetListId = meta
                                ? body.composeTargetListId
                                : list.id;
                            if (targetListId == null) return false;
                            final added = await body.addItemHonoringReuse(
                              context,
                              targetListId: targetListId,
                              meta: meta,
                              s: s,
                            );
                            // The bar stays open for the next item, and its
                            // scrim would cover the rows the tour shows next.
                            if (added &&
                                AppTour.instance.reached(TourStep.compose)) {
                              WidgetsBinding.instance.addPostFrameCallback(
                                (_) => body.composeKey.currentState
                                    ?.dismissKeepingDraft(),
                              );
                            }
                            return added;
                          },
                        ),
                      );
                    },
                  ),
                );
                // Scrim — fades in/out with compose-active state, always present
                // so AnimatedOpacity has something to interpolate. IgnorePointer
                // prevents the invisible scrim from eating taps when inactive.
                // Operators name what the filter menus offer, so a typed
                // filter and a picked one always agree.
                body.operatorCatalog = SearchCatalog(
                  categories: [
                    for (final c in filterCategories) NamedEntry(c.id, c.name),
                  ],
                  labels: [
                    for (final l in filterLabels) NamedEntry(l.id, l.name),
                  ],
                  stores: [
                    for (final s in filterStores) NamedEntry(s.id, s.name),
                  ],
                  lists: [
                    for (final l in controller.sortedListsOfKind(
                      controller.kind,
                    ))
                      NamedEntry(l.id, l.name),
                  ],
                  fields: controller.customFieldDefs,
                );
                final searchField = TourTarget(
                  step: TourStep.searchField,
                  child: ChecklistsSearchField(
                    controller: body.searchCtrl,
                    focusNode: body.searchFocus,
                    onChanged: body.handleSearchChanged,
                    onClear: body.clearSearch,
                    includeArchived: body.searchIncludesArchived,
                    onIncludeArchivedChanged: controller.isSoftView
                        ? null
                        : body.setSearchIncludesArchived,
                    suggestionsFor: body.operatorSuggestions,
                    textAfterPicking: body.textAfterPicking,
                    onPickSuggestion: body.pickOperatorSuggestion,
                  ),
                );
                final filtersSection = ChecklistsFiltersSection(
                  categories: filterCategories,
                  selectedCategoryIds: body.selectedCategoryIds,
                  onToggleCategory: body.toggleCategory,
                  onClearCategories: body.clearCategories,
                  showNoCategory: hasUncategorized,
                  noCategorySelected: body.noCategorySelected,
                  onToggleNoCategory: body.toggleNoCategory,
                  showListFilter: isMeta,
                  lists: filterLists,
                  selectedListIds: selectedListIds,
                  onToggleList: (id) {
                    final next = {...prefs.checklistListFilter};
                    if (!next.remove(id)) next.add(id);
                    prefs.setChecklistListFilter(next);
                  },
                  onClearLists: () => prefs.setChecklistListFilter(
                    prefs.checklistListFilter.difference(kindListIds),
                  ),
                  showStoreFilter: showStoreFilter,
                  stores: filterStores,
                  selectedStoreIds: body.selectedStoreIds,
                  onToggleStore: body.toggleStore,
                  onClearStores: body.clearStores,
                  showNoStore: hasNoStoreItems,
                  noStoreSelected: body.noStoreSelected,
                  onToggleNoStore: body.toggleNoStore,
                  showLabelFilter: showLabelFilter,
                  labels: filterLabels,
                  selectedLabelIds: body.selectedLabelIds,
                  onToggleLabel: body.toggleLabel,
                  onClearLabels: body.clearLabels,
                  showNoLabel: hasNoLabelItems,
                  noLabelSelected: body.noLabelSelected,
                  onToggleNoLabel: body.toggleNoLabel,
                  showPriceFilter: showPriceFilter,
                  priceFilter: body.priceFilter,
                  onPriceFilterChanged: body.setPriceFilter,
                  showStockFilter: showStockFilter,
                  stockNeedsRestockSelected: body.stockNeedsRestockSelected,
                  stockInStockSelected: body.stockInStockSelected,
                  stockNeedsRestockCount: stockNeedsRestockCount,
                  stockInStockCount: stockInStockCount,
                  onToggleStockNeedsRestock: body.toggleStockNeedsRestock,
                  onToggleStockInStock: body.toggleStockInStock,
                  onClearStock: body.clearStockFilter,
                  search: slots.searchAtBottom ? null : searchField,
                  fieldFilters: body.fieldFilters,
                  onRemoveFieldFilter: body.removeFieldFilter,
                  onClearFilters: body.filtersActive(selectedListIds)
                      ? () => body.clearFilters(kindListIds)
                      : null,
                );
                final composeScrim = Positioned.fill(
                  child: IgnorePointer(
                    ignoring: !body.composeActive,
                    child: AnimatedOpacity(
                      duration: const Duration(milliseconds: 180),
                      curve: Curves.easeOut,
                      opacity: body.composeActive ? 1.0 : 0.0,
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () =>
                            body.composeKey.currentState?.dismissKeepingDraft(),
                        child: const ColoredBox(color: Colors.black54),
                      ),
                    ),
                  ),
                );
                // A top-anchored bar overlays the list area alone, so the search
                // row, progress hero and filters above it stay reachable — and
                // the scrim comes along, since it has to stay under the bar.
                Widget wrapListArea(Widget child) => showCompose && composeOnTop
                    ? LayoutBuilder(
                        builder: (context, listConstraints) => Stack(
                          fit: StackFit.expand,
                          children: [
                            child,
                            composeScrim,
                            Positioned(
                              left: 0,
                              right: 0,
                              top: 0,
                              child: composeBar(
                                list,
                                listConstraints.maxHeight,
                              ),
                            ),
                          ],
                        ),
                      )
                    : child;
                return Stack(
                  children: [
                    Column(
                      children: [
                        // Live shopping trip in progress — offer a one-tap resume.
                        if (body.shoppingSession != null &&
                            ServerFeature.shopping)
                          body.buildResumeBanner(context),
                        // A housemate is out shopping — offer to shop their trip
                        // rather than start a parallel one. Shown alongside the
                        // resume banner: having a trip of your own is a reason to
                        // confirm the swap, not to hide the offer.
                        if (body.joinableTrip != null &&
                            ServerFeature.shoppingJoinSession)
                          body.buildJoinBanner(context),
                        if (!isEmptyList &&
                            !controller.isSoftView &&
                            controller.isChecklistKind &&
                            !(list?.hideProgressHero ?? false))
                          _progressHeroSwipe(
                            context,
                            controller,
                            ProgressHero(
                              total: total,
                              done: done,
                              lastCompletedAt:
                                  ServerFeature.checklistCompletionTime
                                  ? list?.lastCompletedAt
                                  : null,
                              // A mouse can't reliably swipe. Surface a tap
                              // affordance there; the swipe still works for
                              // anyone who can.
                              onDismiss: usesPointer(context)
                                  ? () =>
                                        controller.setListHideProgressHero(true)
                                  : null,
                            ),
                          ),
                        if (!isEmptyList)
                          ClipRect(
                            child: AnimatedAlign(
                              duration: const Duration(milliseconds: 200),
                              curve: Curves.easeOutCubic,
                              alignment: Alignment.bottomCenter,
                              heightFactor:
                                  body.filterBarShown || body.filterBarPinned
                                  ? 1
                                  : 0,
                              child:
                                  controller.isSoftView && slots.searchAtBottom
                                  ? const SizedBox(width: double.infinity)
                                  : controller.isSoftView
                                  ? Padding(
                                      padding:
                                          const EdgeInsetsDirectional.fromSTEB(
                                            20,
                                            12,
                                            20,
                                            4,
                                          ),
                                      child: Align(
                                        alignment:
                                            AlignmentDirectional.centerStart,
                                        child: ConstrainedBox(
                                          constraints: const BoxConstraints(
                                            maxWidth: 480,
                                          ),
                                          child: searchField,
                                        ),
                                      ),
                                    )
                                  : filtersSection,
                            ),
                          ),
                        if (controller.isTrashMode)
                          ChecklistsTrashBanner(
                            onExit: () => controller.setTrashMode(false),
                          ),
                        if (controller.isArchiveMode)
                          ChecklistsArchiveBanner(
                            onExit: () => controller.setArchiveMode(false),
                          ),
                        // Only items nothing will put on a shopping list: a
                        // linked one already goes back on its list, as does one
                        // in an inventory with a restock checklist.
                        if (list != null &&
                            showStockFilter &&
                            !controller.isSoftView &&
                            controller.onlyFlaggedCount > 0 &&
                            !controller.isRestockNoticeHidden(list.id))
                          NoRestockChecklistNotice(
                            onClose: () =>
                                controller.hideRestockNotice(list.id),
                          ),
                        Expanded(
                          // While a fresh list (no cached items yet) is loading,
                          // show a spinner rather than the empty state — the list
                          // isn't empty, it just hasn't arrived. Once items are on
                          // screen, in-place reloads (e.g. a sort change) keep
                          // them visible and overlay a thin refresh bar instead of
                          // flashing empty.
                          child: NotificationListener<ScrollUpdateNotification>(
                            onNotification: body.onListScroll,
                            child: SearchHighlightScope(
                              query: body.search,
                              child: wrapListArea(
                                controller.isLoading
                                    ? const Center(
                                        child: CircularProgressIndicator(),
                                      )
                                    : controller.itemsUnavailable
                                    // Fetch failed with nothing cached (typically
                                    // offline) — show a retry affordance rather than the
                                    // empty state, which otherwise reads as "my data is
                                    // gone".
                                    ? ChecklistsErrorView(
                                        message: m.checklists.failedToLoadItems,
                                        onRetry: () {
                                          final cur = controller.currentList;
                                          if (cur != null) {
                                            controller.selectList(cur);
                                          }
                                        },
                                      )
                                    : isEmptyList
                                    ? ChecklistsNoItemsEmptyState()
                                    : (filteredItems.isEmpty &&
                                              archivedMatches.isEmpty
                                          ? ChecklistsNoMatchesEmptyState(
                                              message:
                                                  body
                                                      .unresolvedOperators
                                                      .isEmpty
                                                  ? null
                                                  : m.checklists.search.noMatch(
                                                      body.unresolvedOperators
                                                          .join(', '),
                                                    ),
                                              action: searchAllLists == null
                                                  ? null
                                                  : SearchAllListsButton(
                                                      kind: controller.kind,
                                                      onPressed: searchAllLists,
                                                      prominent: true,
                                                    ),
                                            )
                                          : Stack(
                                              children: [
                                                // The room for the resting compose bar
                                                // and the floating shopping FAB is
                                                // reserved as trailing scroll padding
                                                // *inside* the list (not an outer gap),
                                                // so items use the full viewport and are
                                                // never clipped mid-list — the extra
                                                // space only appears once scrolled to
                                                // the bottom.
                                                ChecklistItemList(
                                                  controller: controller,
                                                  activeItems: activeItems,
                                                  doneItems: doneItems,
                                                  estimate: estimate,
                                                  canReorder: canReorder,
                                                  canReorderGroups:
                                                      canReorderGroups,
                                                  isCards: isCards,
                                                  doneCollapsed: doneCollapsed,
                                                  groupByCategory:
                                                      controller.sortBy ==
                                                      'category',
                                                  groupByStore:
                                                      controller.sortBy ==
                                                      'store',
                                                  onToggleDoneCollapsed: () => prefs
                                                      .setChecklistDoneCollapsed(
                                                        !doneCollapsed,
                                                      ),
                                                  scrollController:
                                                      widget.scrollController,
                                                  bottomInset:
                                                      body.listBottomInset(
                                                        list,
                                                      ) +
                                                      MediaQuery.paddingOf(
                                                        context,
                                                      ).bottom,
                                                  topInset: body.listTopInset(
                                                    list,
                                                  ),
                                                  footer: [
                                                    if (archivedMatches
                                                            .isNotEmpty ||
                                                        searchAllLists != null)
                                                      SliverToBoxAdapter(
                                                        child: ChecklistsSearchFooter(
                                                          archived:
                                                              archivedMatches,
                                                          listNameOf: isMeta
                                                              ? (
                                                                  item,
                                                                ) => controller
                                                                    .lists
                                                                    .where(
                                                                      (l) =>
                                                                          l.id ==
                                                                          item.listId,
                                                                    )
                                                                    .firstOrNull
                                                                    ?.name
                                                              : null,
                                                          onOpenArchived: body
                                                              .openArchivedMatch,
                                                          onSearchAllLists:
                                                              searchAllLists,
                                                          kind: controller.kind,
                                                        ),
                                                      ),
                                                  ],
                                                ),
                                                if (controller.isRefreshing)
                                                  PositionedDirectional(
                                                    // Clears a top-anchored compose
                                                    // bar, which would otherwise cover
                                                    // it.
                                                    top: body.listTopInset(
                                                      list,
                                                    ),
                                                    start: 0,
                                                    end: 0,
                                                    child:
                                                        const LinearProgressIndicator(
                                                          minHeight: 2,
                                                        ),
                                                  ),
                                              ],
                                            )),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    if (!composeOnTop) composeScrim,
                    if (showCompose && !composeOnTop)
                      AnimatedPositionedDirectional(
                        // Moves with the nav: up above it while the nav rests,
                        // down to the edge as it slides away.
                        duration: bottomEdgeMotion(context),
                        curve: Curves.easeOutCubic,
                        start: 0,
                        // Rests above the floating nav and drops to the edge once
                        // the nav slides away for it — both of which the host
                        // reports as the obscured bottom inset. Beside a rail the
                        // nav is a lone button sitting in the corner of this same
                        // row, and the bar stops short of it instead.
                        end: FloatingNavEdge.endOf(context),
                        bottom: MediaQuery.paddingOf(context).bottom,
                        // Sinks out of sight while search has the edge, but is
                        // kept, so a half-typed item is still there when search
                        // closes.
                        child: IgnorePointer(
                          ignoring: bottomSearch,
                          child: AnimatedSlide(
                            duration: bottomEdgeMotion(context),
                            curve: Curves.easeOutCubic,
                            offset: bottomSearch
                                ? const Offset(0, 1.5)
                                : Offset.zero,
                            child: AnimatedOpacity(
                              duration: bottomEdgeMotion(context),
                              opacity: bottomSearch ? 0 : 1,
                              child: composeBar(list, constraints.maxHeight),
                            ),
                          ),
                        ),
                      ),
                    PositionedDirectional(
                      start: 0,
                      end: 0,
                      bottom: 0,
                      child: BottomEdgeSwitcher(
                        child: selectionBarShown
                            ? SelectionBar(
                                key: const ValueKey('selection'),
                                actions: ChecklistSelection(
                                  controller,
                                ).actions(context),
                              )
                            : bottomSearch
                            ? Padding(
                                key: const ValueKey('search'),
                                padding: EdgeInsets.only(
                                  bottom: MediaQuery.paddingOf(context).bottom,
                                ),
                                child: BottomSearchBar(
                                  onDone: body.closeBottomSearch,
                                  field: TourTarget(
                                    step: TourStep.searchField,
                                    enabledWhen: () => body.searchAtBottom,
                                    child: ChecklistsSearchField(
                                      controller: body.searchCtrl,
                                      focusNode: body.searchFocus,
                                      onChanged: body.handleSearchChanged,
                                      onClear: body.clearSearch,
                                      includeArchived:
                                          body.searchIncludesArchived,
                                      onIncludeArchivedChanged:
                                          controller.isSoftView
                                          ? null
                                          : body.setSearchIncludesArchived,
                                      suggestionsFor: body.operatorSuggestions,
                                      textAfterPicking: body.textAfterPicking,
                                      onPickSuggestion:
                                          body.pickOperatorSuggestion,
                                      suggestionsAbove: true,
                                    ),
                                  ),
                                ),
                              )
                            : null,
                      ),
                    ),
                  ],
                );
              },
            ),
          );
        },
      ),
    );
  }
}

/// Swiping the progress card either way hides it for the current list (the
/// All-lists view keeps this locally under id 0), with Undo. It can also be
/// brought back from the list's overflow menu.
Widget _progressHeroSwipe(
  BuildContext context,
  ChecklistsController controller,
  Widget hero,
) {
  final cs = Theme.of(context).colorScheme;
  void hide() {
    controller.setListHideProgressHero(true);
    showUndoToast(
      message: m.checklists.progressHeroHidden,
      undoLabel: m.checklists.undo,
      onUndo: () async => controller.setListHideProgressHero(false),
    );
  }

  final action = SwipeAction(
    icon: Icons.visibility_off_outlined,
    label: m.common.dismiss,
    tint: cs.onSurfaceVariant,
    background: cs.surfaceContainerHighest,
    onPressed: hide,
    carriesRow: true,
  );
  return SwipeRevealRow(
    key: const ValueKey('progress-hero'),
    hoverWithPointer: false,
    startActions: [action],
    endActions: [action],
    child: hero,
  );
}
