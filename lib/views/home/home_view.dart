import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:pantry_core/utils/checklist_icons.dart';
import 'package:pantry_core/utils/color.dart';
import 'package:pantry_core/utils/entity_icons.dart';
import 'package:provider/provider.dart';

import 'package:pantry/main.dart' show appVersion;
import 'package:pantry/views/onboarding/app_tour.dart';
import 'package:pantry/views/onboarding/onboarding_pages.dart'
    show onboardingMarkSeenVersion;
import 'package:pantry/views/onboarding/onboarding_view.dart'
    show showWhatsNewIfPending;

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/checklist.dart';
import 'package:pantry_core/models/house.dart';
import 'package:pantry_core/models/list_kind.dart';
import 'package:pantry_core/services/server_version_service.dart';
import 'package:pantry_core/utils/list_kind_strings.dart';
import 'package:pantry/views/checklists/switcher_widgets.dart'
    show listKindIcon;
import 'package:pantry_core/models/nav_section.dart';
import 'package:pantry_core/services/checklist_service.dart';
import 'package:pantry_core/services/deep_link_service.dart';
import 'package:pantry/services/list_link_service.dart';
import 'package:pantry_core/services/note_service.dart';
import 'package:pantry_core/services/photo_service.dart';
import 'package:pantry_core/services/prefs_service.dart';
import 'package:pantry/services/share_intent_service.dart';
import 'package:pantry/services/unified_push_service.dart';
import 'package:pantry/services/widget_link_service.dart';
import 'package:pantry/utils/form_factor.dart';
import 'package:pantry/utils/item_modal_route.dart';
import 'package:pantry/views/checklists/checklists_view.dart';
import 'package:pantry/views/home/home_app_bar_spec.dart';
import 'package:pantry/widgets/refresh_shortcuts.dart';
import 'package:pantry/views/notes/notes_wall_view.dart';
import 'package:pantry/views/notifications/notifications_controller.dart';
import 'package:pantry/views/notifications/notifications_view.dart';
import 'package:pantry/views/photos/photo_board_view.dart';
import 'package:pantry/views/settings/settings_view.dart';
import 'package:pantry/views/watch/watch_pairing_view.dart';
import 'package:pantry/views/share/share_router_view.dart';
import 'package:pantry/widgets/create_house_dialog.dart';
import 'package:pantry/widgets/no_access_view.dart';
import 'package:pantry/widgets/no_houses_view.dart';
import 'package:pantry/widgets/server_app_missing_view.dart';
import 'package:pantry/widgets/user_menu_button.dart';
import 'home_floating_nav.dart';
import 'home_nav_rail.dart';
import 'home_controller.dart';

class HomeView extends StatefulWidget {
  final VoidCallback onLogout;

  const HomeView({super.key, required this.onLogout});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  late final _controller = HomeController();

  @override
  void initState() {
    super.initState();
    _controller.load();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: _controller,
      child: AppTourScope(
        onEnded: _onTourEnded,
        child: _HomeViewBody(onLogout: widget.onLogout),
      ),
    );
  }

  /// The list tour counts as seen however it ended, so a skip isn't asked
  /// again. A replay leaves an earlier record alone, which may still owe
  /// What's new.
  void _onTourEnded(Tour tour) {
    if (tour != Tour.list) return;
    final prefs = PrefsService.instance;
    if (prefs.lastSeenOnboardingVersion != null) return;
    unawaited(
      prefs.setLastSeenOnboardingVersion(onboardingMarkSeenVersion(appVersion)),
    );
  }
}

class _HomeViewBody extends StatefulWidget {
  final VoidCallback onLogout;

  const _HomeViewBody({required this.onLogout});

  @override
  State<_HomeViewBody> createState() => _HomeViewBodyState();
}

class _HomeViewBodyState extends State<_HomeViewBody>
    with WidgetsBindingObserver {
  int _tabIndex = 0;
  // Order seen at the last pass, so a reorder in settings can remap _tabIndex
  // to follow the active section to its new position instead of snapping.
  late List<NavSection> _lastOrder = _navOrder;
  final _pageController = PageController();
  final _notificationsController = NotificationsController();
  // Per-section refresh holders. Keyed by NavSection so that reordering
  // the bottom bar doesn't rewire which tab pulls which refresher.
  final Map<NavSection, ValueNotifier<Future<void> Function()?>>
  _tabRefreshers = {for (final s in NavSection.values) s: ValueNotifier(null)};
  // Per-section scroll controllers, owned here so iOS status-bar-tap can scroll
  // the active tab to the top regardless of which view is hosting it.
  final Map<NavSection, ScrollController> _tabScrollers = {
    for (final s in NavSection.values) s: ScrollController(),
  };
  // Single shared AppBar; each section writes its leading/title/actions into
  // its own slot so the AppBar stays the same widget instance across tab
  // swipes and only its content swaps.
  final Map<NavSection, ValueNotifier<HomeAppBarSpec?>> _tabAppBarSpecs = {
    for (final s in NavSection.values) s: ValueNotifier(null),
  };
  // What each section offers the floating nav's trailing button, and how much
  // of the bottom edge it has taken for itself (a bar of its own resting there,
  // a focused compose bar, a selection action bar) — which decides whether the
  // nav keeps its strip, shares the row, or gets out of the way.
  final Map<NavSection, ValueNotifier<NavPrimaryAction?>> _tabActions = {
    for (final s in NavSection.values) s: ValueNotifier(null),
  };
  // What each section offers the side button stacked above the trailing one.
  final Map<NavSection, ValueNotifier<NavPrimaryAction?>> _tabSideActions = {
    for (final s in NavSection.values) s: ValueNotifier(null),
  };
  final Map<NavSection, ValueNotifier<NavEdgeClaim>> _tabEdgeClaim = {
    for (final s in NavSection.values) s: ValueNotifier(NavEdgeClaim.none),
  };
  // Width of the nav's trailing button, measured as it is drawn, so a section
  // sharing the bottom row with it knows what to keep clear of.
  final ValueNotifier<double> _navFootprint = ValueNotifier(0);
  // Endpoints of a move that skips over destinations. The page animates
  // through the ones in between, and without knowing where the move started
  // and ends the nav would read their distance to the page and light each one
  // up on the way past.
  final ValueNotifier<({int from, int to})?> _navJump = ValueNotifier(null);

  // Each list tab's lists, which the rail nests under that tab's destination
  // so every list is one click away from any section.
  final Map<NavSection, ValueNotifier<HomeNavListsSpec?>> _navLists = {
    NavSection.checklists: ValueNotifier(null),
    NavSection.inventories: ValueNotifier(null),
  };

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _notificationsController.load();
    PrefsService.instance.addListener(_onPrefsChanged);

    // Consume any deep link or share intent that arrived before we
    // mounted (e.g. from a cold-start notification tap or share sheet).
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _consumePendingDeepLink();
      _consumePendingShare();
      _consumePendingListLink();
      _consumePendingPhotoLink();
      _consumePendingNoteLink();
      _consumePendingWatchSetup();
      WidgetLinkService.instance.checkOnResume();
      if (!mounted) return;
      final lastSeen = PrefsService.instance.lastSeenOnboardingVersion;
      if (lastSeen == null) {
        AppTour.instance.requestAll();
      } else {
        // Queued before What's new records this version as seen, and shown
        // once it closes.
        AppTour.instance.requestUpgradeTours(lastSeen);
        AppTour.instance.holdUntil(
          showWhatsNewIfPending(context, appVersion: appVersion),
        );
      }
    });

    // Listen for deep links and share intents that arrive while the home
    // view is mounted.
    DeepLinkService.instance.pending.addListener(_consumePendingDeepLink);
    UnifiedPushService.instance.received.addListener(
      _notificationsController.refresh,
    );
    ShareIntentService.instance.pending.addListener(_consumePendingShare);
    WidgetLinkService.instance.pending.addListener(_consumePendingWidgetTap);
    ListLinkService.instance.pending.addListener(_consumePendingListLink);
    ListLinkService.instance.pendingPhoto.addListener(_consumePendingPhotoLink);
    ListLinkService.instance.pendingNote.addListener(_consumePendingNoteLink);
    ListLinkService.instance.pendingWatchSetup.addListener(
      _consumePendingWatchSetup,
    );
  }

  @override
  void dispose() {
    DeepLinkService.instance.pending.removeListener(_consumePendingDeepLink);
    UnifiedPushService.instance.received.removeListener(
      _notificationsController.refresh,
    );
    ShareIntentService.instance.pending.removeListener(_consumePendingShare);
    WidgetLinkService.instance.pending.removeListener(_consumePendingWidgetTap);
    ListLinkService.instance.pending.removeListener(_consumePendingListLink);
    ListLinkService.instance.pendingPhoto.removeListener(
      _consumePendingPhotoLink,
    );
    ListLinkService.instance.pendingNote.removeListener(
      _consumePendingNoteLink,
    );
    ListLinkService.instance.pendingWatchSetup.removeListener(
      _consumePendingWatchSetup,
    );
    PrefsService.instance.removeListener(_onPrefsChanged);
    WidgetsBinding.instance.removeObserver(this);
    _pageController.dispose();
    _notificationsController.dispose();
    for (final n in _tabRefreshers.values) {
      n.dispose();
    }
    for (final c in _tabScrollers.values) {
      c.dispose();
    }
    for (final n in _tabActions.values) {
      n.dispose();
    }
    for (final n in _tabEdgeClaim.values) {
      n.dispose();
    }
    _navFootprint.dispose();
    _navJump.dispose();
    for (final n in _navLists.values) {
      n.dispose();
    }
    for (final n in _tabAppBarSpecs.values) {
      n.dispose();
    }
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _notificationsController.refresh();
      _consumePendingDeepLink();
      _consumePendingShare();
      unawaited(WidgetLinkService.instance.checkOnResume());
    }
  }

  @override
  void handleStatusBarTap() {
    // iOS scroll-to-top: animate whichever scrollable is active in the
    // current tab. Scaffold's default handler looks for a PrimaryScrollController
    // above itself and finds none, so we drive this ourselves against the
    // per-section controller the active view is using.
    final order = _navOrder;
    if (order.isEmpty) return;
    final section = order[_tabIndex.clamp(0, order.length - 1)];
    final ctrl = _tabScrollers[section];
    if (ctrl == null || !ctrl.hasClients) return;
    ctrl.animateTo(
      0,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  void didChangeMetrics() {
    // Rotating between portrait (PageView) and landscape (IndexedStack +
    // NavigationRail) detaches the PageController; on re-attach it defaults
    // to initialPage 0, which leaves the body on the first tab while the
    // AppBar title still reflects _tabIndex. Re-sync after the rebuild.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (!_pageController.hasClients) return;
      final page =
          (_pageController.page ?? _pageController.initialPage.toDouble())
              .round();
      if (page != _tabIndex) {
        _pageController.jumpToPage(_tabIndex);
      }
    });
  }

  void _consumePendingShare() {
    final files = ShareIntentService.instance.consume();
    if (files == null || files.isEmpty || !mounted) return;
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ShareRouterView(files: files),
        fullscreenDialog: true,
      ),
    );
  }

  /// The sections on screen, which tab indices count positions in: the enabled
  /// ones the current house and server can show.
  List<NavSection> get _navOrder => _shownOrder(
    context.read<HomeController>().currentHouse?.effectivePermissions ??
        HousePermissions.unrestricted,
  );

  List<NavSection> _shownOrder(HousePermissions permissions) => [
    for (final s in PrefsService.instance.enabledNavOrder)
      if (_sectionVisible(s, permissions)) s,
  ];

  /// Keep the active section pinned when the user reorders or hides nav items
  /// in settings: find where the active section moved to and follow it.
  void _onPrefsChanged() {
    final newOrder = _navOrder;
    if (_listEqual(_lastOrder, newOrder)) return;
    final activeIndex = _tabIndex.clamp(0, _lastOrder.length - 1);
    final activeSection = _lastOrder[activeIndex];
    final newIndex = newOrder.indexOf(activeSection);
    _lastOrder = newOrder;
    if (newIndex < 0 || newIndex == _tabIndex) return;
    if (_pageController.hasClients) {
      _pageController.jumpToPage(newIndex);
    }
    if (mounted) setState(() => _tabIndex = newIndex);
  }

  static bool _listEqual(List<NavSection> a, List<NavSection> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  void _goToTab(int index) {
    if (index == _tabIndex) return;
    if (_pageController.hasClients) {
      final jump = (index - _tabIndex).abs() > 1
          ? (from: _tabIndex, to: index)
          : null;
      if (jump != null) _navJump.value = jump;
      _pageController
          .animateToPage(
            index,
            duration: const Duration(milliseconds: 280),
            curve: Curves.easeInOut,
          )
          // Only retire our own move: a second one started mid-flight owns the
          // endpoints now, and clearing them would drop its indicator back onto
          // the destinations it is passing over.
          .whenComplete(() {
            if (_navJump.value == jump) _navJump.value = null;
          });
    } else {
      setState(() => _tabIndex = index);
    }
  }

  void _consumePendingDeepLink() {
    final link = DeepLinkService.instance.consume();
    if (link == null) return;
    final homeController = context.read<HomeController>();

    // A reminder that names a list + item opens that item detail directly,
    // reusing the shared list/item sink (house switch, preselect, tab jump).
    if (link.listId != null) {
      _openList(
        listId: link.listId!,
        houseId: link.houseId,
        itemId: link.itemId,
        needsRestock: link.needsRestock,
      );
      return;
    }

    if (link.houseId != null &&
        link.houseId != homeController.currentHouse?.id) {
      final house = homeController.houses.cast<House?>().firstWhere(
        (h) => h!.id == link.houseId,
        orElse: () => null,
      );
      if (house != null) {
        homeController.selectHouse(house);
      }
    }

    if (!mounted) return;
    // DeepLink tab indices are semantic (0=checklists, 1=photos, 2=notes) —
    // translate to the current display order before navigating.
    final section = NavSection.fromDeepLinkIndex(link.tabIndex);
    if (section == null) return;
    final displayIndex = _navOrder.indexOf(section);
    if (displayIndex < 0) return;
    if (_pageController.hasClients) {
      _goToTab(displayIndex);
    } else {
      setState(() => _tabIndex = displayIndex);
    }
  }

  void _consumePendingWidgetTap() {
    final tap = WidgetLinkService.instance.pending.value;
    if (tap == null) return;
    WidgetLinkService.instance.pending.value = null;
    _openList(listId: tap.listId, houseId: tap.houseId);
  }

  /// A watch handed this phone `pantry://watch-setup`. It opens the pairing
  /// route over whatever the user was doing, because the wearer is standing
  /// there having just asked for it.
  ///
  /// Once, however many times they ask. The page is already the answer to the
  /// second ask, and a stack of copies is a back gesture that walks through
  /// screens the user has already finished with.
  void _consumePendingWatchSetup() {
    if (!ListLinkService.instance.pendingWatchSetup.value) return;
    ListLinkService.instance.pendingWatchSetup.value = false;
    if (!mounted) return;
    WatchPairingView.open(context);
  }

  void _consumePendingListLink() {
    final link = ListLinkService.instance.pending.value;
    if (link == null) return;
    ListLinkService.instance.pending.value = null;
    _openList(listId: link.listId, houseId: link.houseId, itemId: link.itemId);
  }

  void _consumePendingPhotoLink() {
    final link = ListLinkService.instance.pendingPhoto.value;
    if (link == null) return;
    ListLinkService.instance.pendingPhoto.value = null;
    _openSection(
      NavSection.photoBoard,
      houseId: link.houseId,
      request: () => PhotoService.instance.pendingOpenPhotoId = link.photoId,
    );
  }

  void _consumePendingNoteLink() {
    final link = ListLinkService.instance.pendingNote.value;
    if (link == null) return;
    ListLinkService.instance.pendingNote.value = null;
    _openSection(
      NavSection.notesWall,
      houseId: link.houseId,
      request: () => NoteService.instance.pendingOpenNoteId = link.noteId,
    );
  }

  /// Switch to [houseId] (when given and not already current), pre-select
  /// [listId], and jump to the tab that holds it: the Inventories tab for an
  /// inventory while that tab is shown, the lists tab otherwise. Shared sink
  /// for widget taps, `pantry://` URL deep links, launcher quick actions,
  /// pinned shortcuts and lists opened from the other tab. When [itemId] is
  /// given, the view opens that item once loaded.
  void _openList({
    required int listId,
    int? houseId,
    int? itemId,
    bool needsRestock = false,
  }) {
    final service = ChecklistService.instance;
    final toInventories =
        service.kindOf(listId) == ListKind.inventory &&
        _navOrder.contains(NavSection.inventories);
    _openSection(
      toInventories ? NavSection.inventories : NavSection.checklists,
      houseId: houseId,
      request: () {
        // Pre-select the list so ChecklistsController picks it up on load.
        if (toInventories) {
          service.selectedInventoryId = listId;
        } else {
          service.selectedListId = listId;
        }
        service.pendingOpenItemId = itemId;
        service.pendingNeedsRestockFilter = needsRestock;
        service.pendingLinkSection = toInventories ? ListKind.inventory : null;
      },
    );
  }

  /// Put [section] in front of the user, in [houseId], with [request] left for
  /// that section's view to pick up once it has loaded.
  ///
  /// The request is written before the tab moves: switching houses tears the
  /// section's controller down and builds a new one, and a request written
  /// after that build has nothing left to consume it.
  void _openSection(
    NavSection section, {
    int? houseId,
    required VoidCallback request,
  }) {
    final homeController = context.read<HomeController>();

    if (houseId != null && houseId != homeController.currentHouse?.id) {
      final house = homeController.houses.cast<House?>().firstWhere(
        (h) => h!.id == houseId,
        orElse: () => null,
      );
      if (house != null) homeController.selectHouse(house);
    }

    request();

    if (!mounted) return;
    final index = _navOrder.indexOf(section);
    if (_pageController.hasClients) {
      _goToTab(index);
    } else {
      setState(() => _tabIndex = index);
    }

    // Refresh so the section's controller reloads with the request in hand.
    _tabRefreshers[section]?.value?.call();
  }

  /// Lays the floating nav over [child] and reserves the strip it obscures, so
  /// a section's last row stays reachable under the bar.
  ///
  /// The reserve rides on `MediaQuery.padding.bottom`, stacked on top of the
  /// system navigation inset: sections spend it as trailing scroll padding and
  /// as the offset of anything they anchor to the bottom edge. It is deliberately
  /// not a `SafeArea` — content is meant to pass under the translucent bar, not
  /// stop above it.
  ///
  /// [destinations] is empty where something else already switches sections
  /// (the wide layout's rail), leaving the bar to carry the primary action
  /// alone. A lone button takes only the end of the bottom row, so where
  /// [wide] says the rail is the one switching sections, a section with a bar
  /// of its own along that edge runs beside the button instead of above it:
  /// the vertical reserve gives way to an end inset the section keeps clear.
  Widget _withFloatingNav({
    required Widget child,
    required NavSection section,
    required List<NavDestination> destinations,
    required int tabIndex,
    required bool wide,
  }) {
    return ValueListenableBuilder<NavPrimaryAction?>(
      valueListenable: _tabActions[section]!,
      builder: (context, action, _) => ValueListenableBuilder<NavPrimaryAction?>(
        valueListenable: _tabSideActions[section]!,
        builder: (context, side, _) => ValueListenableBuilder<NavEdgeClaim>(
          valueListenable: _tabEdgeClaim[section]!,
          builder: (context, claim, _) {
            final drawsBar =
                destinations.length > 1 || action != null || side != null;
            final visible = drawsBar && claim != NavEdgeClaim.whole;
            final shareRow = visible && wide && claim == NavEdgeClaim.shared;
            // Above the full bar, the side button sits at the end of a resting
            // bar's row, which stops short of it.
            final sideBeside =
                visible &&
                !shareRow &&
                side != null &&
                claim == NavEdgeClaim.shared;
            final mq = MediaQuery.of(context);
            return Stack(
              children: [
                Positioned.fill(
                  child: MediaQuery(
                    data: mq.copyWith(
                      padding: mq.padding.copyWith(
                        bottom:
                            mq.padding.bottom +
                            (visible && !shareRow ? kFloatingNavReserve : 0),
                      ),
                    ),
                    child: ValueListenableBuilder<double>(
                      valueListenable: _navFootprint,
                      builder: (context, footprint, child) => FloatingNavEdge(
                        end: shareRow
                            ? footprint
                            : sideBeside
                            ? kNavSideButtonFootprint
                            : 0,
                        child: child!,
                      ),
                      child: child,
                    ),
                  ),
                ),
                if (drawsBar)
                  Positioned.fill(
                    child: HomeFloatingNav(
                      pageController: _pageController,
                      jump: _navJump,
                      currentIndex: tabIndex,
                      onTap: _goToTab,
                      destinations: destinations,
                      action: action,
                      sideAction: side,
                      visible: visible,
                      footprintHolder: _navFootprint,
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }

  String _sectionTitle(NavSection s) => switch (s) {
    NavSection.checklists =>
      ServerFeature.listKinds ? m.nav.lists : m.nav.checklists,
    NavSection.inventories => ListKind.inventory.strings.title,
    NavSection.photoBoard => m.nav.photoBoard,
    NavSection.notesWall => m.nav.notesWall,
  };

  /// The floating bar names the one list in front of you, where the rail names
  /// the section that holds them all.
  String _sectionNavLabel(NavSection s) => switch (s) {
    NavSection.checklists =>
      ServerFeature.listKinds ? m.nav.list : m.nav.checklist,
    NavSection.inventories => ListKind.inventory.strings.name,
    _ => _sectionTitle(s),
  };

  IconData _sectionIcon(NavSection s) => switch (s) {
    NavSection.checklists => EntityIcons.checklists,
    NavSection.inventories => listKindIcon(ListKind.inventory),
    NavSection.photoBoard => EntityIcons.photos,
    NavSection.notesWall => EntityIcons.notes,
  };

  /// The lists the rail draws under a list tab's destination at [index].
  /// Picking one brings that tab forward with the list open, so the rail
  /// reaches a list from any section rather than only from the one it belongs
  /// to. [active] marks the open list, which only reads as selected while that
  /// tab is the one on screen.
  List<NavRailNested> _railLists(
    HomeNavListsSpec? spec, {
    required int index,
    required bool active,
  }) {
    if (spec == null || index < 0) return const [];
    final onSelectKind = spec.onSelectKind;
    return [
      for (final kind in spec.kinds) ...[
        if (onSelectKind != null)
          NavRailNested.header(
            icon: listKindIcon(kind),
            label: kind.strings.title,
            onTap: () {
              onSelectKind(kind);
              _goToTab(index);
            },
          ),
        for (final list in spec.lists)
          if (list.kind == kind) _nestedList(spec, list, index, active),
      ],
    ];
  }

  NavRailNested _nestedList(
    HomeNavListsSpec spec,
    ChecklistList list,
    int index,
    bool active,
  ) => NavRailNested(
    icon: checklistIcon(list.icon),
    color: parseHexColor(list.color),
    label: isAllListsId(list.id) ? list.kind.strings.allTitle : list.name,
    selected: active && spec.currentListId == list.id,
    counter: list.kind == ListKind.inventory ? list.needsRestock ?? 0 : 0,
    counterLabel: m.stock.needsRestockCount(list.needsRestock ?? 0),
    locked: list.showsAsPrivate,
    onTap: () {
      spec.onSelect(list);
      _goToTab(index);
    },
  );

  bool _sectionVisible(NavSection s, HousePermissions perms) => switch (s) {
    NavSection.checklists => perms.canViewLists,
    NavSection.inventories =>
      perms.canViewLists && ServerFeature.inventoryStock,
    NavSection.photoBoard => perms.canViewPhotos,
    NavSection.notesWall => perms.canViewNotes,
  };

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<HomeController>();
    // Rebuild when the nav order changes so a setting tweak applies live.
    context.watch<PrefsService>();
    final permissions =
        controller.currentHouse?.effectivePermissions ??
        HousePermissions.unrestricted;
    // The same filtered list feeds the nav destinations, the page bodies and
    // every index lookup, so indices stay aligned.
    final order = _shownOrder(permissions);
    final destinations = [
      for (final s in order)
        (icon: _sectionIcon(s), label: _sectionNavLabel(s)),
    ];

    return Provider<HousePermissions>.value(
      value: permissions,
      child: LayoutBuilder(
        builder: (context, constraints) {
          UserMenuButton userMenu({bool showName = false}) => UserMenuButton(
            houses: controller.houses,
            currentHouse: controller.currentHouse,
            onHouseSelected: controller.selectHouse,
            onCreateHouse: () => showCreateHouseDialog(context, controller),
            onOpenSettings: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => SettingsView(house: controller.currentHouse),
                ),
              );
            },
            onLogout: widget.onLogout,
            notifications: _notificationsController,
            onOpenNotifications: () {
              Navigator.of(context).push(
                itemModalRoute(
                  context,
                  NotificationsView(controller: _notificationsController),
                ),
              );
            },
            showName: showName,
          );

          // The current house grants no viewable sections at all: show an
          // explanatory state but keep the house switcher / user menu reachable
          // so the user can switch to a house they can access or change account.
          if (order.isEmpty) {
            return Scaffold(
              appBar: AppBar(
                title: Text(controller.currentHouse?.name ?? m.common.appTitle),
                actions: [userMenu()],
              ),
              body: const NoAccessView(),
            );
          }

          final useRail = isWideWidth(constraints.maxWidth);
          final extendedRail = constraints.maxWidth >= 1100;
          // With a single visible section there's nothing to switch between,
          // so drop the rail / bottom bar and give the tab the full space.
          final showNav = order.length > 1;
          // With the side rail, the profile sits at its foot instead.
          final railHoldsUser = useRail && showNav;
          final tabIndex = _tabIndex.clamp(0, order.length - 1);
          final body = _buildBody(controller, useRail: useRail, order: order);

          // The active section populates its slot with the leading / title /
          // actions it wants the shared AppBar to carry.
          final currentSection = order[tabIndex];
          final isListTab = _navLists.containsKey(currentSection);

          final appBar = PreferredSize(
            preferredSize: const Size.fromHeight(kToolbarHeight),
            child: ValueListenableBuilder<HomeAppBarSpec?>(
              valueListenable: _tabAppBarSpecs[currentSection]!,
              builder: (context, spec, _) {
                return AppBar(
                  leading: spec?.leading,
                  leadingWidth: spec?.leadingWidth,
                  title: spec?.title ?? Text(_sectionTitle(currentSection)),
                  titleSpacing: spec?.titleSpacing,
                  // Apple platforms center the title once fewer than two
                  // actions are left, as on a wide window without the avatar.
                  centerTitle: false,
                  actions: [
                    ...?spec?.actions,
                    if (usesPointer(context) && (spec?.hostRefresh ?? true))
                      ValueListenableBuilder<Future<void> Function()?>(
                        valueListenable: _tabRefreshers[currentSection]!,
                        builder: (_, refresh, _) => IconButton(
                          icon: const Icon(Icons.refresh),
                          tooltip: m.common.refresh,
                          onPressed: refresh,
                        ),
                      ),
                    if (!railHoldsUser) userMenu(),
                  ],
                );
              },
            ),
          );

          void refreshTab() => _tabRefreshers[currentSection]!.value?.call();

          if (useRail) {
            return RefreshShortcuts(
              onRefresh: refreshTab,
              child: Scaffold(
                body: SafeArea(
                  child: Row(
                    children: [
                      if (showNav) ...[
                        ListenableBuilder(
                          listenable: Listenable.merge(_navLists.values),
                          builder: (context, _) => HomeNavRail(
                            extended: extendedRail,
                            trailing: userMenu(showName: extendedRail),
                            selectedIndex: tabIndex,
                            onDestinationSelected: _goToTab,
                            destinations: [
                              for (final s in order)
                                (
                                  icon: _sectionIcon(s),
                                  label: _sectionTitle(s),
                                ),
                            ],
                            nested: {
                              for (final MapEntry(key: section, value: lists)
                                  in _navLists.entries)
                                if (order.indexOf(section) case final index
                                    when index >= 0)
                                  index: _railLists(
                                    lists.value,
                                    index: index,
                                    active: currentSection == section,
                                  ),
                            },
                          ),
                        ),
                        const VerticalDivider(width: 1, thickness: 1),
                      ],
                      Expanded(
                        child: Column(
                          children: [
                            appBar,
                            Expanded(
                              child: _withFloatingNav(
                                section: currentSection,
                                destinations: const [],
                                tabIndex: tabIndex,
                                wide: true,
                                child: Padding(
                                  padding: EdgeInsetsDirectional.only(
                                    start: isListTab ? 0 : 16,
                                  ),
                                  child: body,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }

          return RefreshShortcuts(
            onRefresh: refreshTab,
            child: Scaffold(
              appBar: appBar,
              body: _withFloatingNav(
                section: currentSection,
                destinations: showNav ? destinations : const [],
                tabIndex: tabIndex,
                wide: false,
                child: body,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildBody(
    HomeController controller, {
    required bool useRail,
    required List<NavSection> order,
  }) {
    if (controller.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (controller.serverAppMissing) {
      return ServerAppMissingView(onRetry: controller.load);
    }

    if (controller.currentHouse == null && controller.error == null) {
      return NoHousesView(controller: controller);
    }

    if (controller.error != null) {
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

    final houseId = controller.currentHouse!.id;
    Widget pageFor(NavSection s) => switch (s) {
      NavSection.checklists => ChecklistsView(
        key: ValueKey('checklists-$houseId'),
        houseId: houseId,
        refreshHolder: _tabRefreshers[NavSection.checklists]!,
        appBarSpecHolder: _tabAppBarSpecs[NavSection.checklists]!,
        scrollController: _tabScrollers[NavSection.checklists]!,
        navActionHolder: _tabActions[NavSection.checklists]!,
        sideActionHolder: _tabSideActions[NavSection.checklists]!,
        edgeClaimHolder: _tabEdgeClaim[NavSection.checklists]!,
        navListsHolder: _navLists[NavSection.checklists]!,
        // Inventories open in their own tab while it is shown.
        excludedKinds: order.contains(NavSection.inventories)
            ? const {ListKind.inventory}
            : const {},
      ),
      NavSection.inventories => ChecklistsView(
        key: ValueKey('inventories-$houseId'),
        houseId: houseId,
        section: ListKind.inventory,
        refreshHolder: _tabRefreshers[NavSection.inventories]!,
        appBarSpecHolder: _tabAppBarSpecs[NavSection.inventories]!,
        scrollController: _tabScrollers[NavSection.inventories]!,
        navActionHolder: _tabActions[NavSection.inventories]!,
        sideActionHolder: _tabSideActions[NavSection.inventories]!,
        edgeClaimHolder: _tabEdgeClaim[NavSection.inventories]!,
        navListsHolder: _navLists[NavSection.inventories]!,
      ),
      NavSection.photoBoard => PhotoBoardView(
        key: ValueKey('photos-$houseId'),
        houseId: houseId,
        refreshHolder: _tabRefreshers[NavSection.photoBoard]!,
        appBarSpecHolder: _tabAppBarSpecs[NavSection.photoBoard]!,
        scrollController: _tabScrollers[NavSection.photoBoard]!,
        navActionHolder: _tabActions[NavSection.photoBoard]!,
        sideActionHolder: _tabSideActions[NavSection.photoBoard]!,
        edgeClaimHolder: _tabEdgeClaim[NavSection.photoBoard]!,
      ),
      NavSection.notesWall => NotesWallView(
        key: ValueKey('notes-$houseId'),
        houseId: houseId,
        refreshHolder: _tabRefreshers[NavSection.notesWall]!,
        appBarSpecHolder: _tabAppBarSpecs[NavSection.notesWall]!,
        scrollController: _tabScrollers[NavSection.notesWall]!,
        navActionHolder: _tabActions[NavSection.notesWall]!,
        sideActionHolder: _tabSideActions[NavSection.notesWall]!,
        edgeClaimHolder: _tabEdgeClaim[NavSection.notesWall]!,
      ),
    };
    final tabIndex = _tabIndex.clamp(0, order.length - 1);
    final pages = [
      for (final (i, s) in order.indexed)
        TourActiveScope(active: i == tabIndex, child: pageFor(s)),
    ];
    if (useRail) {
      return IndexedStack(index: tabIndex, children: pages);
    }
    return PageView(
      controller: _pageController,
      physics: const ClampingScrollPhysics(),
      onPageChanged: (i) => setState(() => _tabIndex = i),
      children: pages,
    );
  }
}
