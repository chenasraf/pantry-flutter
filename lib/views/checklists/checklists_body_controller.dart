import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/category.dart' as models;
import 'package:pantry_core/models/store.dart' as models;
import 'package:pantry_core/models/label.dart' as models;
import 'package:pantry_core/models/checklist.dart';
import 'package:pantry_core/models/shopping_presence_entry.dart';
import 'package:pantry_core/models/shopping_session.dart';
import 'package:pantry_core/services/auth_service.dart';
import 'package:pantry_core/services/checklist_service.dart';
import 'package:pantry/services/list_link_service.dart';
import 'package:pantry/services/local_notifications_service.dart';
import 'package:pantry_core/services/prefs_service.dart';
import 'package:pantry_core/services/server_version_service.dart';
import 'package:pantry_core/utils/stock_rules.dart';
import 'package:pantry_core/services/shopping_service.dart';
import 'package:pantry_core/utils/checklist_icons.dart';
import 'package:pantry_core/utils/checklist_sort.dart';
import 'package:pantry_core/utils/color.dart';
import 'package:pantry_core/utils/entity_icons.dart';
import 'package:pantry_core/utils/list_kind_strings.dart';
import 'package:pantry/utils/app_toast.dart';
import 'package:pantry/utils/item_modal_route.dart';
import 'package:pantry_core/utils/price.dart';
import 'package:pantry_core/utils/search_match.dart';
import 'package:pantry_core/utils/search_operators.dart';
import 'package:pantry_core/utils/platform_info.dart';
import 'package:pantry/utils/form_factor.dart';
import 'package:pantry_core/utils/text_direction.dart';
import 'package:pantry/theme/app_theme.dart';
import 'package:pantry/views/categories/categories_view.dart';
import 'package:pantry/views/categories/category_form_view.dart';
import 'package:pantry/views/custom_fields/custom_fields_view.dart';
import 'package:pantry/views/labels/labels_view.dart';
import 'package:pantry/views/shopping/shopping_history_view.dart';
import 'package:pantry/views/shopping/shopping_session_view.dart';
import 'package:pantry/views/shopping/shopping_start_view.dart';
import 'package:pantry/views/stores/stores_view.dart';
import 'package:pantry/widgets/auto_refresh.dart';
import 'package:pantry/views/labels/label_form_view.dart';
import 'package:pantry/widgets/catalog_form.dart';
import 'package:pantry/widgets/private_list_lock.dart';
import 'package:pantry/views/stores/store_form_view.dart';
import 'package:pantry/main.dart' show appVersion;
import 'package:pantry/views/onboarding/onboarding_pages.dart';
import 'package:pantry/views/onboarding/app_tour.dart';
import 'package:pantry/views/onboarding/onboarding_view.dart';
import 'apply_template_view.dart';
import 'checklists_dev_dialogs.dart';
import 'checklist_switcher_sheet.dart';
import 'checklists_controller.dart';
import 'list_filter_store.dart';
import 'checklists_selection_bar.dart';
import 'list_settings_view.dart';
import 'package:pantry/widgets/overflow_grid.dart';
import 'package:pantry/widgets/overflow_menu.dart';
import 'package:pantry/widgets/sort_picker.dart';
import 'package:pantry/widgets/selection_bar.dart';
import 'package:pantry/views/home/home_app_bar_spec.dart';
import 'package:pantry/views/home/nav_slots.dart';
import 'package:pantry/views/settings/interface_settings_view.dart';
import 'item_compose_bar.dart';
import 'markdown_export_dialog.dart';
import 'markdown_import_dialog.dart';
import 'tasks_sync_view.dart';

part 'checklists_body_controller.menus.dart';
part 'checklists_body_controller.dialogs.dart';
part 'checklists_body_controller.navigation.dart';

/// User's choice from the "item already exists" prompt shown when adding an
/// item whose name collides with one already on the target list.
enum _ReuseChoice { reuse, addAnyway, cancel }

/// Presentation controller for the checklists body: owns the view state
/// (search, filters, compose target, live shopping session) and drives all of
/// the screen's dialogs and navigation. Unlike [ChecklistsController] (the
/// domain controller), this one deliberately takes a [BuildContext] so the
/// widget stays a thin build method.
class ChecklistsBodyController extends ChangeNotifier
    with WidgetsBindingObserver {
  ChecklistsBodyController({
    required this.domain,
    required this.scrollController,
    required this.appBarSpecHolder,
  }) {
    ListFilterStore.instance
      ..useHouse(domain.houseId)
      ..watch(this, () {
        if (!_disposed) notifyListeners();
      });
  }

  final ChecklistsController domain;
  final ScrollController? scrollController;
  final ValueNotifier<HomeAppBarSpec?>? appBarSpecHolder;

  bool composeActive = false;

  /// Ids of the items on screen after search and filters, which Select all
  /// selects. Set by the view as it builds.
  List<int> visibleItemIds = const [];
  final searchCtrl = TextEditingController();
  final searchFocus = FocusNode();

  /// The search as typed, parsed once per change rather than once per item.
  SearchQuery search = SearchQuery('');

  /// Whether a search also looks through the archive. Only meaningful while
  /// there is a query, and turned off again when the search is cleared.
  bool searchIncludesArchived = false;

  /// Archived items of the lists in view, fetched while
  /// [searchIncludesArchived] is on. Null until they arrive.
  List<ListItem>? archivedForSearch;

  /// Whether search sits in a bottom button rather than the top bar. Set by
  /// the view as it builds, from the settings and the input type.
  bool searchAtBottom = false;

  /// Whether the bottom search bar is open, in place of the add-item bar.
  bool bottomSearchOpen = false;

  void openBottomSearch() {
    bottomSearchOpen = true;
    _safeNotify();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_disposed) searchFocus.requestFocus();
    });
  }

  /// Closes the bottom search bar. What was typed and the chips stay applied,
  /// and the button that opened it shows a dot while they do.
  void closeBottomSearch() {
    searchFocus.unfocus();
    bottomSearchOpen = false;
    _safeNotify();
  }

  /// False while the search and filter bar is scrolled out of view. It comes
  /// back on any upward scroll, and stays put while a search is in progress.
  bool filterBarShown = true;

  /// How much further than the screen a list has to scroll before scrolling
  /// it down hides the bar: more than the bar's own height, with room to spare.
  static const _filterBarHideRoom = 160.0;

  /// Kept on screen while a search is in progress, and always with a pointer:
  /// there it is the only place search lives, and a wheel or trackpad has no
  /// thumb's reach to make room for.
  bool get filterBarPinned =>
      InputKindService.instance.isPointer ||
      searchFocus.hasFocus ||
      searchCtrl.text.trim().isNotEmpty;
  final composeKey = GlobalKey<ItemComposeBarState>();
  // Anchors the desktop switcher popup under the AppBar title row so it
  // reads as a dropdown rather than a centered modal.
  final switcherAnchorKey = GlobalKey();

  /// The item filters for the kind of list on screen, kept in
  /// [ListFilterStore] so they follow the list-filters setting across tabs.
  ListFilters get _filters => ListFilterStore.instance.filtersFor(domain.kind);

  Set<int> get selectedCategoryIds => _filters.categoryIds;
  bool get noCategorySelected => _filters.noCategory;
  set noCategorySelected(bool value) => _filters.noCategory = value;
  Set<int> get selectedStoreIds => _filters.storeIds;
  bool get noStoreSelected => _filters.noStore;
  set noStoreSelected(bool value) => _filters.noStore = value;
  Set<int> get selectedLabelIds => _filters.labelIds;
  bool get noLabelSelected => _filters.noLabel;
  set noLabelSelected(bool value) => _filters.noLabel = value;
  PriceFilter get priceFilter => _filters.price;
  set priceFilter(PriceFilter value) => _filters.price = value;

  /// The inventory Stock facet. Neither or both selected shows every item.
  bool get stockNeedsRestockSelected => _filters.stockNeedsRestock;
  set stockNeedsRestockSelected(bool value) =>
      _filters.stockNeedsRestock = value;
  bool get stockInStockSelected => _filters.stockInStock;
  set stockInStockSelected(bool value) => _filters.stockInStock = value;

  bool get stockFilterActive =>
      stockNeedsRestockSelected != stockInStockSelected;

  /// In All-lists mode, the most recently chosen target list. Pre-selected on
  /// the next add so the user can rapidly file several items into the same
  /// list. Kept on the body controller (not the domain controller) so it
  /// survives re-renders without leaking into other per-list views.
  int? composeTargetListId;

  /// The caller's live shopping session (any house), polled to drive the
  /// resume banner and the Start/Resume FAB. Null when there's no live trip or
  /// the server lacks the `shopping` capability.
  ///
  /// Not necessarily started by the caller — a trip they joined resolves here
  /// too, so check [ShoppingSession.isStartedBy] before offering anything only
  /// its starter may do.
  ShoppingSession? shoppingSession;

  /// A housemate's live trip the caller could join, read from house presence.
  /// Null when nobody else is out, when the caller is already on every live
  /// trip, or when the server lacks `shopping-join-session`.
  ShoppingPresenceEntry? joinableTrip;

  /// Guards the join action: it may close the caller's own trip first, which a
  /// second tap must not repeat.
  bool joiningTrip = false;

  final String? currentUserId = AuthService.instance.credentials?.loginName;

  /// Scroll offset captured the moment a text search begins. Filtering shrinks
  /// the list (and thus `maxScrollExtent`), which clamps the offset near the
  /// top; restoring this on clear/close returns the user to where they were
  /// instead of stranding them at the top.
  double? preSearchOffset;

  bool _disposed = false;

  void attach() {
    searchFocus.addListener(_safeNotify);
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => refreshShoppingSession(),
    );
    _startShoppingPoll();
  }

  @override
  void dispose() {
    _disposed = true;
    ListFilterStore.instance.unwatch(this);
    _stopShoppingPoll();
    WidgetsBinding.instance.removeObserver(this);
    searchCtrl.dispose();
    searchFocus.dispose();
    super.dispose();
  }

  void _safeNotify() {
    if (_disposed) return;
    notifyListeners();
    // A filter picked here may be one another tab shares.
    ListFilterStore.instance.changed(this);
  }

  /// A housemate's trip only ever surfaces through a presence read, so the
  /// join banner needs a cadence of its own — unlike the resume banner, which
  /// reflects the caller's own state and can ride navigation alone. Follows the
  /// shopping refresh interval, and "off" means no automatic calls at all.
  Timer? _shoppingPollTimer;

  void _startShoppingPoll() {
    _stopShoppingPoll();
    final interval = AutoRefresh.durationFromSeconds(
      PrefsService.instance.shoppingRefreshSecondsResolved,
    );
    if (interval == null) return;
    _shoppingPollTimer = Timer.periodic(
      interval,
      (_) => refreshShoppingSession(),
    );
  }

  void _stopShoppingPoll() {
    _shoppingPollTimer?.cancel();
    _shoppingPollTimer = null;
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        refreshShoppingSession();
        _startShoppingPoll();
      case AppLifecycleState.paused:
      case AppLifecycleState.hidden:
      case AppLifecycleState.detached:
        _stopShoppingPoll();
      case AppLifecycleState.inactive:
        break;
    }
  }

  // --- Filter / search / compose mutators -----------------------------------

  /// Empties the search text. The filter chips stay as they are: they are
  /// cleared from their own menus.
  void clearSearch() {
    searchCtrl.clear();
    search = SearchQuery('');
    unresolvedOperators = const [];
    searchIncludesArchived = false;
    archivedForSearch = null;
    // Clearing the controller doesn't fire onChanged, so return the list to
    // its pre-search position here.
    restorePreSearchOffset();
    _safeNotify();
  }

  void setSearchIncludesArchived(bool include) {
    searchIncludesArchived = include;
    archivedForSearch = null;
    _safeNotify();
    if (include) unawaited(_loadArchivedForSearch());
  }

  Future<void> _loadArchivedForSearch() async {
    final list = domain.currentList;
    if (list == null) return;
    final listIds = isAllListsId(list.id)
        ? [for (final l in domain.listsOfKind(list.kind)) l.id]
        : [list.id];
    final fetched = <ListItem>[];
    for (final id in listIds) {
      try {
        fetched.addAll(
          await ChecklistService.instance.getArchivedItems(domain.houseId, id),
        );
      } catch (e) {
        debugPrint('[ChecklistsBody] Archive search skipped list $id: $e');
      }
    }
    // The search may have moved on while the archive loaded.
    if (_disposed || !searchIncludesArchived || domain.currentList != list) {
      return;
    }
    archivedForSearch = fetched;
    _safeNotify();
  }

  /// The search's archived matches, under the same filters as the live items.
  List<ListItem> archivedMatches(Set<int> selectedListIds) {
    final archived = archivedForSearch;
    if (!searchIncludesArchived || search.isEmpty || archived == null) {
      return const [];
    }
    return applyFilters(archived, selectedListIds);
  }

  /// Opens the section's All view with the same search and filters, for a
  /// search that came up short in one list.
  void searchAllLists() {
    final list = domain.currentList;
    if (list == null || !domain.hasAllView(list.kind)) return;
    domain.selectList(allListsSentinel(domain.houseId, kind: list.kind));
    if (searchIncludesArchived) {
      archivedForSearch = null;
      unawaited(_loadArchivedForSearch());
    }
  }

  /// Opens the archive of the list [item] was archived from, where it can be
  /// unarchived or deleted. The search carries over and finds it there.
  Future<void> openArchivedMatch(ListItem item) async {
    final list = domain.lists.where((l) => l.id == item.listId).firstOrNull;
    if (list == null) return;
    searchIncludesArchived = false;
    archivedForSearch = null;
    if (domain.currentList?.id != list.id) await domain.selectList(list);
    await domain.setArchiveMode(true);
  }

  bool get canSearchAllLists {
    final list = domain.currentList;
    return list != null &&
        !isAllListsId(list.id) &&
        !domain.isSoftView &&
        domain.hasAllView(list.kind);
  }

  /// Hides the filter bar as the list scrolls down and brings it back as soon
  /// as it scrolls up, so browsing gets the whole screen without search ever
  /// being more than a flick away.
  bool onListScroll(ScrollUpdateNotification n) {
    if (n.depth != 0 || n.metrics.axis != Axis.vertical) return false;
    // Dragging the results puts the keyboard away; the bar stays open.
    if (bottomSearchOpen && n.dragDetails != null) searchFocus.unfocus();
    final delta = n.scrollDelta ?? 0;
    final bool shown;
    if (n.metrics.pixels <= n.metrics.minScrollExtent) {
      shown = true;
    } else if (n.metrics.pixels >= n.metrics.maxScrollExtent) {
      // At the end, an overscroll bouncing back, or the list settling after
      // the bar's own height came or went, moves upward without the user
      // asking for the bar; acting on it would show and hide it in a loop.
      return false;
    } else if (delta > 2) {
      // A list only a little longer than the screen would fit once the bar
      // went, snap back to the top and bring it back, over and over.
      if (n.metrics.maxScrollExtent - n.metrics.minScrollExtent <
          _filterBarHideRoom) {
        return false;
      }
      shown = filterBarPinned;
    } else if (delta < -2) {
      shown = true;
    } else {
      return false;
    }
    if (shown != filterBarShown) {
      filterBarShown = shown;
      _safeNotify();
    }
    return false;
  }

  /// Whether any filter narrows the list, with [selectedListIds] the All lists
  /// view's list filter. The search text isn't a filter: it has its own ✕.
  bool filtersActive(Set<int> selectedListIds) =>
      selectedCategoryIds.isNotEmpty ||
      noCategorySelected ||
      selectedStoreIds.isNotEmpty ||
      noStoreSelected ||
      selectedLabelIds.isNotEmpty ||
      noLabelSelected ||
      priceFilter.isActive ||
      (domain.isInventoryKind && stockFilterActive) ||
      selectedListIds.isNotEmpty ||
      fieldFilters.isNotEmpty;

  /// Turns every filter off at once, leaving the search text. [listIdsInView]
  /// scopes the list filter, which is saved per section, to this one.
  void clearFilters(Set<int> listIdsInView) {
    selectedCategoryIds.clear();
    noCategorySelected = false;
    selectedStoreIds.clear();
    noStoreSelected = false;
    selectedLabelIds.clear();
    noLabelSelected = false;
    priceFilter = PriceFilter.empty;
    stockNeedsRestockSelected = false;
    stockInStockSelected = false;
    fieldFilters.clear();
    final prefs = PrefsService.instance;
    prefs.setChecklistListFilter(
      prefs.checklistListFilter.difference(listIdsInView),
    );
    _safeNotify();
  }

  void toggleCategory(int id) {
    if (selectedCategoryIds.contains(id)) {
      selectedCategoryIds.remove(id);
    } else {
      selectedCategoryIds.add(id);
    }
    _safeNotify();
  }

  void clearCategories() {
    selectedCategoryIds.clear();
    noCategorySelected = false;
    _safeNotify();
  }

  void toggleNoCategory() {
    noCategorySelected = !noCategorySelected;
    _safeNotify();
  }

  void toggleStore(int id) {
    if (!selectedStoreIds.remove(id)) selectedStoreIds.add(id);
    _safeNotify();
  }

  void clearStores() {
    selectedStoreIds.clear();
    noStoreSelected = false;
    _safeNotify();
  }

  void toggleNoStore() {
    noStoreSelected = !noStoreSelected;
    _safeNotify();
  }

  void toggleLabel(int id) {
    if (!selectedLabelIds.remove(id)) selectedLabelIds.add(id);
    _safeNotify();
  }

  void clearLabels() {
    selectedLabelIds.clear();
    noLabelSelected = false;
    _safeNotify();
  }

  void toggleNoLabel() {
    noLabelSelected = !noLabelSelected;
    _safeNotify();
  }

  void toggleStockNeedsRestock() {
    stockNeedsRestockSelected = !stockNeedsRestockSelected;
    _safeNotify();
  }

  void toggleStockInStock() {
    stockInStockSelected = !stockInStockSelected;
    _safeNotify();
  }

  void showNeedsRestock() {
    stockNeedsRestockSelected = true;
    stockInStockSelected = false;
    _safeNotify();
  }

  void clearStockFilter() {
    stockNeedsRestockSelected = false;
    stockInStockSelected = false;
    _safeNotify();
  }

  void setPriceFilter(PriceFilter f) {
    priceFilter = f;
    _safeNotify();
  }

  void setComposeActive(bool v) {
    if (v == composeActive) return;
    composeActive = v;
    _safeNotify();
  }

  void setComposeTargetListId(int? id) {
    composeTargetListId = id;
    _safeNotify();
  }

  /// React to search text changes: capture the pre-filter scroll anchor on the
  /// first keystroke, or restore it once the query is cleared back to empty.
  void handleSearchChanged() {
    final ops = operators;
    // Last to first, so taking one out leaves the others' offsets intact.
    for (final token in ops.settled(searchCtrl.text).reversed) {
      final resolved = ops.resolve(token);
      if (resolved == null) continue;
      _removeToken(token, trailingSpace: true);
      applyOperatorFilter(resolved);
    }
    _parseSearch();
    if (search.isEmpty) {
      restorePreSearchOffset();
    } else if (preSearchOffset == null) {
      // First keystroke — the list hasn't rebuilt yet, so the controller still
      // reports the full-list offset. Capture it before it gets clamped.
      final ctrl = scrollController;
      if (ctrl != null && ctrl.hasClients) preSearchOffset = ctrl.offset;
    }
    _safeNotify();
  }

  /// Reads the search text into [search] and [unresolvedOperators]. The
  /// operator still being typed is left out of both, so the list doesn't empty
  /// out under "label:urg" before it has had a chance to resolve.
  void _parseSearch() {
    final text = searchCtrl.text;
    final ops = operators;
    final typing = ops.trailing(text);
    final settled = typing == null ? text : text.substring(0, typing.start);
    search = SearchQuery(settled);
    unresolvedOperators = [
      for (final word in settled.split(' '))
        if (word.contains(':') &&
            ops.isOperator(word.substring(0, word.indexOf(':'))))
          word,
    ];
  }

  /// Takes [token] out of the search text, along with the space that ended
  /// it, leaving the caret where the token was.
  void _removeToken(OperatorToken token, {bool trailingSpace = false}) {
    final text = searchCtrl.text;
    final end = trailingSpace ? token.end + 1 : token.end;
    final next = text.replaceRange(token.start, end.clamp(0, text.length), '');
    searchCtrl.value = TextEditingValue(
      text: next,
      selection: TextSelection.collapsed(offset: token.start),
    );
  }

  /// Names the search operators resolve against: what the filter menus offer
  /// for the items in view, and the section's lists. Set by the view as it
  /// builds, since that is where the filter menus' contents are worked out.
  SearchCatalog operatorCatalog = const SearchCatalog();

  SearchOperators get operators => SearchOperators(
    OperatorKeywords(
      kinds: {
        OperatorKind.category: [m.checklists.search.operators.category, 'cat'],
        OperatorKind.label: [m.checklists.search.operators.label, 'label'],
        OperatorKind.store: [m.checklists.search.operators.store, 'store'],
        OperatorKind.list: [m.checklists.search.operators.list, 'list'],
        OperatorKind.archived: [m.checklists.search.operators.isKeyword, 'is'],
      },
      archived: [m.checklists.search.operators.archived, 'archived'],
      yes: [m.checklists.search.operators.yes, 'yes'],
      no: [m.checklists.search.operators.no, 'no'],
    ),
    operatorCatalog,
  );

  /// Operators typed in full that matched nothing, as typed, for the empty
  /// state to name.
  List<String> unresolvedOperators = const [];

  /// Custom-field filters, which only search creates: the fields have no
  /// filter menu of their own.
  List<FieldFilter> get fieldFilters => _filters.fields;

  void removeFieldFilter(FieldFilter filter) {
    fieldFilters.remove(filter);
    _safeNotify();
  }

  /// Ways to complete the operator at the end of [text].
  List<OperatorSuggestion> operatorSuggestions(String text) {
    final ops = operators;
    final token = ops.trailing(text);
    return token == null ? const [] : ops.suggest(token).take(8).toList();
  }

  /// The search text once [suggestion] has replaced the operator it completes.
  String textAfterPicking(OperatorSuggestion suggestion) {
    final text = searchCtrl.text;
    final token = operators.trailing(text);
    return token == null ? text : text.replaceRange(token.start, token.end, '');
  }

  void pickOperatorSuggestion(OperatorSuggestion suggestion) {
    applyOperatorFilter(suggestion.filter);
    _parseSearch();
    _safeNotify();
  }

  /// Turns an operator into the filter state it names, the same state as
  /// picking that entry from its menu.
  void applyOperatorFilter(OperatorFilter filter) {
    switch (filter) {
      case EntryFilter(kind: OperatorKind.category, :final id):
        selectedCategoryIds.add(id);
      case EntryFilter(kind: OperatorKind.label, :final id):
        selectedLabelIds.add(id);
      case EntryFilter(kind: OperatorKind.store, :final id):
        selectedStoreIds.add(id);
      case EntryFilter(kind: OperatorKind.list, :final id):
        final prefs = PrefsService.instance;
        prefs.setChecklistListFilter({...prefs.checklistListFilter, id});
        // A list filter only exists in the All view, so asking for one widens
        // the search to it.
        if (canSearchAllLists) searchAllLists();
      case EntryFilter():
        break;
      case ArchivedFilter():
        if (!searchIncludesArchived) setSearchIncludesArchived(true);
      case FieldFilter():
        if (!fieldFilters.contains(filter)) fieldFilters.add(filter);
    }
  }

  /// Jump back to the captured pre-search offset once the full list has been
  /// restored. Deferred to a post-frame callback so `maxScrollExtent` reflects
  /// the unfiltered list; clamped in case items were removed while filtered.
  void restorePreSearchOffset() {
    final target = preSearchOffset;
    preSearchOffset = null;
    final ctrl = scrollController;
    if (target == null || ctrl == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_disposed || !ctrl.hasClients) return;
      final max = ctrl.position.maxScrollExtent;
      ctrl.jumpTo(target > max ? max : target);
    });
  }

  /// Re-fetch the caller's live session so the banner / FAB stay current.
  /// Cheap and side-effect-free (`GET /current`); gated on the capability.
  Future<void> refreshShoppingSession() async {
    if (!ServerFeature.shopping) return;
    try {
      final session = await ShoppingService.instance.getCurrentSession();
      if (_disposed) return;
      shoppingSession = (session?.live ?? false) ? session : null;
      _safeNotify();
    } catch (_) {
      /* keep the last-known state */
    }
    await refreshJoinableTrip();
  }

  /// Look for a housemate's trip worth offering. Presence is house-wide and
  /// covers the caller's own trip too, so the offer is the freshest trip they
  /// are not already on — one at a time, which keeps the action unambiguous.
  ///
  /// Joining implies checking things off, so it asks for `canCheckItems` and
  /// not the `canViewLists` the rest of the screen runs on.
  Future<void> refreshJoinableTrip() async {
    if (!ServerFeature.shoppingJoinSession ||
        !domain.permissions.canCheckItems ||
        currentUserId == null) {
      return;
    }
    try {
      final entries = await ShoppingService.instance.getPresence(
        domain.houseId,
      );
      if (_disposed) return;
      joinableTrip = entries.cast<ShoppingPresenceEntry?>().firstWhere(
        (e) => e!.sessionId != null && !e.includes(currentUserId),
        orElse: () => null,
      );
      _safeNotify();
    } catch (_) {
      /* keep the last-known offer */
    }
  }

  /// Bottom inset reserved under the item list so the resting compose bar
  /// doesn't overlap the last row. The host's own obscured inset — the floating
  /// nav and the system navigation bar — is added to this at the call site.
  double listBottomInset(ChecklistList? list) {
    if (domain.isSoftView) return 36;
    // Clears the resting compose bar plus a little breathing room.
    return PrefsService.instance.composeBarOnTop ? 0.0 : 112.0;
  }

  /// Top inset reserved above the item list for a top-anchored compose bar.
  double listTopInset(ChecklistList? list) {
    if (domain.isSoftView || !PrefsService.instance.composeBarOnTop) return 0;
    if (list == null || !domain.canAddItemsHere) return 0;
    return 80;
  }

  /// The "you're shopping at {store} · [Resume]" banner shown atop the list
  /// while a trip is live. Resolves the active store's name from the
  /// controller's already-loaded store map.
  Widget buildResumeBanner(BuildContext context) {
    final session = shoppingSession!;
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final activeId = session.activeStoreId;
    final store = activeId != null ? domain.stores[activeId] : null;
    final ordered = session.orderedStoreIds;
    final idx = activeId != null ? ordered.indexOf(activeId) : -1;
    final label = store != null
        ? m.shopping.bannerShoppingAt(store.name)
        : m.shopping.bannerShoppingNow;

    return Material(
      color: cs.primaryContainer,
      child: InkWell(
        onTap: () => openShopping(context),
        child: Padding(
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: 16,
            vertical: 10,
          ),
          child: Row(
            children: [
              Icon(Icons.shopping_cart, color: cs.onPrimaryContainer, size: 20),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      textDirection: detectTextDirection(store?.name),
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: cs.onPrimaryContainer,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (idx >= 0 && ordered.length > 1)
                      Text(
                        m.shopping.bannerStoreProgress(idx + 1, ordered.length),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: cs.onPrimaryContainer,
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              FilledButton(
                onPressed: () => openShopping(context),
                child: Text(m.shopping.resume),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// The "{name} is shopping · [Join]" banner offering a housemate's trip.
  /// Joining shops that trip rather than starting a parallel one: same items,
  /// same check log, and whoever ends it ends it for everyone.
  Widget buildJoinBanner(BuildContext context) {
    final entry = joinableTrip!;
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final name = domain.members[entry.userId]?.displayName ?? entry.userId;
    final others = entry.memberIds.length - 1;
    final storeId = entry.activeStoreId;
    final store = storeId != null ? domain.stores[storeId] : null;
    // A trip several housemates already share reads as the group, so the line
    // doesn't imply its starter is out alone; the store is dropped there to
    // keep it short.
    final label = others > 0
        ? m.shopping.bannerHousematesShopping(name, others)
        : store != null
        ? m.shopping.bannerHousemateShoppingAt(name, store.name)
        : m.shopping.bannerHousemateShopping(name);

    return Material(
      color: cs.secondaryContainer,
      child: Padding(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: 16,
          vertical: 10,
        ),
        child: Row(
          children: [
            Icon(Icons.groups, color: cs.onSecondaryContainer, size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                textDirection: detectTextDirection(name),
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: cs.onSecondaryContainer,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(width: 8),
            FilledButton(
              onPressed: joiningTrip ? null : () => joinShopping(context),
              child: Text(m.shopping.join),
            ),
          ],
        ),
      ),
    );
  }

  List<ListItem> applyFilters(List<ListItem> items, Set<int> selectedListIds) {
    final categoryFilterActive =
        selectedCategoryIds.isNotEmpty || noCategorySelected;
    final storeFilterActive = selectedStoreIds.isNotEmpty || noStoreSelected;
    final labelFilterActive = selectedLabelIds.isNotEmpty || noLabelSelected;
    final priceFilterActive = priceFilter.isActive;
    final stockActive = stockFilterActive;
    if (!categoryFilterActive &&
        !stockActive &&
        !storeFilterActive &&
        !labelFilterActive &&
        !priceFilterActive &&
        selectedListIds.isEmpty &&
        fieldFilters.isEmpty &&
        search.isEmpty) {
      return items;
    }
    return items.where((item) {
      if (categoryFilterActive) {
        final matchesId = selectedCategoryIds.contains(item.categoryId);
        final matchesNone = noCategorySelected && item.categoryId == null;
        if (!matchesId && !matchesNone) return false;
      }
      if (storeFilterActive) {
        final matchesId = item.storeIds.any(selectedStoreIds.contains);
        final matchesNone = noStoreSelected && item.storeIds.isEmpty;
        if (!matchesId && !matchesNone) return false;
      }
      if (labelFilterActive) {
        // Match-ANY (OR): an item passes if it carries at least one selected
        // label; "No label" matches items with no labels.
        final matchesId = item.labelIds.any(selectedLabelIds.contains);
        final matchesNone = noLabelSelected && item.labelIds.isEmpty;
        if (!matchesId && !matchesNone) return false;
      }
      if (priceFilterActive && !matchesPriceFilter(item, priceFilter)) {
        return false;
      }
      // Only inventory items carry a stock status; the facet is offered on
      // inventories alone, so a selection left over from one never hides a
      // checklist's items.
      if (stockActive &&
          item.stockStatus != null &&
          item.needsStockRestock != stockNeedsRestockSelected) {
        return false;
      }
      if (selectedListIds.isNotEmpty) {
        if (!selectedListIds.contains(item.listId)) return false;
      }
      if (!fieldFilters.every((f) => f.matches(item))) return false;
      if (!search.matches([item.name, item.description])) return false;
      return true;
    }).toList();
  }

  Future<void> openSwitcher(
    BuildContext context, {
    ChecklistList? duplicating,
  }) async {
    await showChecklistSwitcher(
      context,
      controller: domain,
      anchorContext: switcherAnchorKey.currentContext,
      duplicating: duplicating,
      itemCountForList: (id) async {
        final cached = ChecklistService.instance.getCachedItems(id);
        if (cached != null) {
          return cached.where((i) => i.deletedAt == null && !i.done).length;
        }
        return -1;
      },
    );
  }
}
