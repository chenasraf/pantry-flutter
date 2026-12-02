import 'dart:ui' show Rect, Size;

import 'package:flutter/foundation.dart';
import 'package:pantry_core/models/nav_section.dart';
import 'package:pantry_core/services/secure_storage.dart';
import 'package:pantry_core/utils/platform_info.dart';

part 'prefs_service.checklist.dart';
part 'prefs_service.appearance.dart';
part 'prefs_service.sync.dart';
part 'prefs_service.window.dart';

class PrefsService extends ChangeNotifier {
  PrefsService._();
  static final PrefsService instance = PrefsService._();

  // Exposed so the setter extensions in this library's part files can notify;
  // ChangeNotifier.notifyListeners is otherwise @protected to the subclass body.
  @override
  void notifyListeners() => super.notifyListeners();

  static const _lastHouseKey = 'last_house_id';
  static const _syncLastHouseKey = 'sync_last_house';
  static const _notificationsEnabledKey = 'notifications_enabled';
  static const _pollIntervalMinutesKey = 'poll_interval_minutes';
  static const _notificationsIntroSeenKey = 'notifications_intro_seen';
  static const _unifiedPushEnabledKey = 'unified_push_enabled';
  static const _localeKey = 'locale';
  static const _themeModeKey = 'theme_mode';
  static const _checklistTapRowToToggleKey = 'checklist_tap_row_to_toggle';
  static const _defaultItemTapActionKey = 'default_item_tap_action';
  static const _defaultItemLongPressActionKey =
      'default_item_long_press_action';
  static const _checklistCategorySpacingKey = 'checklist_category_spacing';
  static const _reuseExistingItemsKey = 'reuse_existing_items';
  static const _suggestArchivedItemsKey = 'suggest_archived_items';
  static const _shopAllStoresKey = 'shop_all_stores';
  static const _barcodeFillNameKey = 'barcode_fill_name';
  static const _barcodeFillCategoryKey = 'barcode_fill_category';
  static const _barcodeFillImageKey = 'barcode_fill_image';
  static const _smartItemInputKey = 'smart_item_input';
  static const _checklistViewKey = 'checklist_view';
  static const _checklistCheckboxPositionKey = 'checklist_checkbox_position';
  static const _composeBarPositionKey = 'compose_bar_position';
  static const _checklistDensityKey = 'checklist_density';
  static const _validDensities = {'normal', 'dense', 'compact'};
  static const _swipeActionsEnabledKey = 'swipe_actions_enabled';

  /// What a swipe runs, per screen and side, where the user gets a choice: the
  /// default first, then every other choice.
  static const swipeChoices = <String, List<String>>{
    'checklist_right': [
      'done',
      'view',
      'edit',
      'move',
      'copy',
      'archive',
      'none',
    ],
    'checklist_left': ['delete', 'archive'],
    'inventory_right': [
      'renew',
      'view',
      'edit',
      'move',
      'copy',
      'archive',
      'none',
    ],
    'inventory_left': ['delete', 'archive'],
    'shopping_right': ['none', 'done'],
  };

  /// What a tap or long-press on a note or photo does: the default first, then
  /// every other choice. List items keep their own, older settings.
  static const gestureChoices = <String, List<String>>{
    'notes_tap': ['open', 'edit', 'menu', 'none'],
    'notes_long_press': ['menu', 'select', 'open', 'edit', 'none'],
    'photos_tap': ['open', 'menu', 'none'],
    'photos_long_press': ['menu', 'select', 'open', 'none'],
  };
  static const _startShoppingFabEnabledKey = 'start_shopping_fab_enabled';
  static const _keepScreenOnWhileShoppingKey = 'keep_screen_on_while_shopping';
  static const navButtonTabs = {'lists', 'notes', 'photos'};
  static const navButtonChoices = {'action', 'search', 'none'};
  static String _navMainKey(String tab) => 'nav_main_button_$tab';
  static String _navSideKey(String tab) => 'nav_side_button_$tab';
  static const _listMenuStyleKey = 'list_menu_style';
  static const _listFiltersSharedKey = 'list_filters_shared';
  static const _validListMenuStyles = {'grid', 'list'};
  static const _truncateItemNamesKey = 'truncate_item_names';
  static const _notesCheckedToBottomKey = 'notes_checked_to_bottom';
  static const _itemDescriptionDisplayKey = 'item_description_display';
  static const _validItemDescriptionDisplays = {'off', 'line', 'chip'};
  static const _checklistListFilterKey = 'checklist_list_filter';
  static const _hiddenItemChipsKey = 'hidden_item_chips';
  static const _checklistDoneCollapsedKey = 'checklist_done_collapsed';
  static const _allListsProgressHeroHiddenKey =
      'all_lists_progress_hero_hidden';
  static const _progressHeroHiddenListIdsKey = 'progress_hero_hidden_list_ids';
  static const _restockNoticeHiddenListIdsKey =
      'restock_notice_hidden_list_ids';
  static const _putAwayOpenHouseIdsKey = 'put_away_open_house_ids';
  static const _lastSeenOnboardingVersionKey = 'last_seen_onboarding_version';
  static const _pendingToursKey = 'pending_tours';
  static const _navOrderKey = 'nav_order';
  static const _navDisabledKey = 'nav_disabled';
  static const _themeColorKey = 'theme_color';
  static const _useServerThemeColorKey = 'use_server_theme_color';
  static const _phoneLocaleKey = 'phone_locale';
  static const _phoneUseServerThemeColorKey = 'phone_use_server_theme_color';
  static const _displayNameKey = 'display_name';
  static const _serverLanguageKey = 'server_language';
  static const _firstDayOfWeekKey = 'first_day_of_week';
  static const _devForceAllFeaturesKey = 'dev_force_all_features';
  static const _checklistRefreshSecondsKey = 'checklist_refresh_seconds';
  static const _notesRefreshSecondsKey = 'notes_refresh_seconds';
  static const _photosRefreshSecondsKey = 'photos_refresh_seconds';
  static const _shoppingRefreshSecondsKey = 'shopping_refresh_seconds';
  static const _wearPollSecondsKey = 'wear_poll_seconds';
  static const _wearCrownTurnsPagesKey = 'wear_crown_turns_pages';
  static const _wearUndoSecondsKey = 'wear_undo_seconds';
  static const _windowBoundsKey = 'window_bounds';
  static const _windowMaximizedKey = 'window_maximized';

  /// Allowed auto-refresh intervals in seconds. 0 means "off" (no background
  /// polling; manual pull-to-refresh only).
  static const _validRefreshSeconds = {0, 15, 30, 60, 120, 300};

  /// Allowed undo windows in seconds. 0 means "off": a tap is written the
  /// moment it lands, which is a wearer trading mis-tap protection for speed
  /// rather than an app with a broken window.
  static const validUndoSeconds = {0, 1, 2, 3, 5};

  /// Sentinel for the shopping view's "same as checklists" option: resolve it
  /// against [checklistRefreshSeconds] at read time via
  /// [shoppingRefreshSecondsResolved].
  static const shoppingRefreshInherit = -1;
  final _storage = secureStorage;

  int? _lastHouseId;
  int? get lastHouseId => _lastHouseId;

  /// When true, this device follows the account's last-opened house: it adopts
  /// the server's on every launch and writes each switch back, so the web app
  /// and every other synced device land on the same house. When false the
  /// device keeps a house of its own once it has picked one — the account's
  /// only ever seeds a device that has not.
  bool _syncLastHouse = false;
  bool get syncLastHouse => _syncLastHouse;

  bool _notificationsEnabled = true;
  bool get notificationsEnabled => _notificationsEnabled;

  int _pollIntervalMinutes = 15;
  int get pollIntervalMinutes => _pollIntervalMinutes;

  bool _notificationsIntroSeen = false;
  bool get notificationsIntroSeen => _notificationsIntroSeen;

  /// Notifications arrive over UnifiedPush rather than by polling. Polling
  /// still runs whenever the push subscription isn't active.
  bool _unifiedPushEnabled = false;
  bool get unifiedPushEnabled => _unifiedPushEnabled;

  /// null = system default, "en" or "he"
  String? _locale;
  String? get locale => _locale;

  /// null = system default, "light", "dark"
  String? _themeMode;
  String? get themeMode => _themeMode;

  /// Action performed when the user taps an item row. One of:
  /// `done`, `view`, `edit`, `none`. Default is `view`.
  String _defaultItemTapAction = 'view';
  String get defaultItemTapAction => _defaultItemTapAction;

  /// Action performed when the user long-presses an item row. One of:
  /// `menu`, `multiselect`, `done`, `view`, `edit`, `none`. Default is `menu`,
  /// the row's menu, as on every other row and tile. `menu` and `multiselect`
  /// keep drag-to-reorder under custom sort, running their action when a
  /// lifted row is put back down in place.
  String _defaultItemLongPressAction = 'menu';
  String get defaultItemLongPressAction => _defaultItemLongPressAction;

  /// Account-scoped pref synced from the Pantry user-prefs endpoint, cached
  /// locally so the add-item path can read it synchronously. One of `ask`
  /// (default), `reuse`, `never`. Only meaningful when the server advertises
  /// the `reuse-existing-items` capability.
  String _reuseExistingItems = 'ask';
  String get reuseExistingItems => _reuseExistingItems;

  /// Account-scoped pref synced from the Pantry user-prefs endpoint, cached
  /// locally so the add-item path can read it synchronously. When true, the
  /// item-reuse suggestions also search archived items on the target list.
  /// Only meaningful when the server advertises the
  /// `pref-suggest-archived-items` capability.
  bool _suggestArchivedItems = false;
  bool get suggestArchivedItems => _suggestArchivedItems;

  /// Account-scoped pref synced from the Pantry user-prefs endpoint. When true,
  /// a shopping trip combines every chosen store into one list instead of
  /// walking them store by store.
  bool _shopAllStores = false;
  bool get shopAllStores => _shopAllStores;

  /// Account-scoped prefs synced from the Pantry user-prefs endpoint, deciding
  /// which details a resolved barcode may prefill. They default to true so a
  /// server without the `pref-barcode-fill` capability keeps filling
  /// everything.
  bool _barcodeFillName = true;
  bool get barcodeFillName => _barcodeFillName;

  bool _barcodeFillCategory = true;
  bool get barcodeFillCategory => _barcodeFillCategory;

  bool _barcodeFillImage = true;
  bool get barcodeFillImage => _barcodeFillImage;

  /// When true (default), typing an item reads its quantity out of the name
  /// ("2 L milk") and offers the category and amount the household used
  /// before.
  bool _smartItemInput = true;
  bool get smartItemInput => _smartItemInput;

  /// "list" or "cards"
  String _checklistView = 'list';
  String get checklistView => _checklistView;

  /// Which side of a checklist row the checkbox sits on. Directional so it
  /// follows text direction: "start" (default) is the leading edge, "end" the
  /// trailing edge.
  String _checklistCheckboxPosition = 'start';
  String get checklistCheckboxPosition => _checklistCheckboxPosition;

  /// Which edge of the checklist the add-item bar sits against: "bottom"
  /// (default) or "top". Offered on desktop only, where the input isn't tied
  /// to a keyboard rising from the bottom of the screen.
  String _composeBarPosition = 'bottom';
  String get composeBarPosition => _composeBarPosition;

  /// Resolved placement for the add-item bar. Desktop-gated at read time so a
  /// value carried onto a phone (restored backup, shared account) can't move
  /// the bar under the keyboard.
  bool get composeBarOnTop =>
      PlatformInfo.isDesktop && _composeBarPosition == 'top';

  /// Visual density of checklist rows: "normal" (default), "dense", "compact".
  /// Denser values trim padding, tap height and swipe sizing to fit more rows.
  /// Legacy prefs stored only "normal"/"dense" (both still valid), so no
  /// migration is needed.
  String _checklistDensity = 'normal';
  String get checklistDensity => _checklistDensity;

  /// When true (default), checklist rows reveal their actions on a horizontal
  /// swipe (pinned buttons on desktop). When false, the actions move into a
  /// trailing overflow menu instead — for users who trigger the swipe
  /// gesture accidentally while scrolling.
  bool _swipeActionsEnabled = true;
  bool get swipeActionsEnabled => _swipeActionsEnabled;

  final Map<String, String> _swipeActions = {};

  /// The action [setting] (a key of [swipeChoices]) has the swipe run.
  String swipeAction(String setting) =>
      _swipeActions[setting] ?? swipeChoices[setting]!.first;

  final Map<String, String> _gestureActions = {};

  /// What [setting] (a key of [gestureChoices]) has the tap or long-press do.
  String gestureAction(String setting) =>
      _gestureActions[setting] ?? gestureChoices[setting]!.first;

  /// When true (default), the "Start shopping" floating action button shows on
  /// the checklists screen. When false, the button is hidden and the action
  /// moves into the overflow menu instead.
  ///
  /// Superseded by the Lists tab's [navMainButton]; read only to carry a
  /// choice made with it over to that setting.
  bool _startShoppingFabEnabled = true;

  final Map<String, String> _navMain = {};
  final Map<String, String> _navSide = {};

  /// What [tab]'s bottom main button holds: "action" (the tab's own, such as
  /// Start shopping or New note), "search", or "none". Someone who had turned
  /// the Start shopping button off starts with Lists on "none".
  String navMainButton(String tab) =>
      _navMain[tab] ??
      (tab == 'lists' && !_startShoppingFabEnabled ? 'none' : 'action');

  /// What [tab]'s side button holds, from the same choices as
  /// [navMainButton]. Search by default, within thumb reach.
  String navSideButton(String tab) => _navSide[tab] ?? 'search';

  /// When true, the screen stays awake while a shopping trip is open. Off by
  /// default since a screen that never dims costs battery.
  bool _keepScreenOnWhileShopping = false;
  bool get keepScreenOnWhileShopping => _keepScreenOnWhileShopping;

  /// How the checklist overflow menu presents its actions: "grid" (default)
  /// shows a grid of categories that drill into their actions; "list" shows
  /// every action in one labelled list.
  String _listMenuStyle = 'grid';
  String get listMenuStyle => _listMenuStyle;

  /// When false (default), checklists and inventories each keep the item
  /// filters picked on them; when true, one set applies to every list.
  bool _listFiltersShared = false;
  bool get listFiltersShared => _listFiltersShared;

  /// When false (default), long item names wrap onto multiple lines. When true,
  /// each item name is kept to a single line and truncated with an ellipsis.
  bool _truncateItemNames = false;
  bool get truncateItemNames => _truncateItemNames;

  /// When true, checking a task-list item in a note moves its line below the
  /// unchecked ones, and unchecking moves it back above the checked ones. The
  /// move is written into the note, so every client sees the same order.
  bool _notesCheckedToBottom = false;
  bool get notesCheckedToBottom => _notesCheckedToBottom;

  /// How much of an item's description its row shows: "off" (default) marks an
  /// item that has one with a note icon alone; "line" opens it on its own line
  /// under the item's name; "chip" writes it into the note chip beside the
  /// item's other details. Either of the latter two truncates rather than
  /// growing the row — the line has the row's full width and so shows the
  /// most, the chip a share of it and so keeps the row one line tall.
  ///
  /// Off by default because description text on every described item is a
  /// busier list than most people want, and the ones who want it are the ones
  /// who keep short facts there ("1.5%", "fresh") rather than paragraphs.
  String _itemDescriptionDisplay = 'off';
  String get itemDescriptionDisplay => _itemDescriptionDisplay;

  /// Selected list IDs for the All-lists view's per-list filter. Empty means
  /// "all lists". Local-only (not synced) so each device keeps its own focus.
  Set<int> _checklistListFilter = {};
  Set<int> get checklistListFilter => _checklistListFilter;

  /// Keys of the item-row chips the user has hidden (see [ItemChipKind]). Empty
  /// by default, so every chip is visible until the user turns one off. Stored
  /// as a hidden-set — rather than a visible-set — so the default of "show
  /// everything" needs no seeding and survives new chip kinds being added.
  Set<String> _hiddenItemChips = {};
  Set<String> get hiddenItemChips => _hiddenItemChips;
  bool isItemChipVisible(String key) => !_hiddenItemChips.contains(key);

  bool _checklistDoneCollapsed = true;
  bool get checklistDoneCollapsed => _checklistDoneCollapsed;

  /// Progress-card visibility for the synthetic All-lists view. The All-lists
  /// view has no server entity, so its toggle lives here, keyed by sentinel
  /// id 0.
  bool _allListsProgressHeroHidden = false;
  bool get allListsProgressHeroHidden => _allListsProgressHeroHidden;

  /// IDs of real lists whose progress card the user dismissed. The card is a
  /// client-only feature — the server doesn't store its visibility — so the
  /// hidden state is persisted locally and re-applied after each list refresh.
  Set<int> _progressHeroHiddenListIds = {};
  Set<int> get progressHeroHiddenListIds => _progressHeroHiddenListIds;
  bool isListProgressHeroHidden(int id) =>
      _progressHeroHiddenListIds.contains(id);

  /// IDs of inventories whose no-restock-checklist notice the user closed.
  Set<int> _restockNoticeHiddenListIds = {};
  bool isRestockNoticeHidden(int id) =>
      _restockNoticeHiddenListIds.contains(id);

  /// IDs of houses whose trip review opens with its Put away section
  /// unfolded. Items mostly start where they usually go, so the section stays
  /// folded unless the user opened it there last.
  Set<int> _putAwayOpenHouseIds = {};
  bool isPutAwayOpen(int houseId) => _putAwayOpenHouseIds.contains(houseId);

  /// The app version of the most recent onboarding the user finished or
  /// skipped. `null` means the user has never seen any onboarding (treat as
  /// brand new). Compared against [appOnboardingPages] keys to decide which
  /// pages still need to be shown.
  String? _lastSeenOnboardingVersion;
  String? get lastSeenOnboardingVersion => _lastSeenOnboardingVersion;

  /// Names of the page tours still to run, each the first time its page
  /// shows. Filled for a new user, and again by resetting the tour.
  Set<String> _pendingTours = {};
  Set<String> get pendingTours => Set.unmodifiable(_pendingTours);

  /// Order of primary navigation destinations (bottom bar on mobile, rail on
  /// desktop). The first entry is also the section opened by default at
  /// cold start. Always contains every [NavSection] exactly once.
  List<NavSection> _navOrder = List.of(kDefaultNavOrder);
  List<NavSection> get navOrder => List.unmodifiable(_navOrder);

  /// Sections the user has hidden from the primary navigation. Never contains
  /// every section — [setNavSectionEnabled] refuses to hide the last visible
  /// one, so [enabledNavOrder] always yields at least one section.
  Set<NavSection> _navDisabled = {};
  Set<NavSection> get navDisabled => Set.unmodifiable(_navDisabled);
  bool isNavSectionEnabled(NavSection s) => !_navDisabled.contains(s);

  /// [navOrder] with hidden sections removed. This is the order actually shown
  /// in the bottom bar / rail; its first entry is opened at cold start.
  List<NavSection> get enabledNavOrder =>
      List.unmodifiable(_navOrder.where((s) => !_navDisabled.contains(s)));

  /// Last Nextcloud theme color fetched from the server, persisted as
  /// "#RRGGBB". Cached so the app can render with the right accent on a
  /// cold start before (or even without) a successful capabilities call —
  /// covers transient empty `theming` blocks and offline launches.
  String? _themeColorHex;
  String? get themeColorHex => _themeColorHex;

  /// This device's own answer to "tint the app with the Nextcloud theme
  /// color", or null to follow whatever a paired phone publishes. Only a watch
  /// ever leaves it null with something to follow; everywhere else the
  /// resolution below lands on the same `true` it always did.
  bool? _useServerThemeColor;
  bool? get useServerThemeColorPref => _useServerThemeColor;

  /// Whether the app is tinted with the Nextcloud user's theme color: this
  /// device's choice, then the paired phone's, then on.
  bool get useServerThemeColor =>
      _useServerThemeColor ?? _phoneUseServerThemeColor ?? true;

  /// The locale the paired phone says it draws in, and the accent opt-out it
  /// draws under.
  ///
  /// Written only from what a phone publishes, so they are null on the phone
  /// itself and on every watch nobody publishes to — one signed in by QR, or
  /// paired to a build with no Data Layer. Absence carries no information
  /// there: such a watch keeps its own answers rather than being given the
  /// defaults of a phone it has never met.
  String? _phoneLocale;
  String? get phoneLocale => _phoneLocale;

  bool? _phoneUseServerThemeColor;
  bool? get phoneUseServerThemeColor => _phoneUseServerThemeColor;

  /// Cached snapshot of values fetched from the Nextcloud user profile. These
  /// change rarely (user has to change them in Nextcloud), so we seed
  /// [AuthService] from them on cold start and refresh in the background.
  String? _displayName;
  String? get displayName => _displayName;

  String? _serverLanguage;
  String? get serverLanguage => _serverLanguage;

  /// Cached first-day-of-week from the Pantry per-user prefs endpoint.
  /// `null` means we've never fetched it; callers should fall back to a
  /// locale-derived default.
  int? _firstDayOfWeek;
  int? get firstDayOfWeek => _firstDayOfWeek;

  /// Debug-only override: when true, [ServerVersionService.isServerPantryVersion]
  /// treats the server as newer than any version, regardless of what it
  /// reports. Lets us drive every gated UI against a backend that doesn't
  /// ship the feature.
  bool _devForceAllFeatures = false;
  bool get devForceAllFeatures => _devForceAllFeatures;

  /// How often each view silently polls the server in the foreground, in
  /// seconds. 0 disables auto-refresh for that view. Shopping additionally
  /// accepts [shoppingRefreshInherit] to follow the checklist interval.
  int _checklistRefreshSeconds = 30;
  int get checklistRefreshSeconds => _checklistRefreshSeconds;

  int _notesRefreshSeconds = 60;
  int get notesRefreshSeconds => _notesRefreshSeconds;

  int _photosRefreshSeconds = 60;
  int get photosRefreshSeconds => _photosRefreshSeconds;

  int _shoppingRefreshSeconds = shoppingRefreshInherit;
  int get shoppingRefreshSeconds => _shoppingRefreshSeconds;

  /// How often the watch re-reads what it is showing, in seconds. It does not
  /// inherit [checklistRefreshSeconds]: that interval was chosen for a device
  /// on mains power with a phone's battery, and following it would put the
  /// watch's endurance in a pref set on another wrist-less screen.
  int _wearPollSeconds = 60;
  int get wearPollSeconds => _wearPollSeconds;

  /// Whether a turn of the watch's bezel or crown moves between pages instead
  /// of scrolling the page it is on. A turn means one thing at a time, so this
  /// is what the crown steers rather than what it steers first: with it on,
  /// lists scroll by touch alone.
  bool _wearCrownTurnsPages = false;
  bool get wearCrownTurnsPages => _wearCrownTurnsPages;

  /// How long a tap on the watch stays reversible before it is written, in
  /// seconds. It covers every reversible tap the watch offers — a checklist
  /// item and a note's task line alike — because a watch where one surface is
  /// reversible for two seconds and another for five is a watch with two
  /// rules.
  int _wearUndoSeconds = 2;
  int get wearUndoSeconds => _wearUndoSeconds;

  /// The desktop window's frame in logical pixels, as it was last seen
  /// un-maximized. A maximized window keeps reporting the screen's frame, so
  /// storing that would lose the size to restore to on un-maximize — hence
  /// this pairs with [windowMaximized] rather than absorbing it.
  Rect? _windowBounds;
  Rect? get windowBounds => _windowBounds;

  bool _windowMaximized = false;
  bool get windowMaximized => _windowMaximized;

  /// The shopping interval with [shoppingRefreshInherit] resolved to the
  /// current checklist interval, so callers get a concrete seconds value.
  int get shoppingRefreshSecondsResolved =>
      _shoppingRefreshSeconds == shoppingRefreshInherit
      ? _checklistRefreshSeconds
      : _shoppingRefreshSeconds;

  Future<void> load() async {
    // One platform-channel round trip instead of ~17 sequential reads —
    // measurably shaves cold-start time on iOS Keychain / Android Keystore.
    // A store that refuses to decrypt leaves every setting at its default for
    // this run rather than aborting startup; the stored values stay put.
    Map<String, String> all;
    try {
      all = await _storage.readAll();
    } catch (e) {
      debugPrint('[PrefsService] Failed to read stored prefs: $e');
      return;
    }

    final lastHouse = all[_lastHouseKey];
    if (lastHouse != null) _lastHouseId = int.tryParse(lastHouse);

    _syncLastHouse = all[_syncLastHouseKey] == 'true';

    final notif = all[_notificationsEnabledKey];
    if (notif != null) _notificationsEnabled = notif == 'true';

    final poll = all[_pollIntervalMinutesKey];
    if (poll != null) {
      final parsed = int.tryParse(poll);
      if (parsed != null && parsed > 0) _pollIntervalMinutes = parsed;
    }

    final intro = all[_notificationsIntroSeenKey];
    if (intro != null) _notificationsIntroSeen = intro == 'true';

    _unifiedPushEnabled = all[_unifiedPushEnabledKey] == 'true';

    _locale = all[_localeKey];
    _themeMode = all[_themeModeKey];

    final tapAction = all[_defaultItemTapActionKey];
    if (tapAction != null && _isValidTapAction(tapAction)) {
      _defaultItemTapAction = tapAction;
    } else {
      // Migrate the legacy boolean: true → done, false → view.
      final legacyTapRow = all[_checklistTapRowToToggleKey];
      if (legacyTapRow != null) {
        _defaultItemTapAction = legacyTapRow == 'true' ? 'done' : 'view';
        await _storage.write(
          key: _defaultItemTapActionKey,
          value: _defaultItemTapAction,
        );
        await _storage.delete(key: _checklistTapRowToToggleKey);
      }
    }

    final longPressAction = all[_defaultItemLongPressActionKey];
    if (longPressAction != null && _isValidLongPressAction(longPressAction)) {
      _defaultItemLongPressAction = longPressAction;
    }

    // The category-spacing setting was replaced by grouped category headers;
    // drop any stored value as a one-time cleanup.
    if (all.containsKey(_checklistCategorySpacingKey)) {
      await _storage.delete(key: _checklistCategorySpacingKey);
    }

    final reuse = all[_reuseExistingItemsKey];
    if (reuse != null && _isValidReuseExistingItems(reuse)) {
      _reuseExistingItems = reuse;
    }

    final suggestArchived = all[_suggestArchivedItemsKey];
    if (suggestArchived != null) {
      _suggestArchivedItems = suggestArchived == 'true';
    }

    final shopAllStores = all[_shopAllStoresKey];
    if (shopAllStores != null) _shopAllStores = shopAllStores == 'true';

    final fillName = all[_barcodeFillNameKey];
    if (fillName != null) _barcodeFillName = fillName == 'true';

    final fillCategory = all[_barcodeFillCategoryKey];
    if (fillCategory != null) _barcodeFillCategory = fillCategory == 'true';

    final fillImage = all[_barcodeFillImageKey];
    if (fillImage != null) _barcodeFillImage = fillImage == 'true';

    final view = all[_checklistViewKey];
    if (view != null && (view == 'list' || view == 'cards')) {
      _checklistView = view;
    }

    final checkboxPosition = all[_checklistCheckboxPositionKey];
    if (checkboxPosition != null &&
        (checkboxPosition == 'start' || checkboxPosition == 'end')) {
      _checklistCheckboxPosition = checkboxPosition;
    }

    final composeBarPosition = all[_composeBarPositionKey];
    if (composeBarPosition != null &&
        (composeBarPosition == 'top' || composeBarPosition == 'bottom')) {
      _composeBarPosition = composeBarPosition;
    }

    final density = all[_checklistDensityKey];
    if (density != null && _validDensities.contains(density)) {
      _checklistDensity = density;
    }

    final swipeActions = all[_swipeActionsEnabledKey];
    if (swipeActions != null) _swipeActionsEnabled = swipeActions == 'true';
    for (final MapEntry(key: setting, value: choices) in swipeChoices.entries) {
      final stored = all[_swipeActionKey(setting)];
      if (stored != null && choices.contains(stored)) {
        _swipeActions[setting] = stored;
      }
    }
    for (final MapEntry(key: setting, value: choices)
        in gestureChoices.entries) {
      final stored = all[_gestureActionKey(setting)];
      if (stored != null && choices.contains(stored)) {
        _gestureActions[setting] = stored;
      }
    }

    final startShoppingFab = all[_startShoppingFabEnabledKey];
    if (startShoppingFab != null) {
      _startShoppingFabEnabled = startShoppingFab == 'true';
    }

    for (final tab in navButtonTabs) {
      final main = all[_navMainKey(tab)];
      if (main != null && navButtonChoices.contains(main)) _navMain[tab] = main;
      final side = all[_navSideKey(tab)];
      if (side != null && navButtonChoices.contains(side)) _navSide[tab] = side;
    }

    _keepScreenOnWhileShopping = all[_keepScreenOnWhileShoppingKey] == 'true';

    _listFiltersShared = all[_listFiltersSharedKey] == 'true';

    final listMenuStyle = all[_listMenuStyleKey];
    if (listMenuStyle != null && _validListMenuStyles.contains(listMenuStyle)) {
      _listMenuStyle = listMenuStyle;
    }

    final truncateItemNames = all[_truncateItemNamesKey];
    if (truncateItemNames != null) {
      _truncateItemNames = truncateItemNames == 'true';
    }

    final smartItemInput = all[_smartItemInputKey];
    if (smartItemInput != null) _smartItemInput = smartItemInput == 'true';

    final notesCheckedToBottom = all[_notesCheckedToBottomKey];
    if (notesCheckedToBottom != null) {
      _notesCheckedToBottom = notesCheckedToBottom == 'true';
    }

    final descriptionDisplay = all[_itemDescriptionDisplayKey];
    if (descriptionDisplay != null &&
        _validItemDescriptionDisplays.contains(descriptionDisplay)) {
      _itemDescriptionDisplay = descriptionDisplay;
    }

    final listFilter = all[_checklistListFilterKey];
    if (listFilter != null && listFilter.isNotEmpty) {
      _checklistListFilter = listFilter
          .split(',')
          .map(int.tryParse)
          .whereType<int>()
          .toSet();
    }

    final hiddenChips = all[_hiddenItemChipsKey];
    if (hiddenChips != null && hiddenChips.isNotEmpty) {
      _hiddenItemChips = hiddenChips
          .split(',')
          .where((s) => s.isNotEmpty)
          .toSet();
    }

    final doneCollapsed = all[_checklistDoneCollapsedKey];
    if (doneCollapsed != null) {
      _checklistDoneCollapsed = doneCollapsed == 'true';
    }

    final progressHeroHidden = all[_allListsProgressHeroHiddenKey];
    if (progressHeroHidden != null) {
      _allListsProgressHeroHidden = progressHeroHidden == 'true';
    }

    final hiddenHeroIds = all[_progressHeroHiddenListIdsKey];
    if (hiddenHeroIds != null && hiddenHeroIds.isNotEmpty) {
      _progressHeroHiddenListIds = hiddenHeroIds
          .split(',')
          .map(int.tryParse)
          .whereType<int>()
          .toSet();
    }

    final hiddenRestockIds = all[_restockNoticeHiddenListIdsKey];
    if (hiddenRestockIds != null && hiddenRestockIds.isNotEmpty) {
      _restockNoticeHiddenListIds = hiddenRestockIds
          .split(',')
          .map(int.tryParse)
          .whereType<int>()
          .toSet();
    }

    final putAwayOpenIds = all[_putAwayOpenHouseIdsKey];
    if (putAwayOpenIds != null && putAwayOpenIds.isNotEmpty) {
      _putAwayOpenHouseIds = putAwayOpenIds
          .split(',')
          .map(int.tryParse)
          .whereType<int>()
          .toSet();
    }

    _lastSeenOnboardingVersion = all[_lastSeenOnboardingVersionKey];
    final pendingTours = all[_pendingToursKey];
    if (pendingTours != null && pendingTours.isNotEmpty) {
      _pendingTours = pendingTours.split(',').toSet();
    }

    _navOrder = decodeNavOrder(all[_navOrderKey]);
    _navDisabled = decodeNavDisabled(all[_navDisabledKey]);
    // Never leave zero visible sections — guard against a corrupt or stale
    // value that hides everything.
    if (_navOrder.every(_navDisabled.contains)) _navDisabled = {};

    _themeColorHex = all[_themeColorKey];

    _useServerThemeColor = _parseBool(all[_useServerThemeColorKey]);
    _phoneLocale = all[_phoneLocaleKey];
    _phoneUseServerThemeColor = _parseBool(all[_phoneUseServerThemeColorKey]);

    _displayName = all[_displayNameKey];
    _serverLanguage = all[_serverLanguageKey];
    final firstDay = all[_firstDayOfWeekKey];
    if (firstDay != null) _firstDayOfWeek = int.tryParse(firstDay);

    final devForce = all[_devForceAllFeaturesKey];
    if (devForce != null) _devForceAllFeatures = devForce == 'true';

    final checklistRefresh = int.tryParse(
      all[_checklistRefreshSecondsKey] ?? '',
    );
    if (checklistRefresh != null &&
        _validRefreshSeconds.contains(checklistRefresh)) {
      _checklistRefreshSeconds = checklistRefresh;
    }

    final notesRefresh = int.tryParse(all[_notesRefreshSecondsKey] ?? '');
    if (notesRefresh != null && _validRefreshSeconds.contains(notesRefresh)) {
      _notesRefreshSeconds = notesRefresh;
    }

    final photosRefresh = int.tryParse(all[_photosRefreshSecondsKey] ?? '');
    if (photosRefresh != null && _validRefreshSeconds.contains(photosRefresh)) {
      _photosRefreshSeconds = photosRefresh;
    }

    final shoppingRefresh = int.tryParse(all[_shoppingRefreshSecondsKey] ?? '');
    if (shoppingRefresh != null &&
        (shoppingRefresh == shoppingRefreshInherit ||
            _validRefreshSeconds.contains(shoppingRefresh))) {
      _shoppingRefreshSeconds = shoppingRefresh;
    }

    final wearPoll = int.tryParse(all[_wearPollSecondsKey] ?? '');
    if (wearPoll != null && _validRefreshSeconds.contains(wearPoll)) {
      _wearPollSeconds = wearPoll;
    }

    _wearCrownTurnsPages = all[_wearCrownTurnsPagesKey] == 'true';

    final wearUndo = int.tryParse(all[_wearUndoSecondsKey] ?? '');
    if (wearUndo != null && validUndoSeconds.contains(wearUndo)) {
      _wearUndoSeconds = wearUndo;
    }

    _windowBounds = decodeWindowBounds(all[_windowBoundsKey]);
    _windowMaximized = all[_windowMaximizedKey] == 'true';
  }

  Future<void> setLastHouseId(int id) async {
    _lastHouseId = id;
    await _storage.write(key: _lastHouseKey, value: id.toString());
    notifyListeners();
  }

  /// Adopts the account's last-opened house from the server. A device that has
  /// already picked one keeps it unless [syncLastHouse] is on: the local value
  /// is written on every switch, offline included, and the server copy cannot
  /// know about those.
  Future<void> adoptLastHouseId(int id) async {
    if (_lastHouseId != null && !_syncLastHouse) return;
    if (_lastHouseId == id) return;
    await setLastHouseId(id);
  }

  Future<void> setSyncLastHouse(bool value) async {
    if (_syncLastHouse == value) return;
    _syncLastHouse = value;
    await _storage.write(key: _syncLastHouseKey, value: value.toString());
    notifyListeners();
  }

  /// Null for a key that has never been written, which for the appearance
  /// prefs is a state of its own rather than a missing value.
  static bool? _parseBool(String? raw) => switch (raw) {
    'true' => true,
    'false' => false,
    _ => null,
  };

  static bool _isValidTapAction(String value) =>
      value == 'done' || value == 'view' || value == 'edit' || value == 'none';

  static String _swipeActionKey(String setting) => 'swipe_$setting';

  static String _gestureActionKey(String setting) => 'gesture_$setting';

  static bool _isValidLongPressAction(String value) =>
      value == 'menu' ||
      value == 'multiselect' ||
      value == 'done' ||
      value == 'view' ||
      value == 'edit' ||
      value == 'none';

  static bool _isValidReuseExistingItems(String value) =>
      value == 'ask' || value == 'reuse' || value == 'never';

  Future<void> setLastSeenOnboardingVersion(String? version) async {
    _lastSeenOnboardingVersion = version;
    if (version == null) {
      await _storage.delete(key: _lastSeenOnboardingVersionKey);
    } else {
      await _storage.write(key: _lastSeenOnboardingVersionKey, value: version);
    }
    notifyListeners();
  }

  Future<void> setPendingTours(Set<String> tours) async {
    _pendingTours = Set.of(tours);
    if (tours.isEmpty) {
      await _storage.delete(key: _pendingToursKey);
    } else {
      await _storage.write(key: _pendingToursKey, value: tours.join(','));
    }
    notifyListeners();
  }

  Future<void> setDevForceAllFeatures(bool value) async {
    if (_devForceAllFeatures == value) return;
    _devForceAllFeatures = value;
    await _storage.write(key: _devForceAllFeaturesKey, value: value.toString());
    notifyListeners();
  }

  Future<void> clear() async {
    _lastHouseId = null;
    _syncLastHouse = false;
    _notificationsEnabled = true;
    _pollIntervalMinutes = 15;
    _notificationsIntroSeen = false;
    _unifiedPushEnabled = false;
    _locale = null;
    _themeMode = null;
    _defaultItemTapAction = 'view';
    _defaultItemLongPressAction = 'menu';
    _reuseExistingItems = 'ask';
    _suggestArchivedItems = false;
    _shopAllStores = false;
    _barcodeFillName = true;
    _barcodeFillCategory = true;
    _barcodeFillImage = true;
    _checklistView = 'list';
    _checklistCheckboxPosition = 'start';
    _composeBarPosition = 'bottom';
    _checklistDensity = 'normal';
    _swipeActionsEnabled = true;
    _swipeActions.clear();
    _gestureActions.clear();
    _startShoppingFabEnabled = true;
    _navMain.clear();
    _navSide.clear();
    _keepScreenOnWhileShopping = false;
    _listMenuStyle = 'grid';
    _listFiltersShared = false;
    _truncateItemNames = false;
    _smartItemInput = true;
    _notesCheckedToBottom = false;
    _itemDescriptionDisplay = 'off';
    _checklistListFilter = {};
    _hiddenItemChips = {};
    _checklistDoneCollapsed = true;
    _allListsProgressHeroHidden = false;
    _progressHeroHiddenListIds = {};
    _restockNoticeHiddenListIds = {};
    _putAwayOpenHouseIds = {};
    _lastSeenOnboardingVersion = null;
    _pendingTours = {};
    _navOrder = List.of(kDefaultNavOrder);
    _navDisabled = {};
    _themeColorHex = null;
    _useServerThemeColor = null;
    _phoneLocale = null;
    _phoneUseServerThemeColor = null;
    _displayName = null;
    _serverLanguage = null;
    _firstDayOfWeek = null;
    _devForceAllFeatures = false;
    _checklistRefreshSeconds = 30;
    _notesRefreshSeconds = 60;
    _photosRefreshSeconds = 60;
    _shoppingRefreshSeconds = shoppingRefreshInherit;
    _wearPollSeconds = 60;
    _wearCrownTurnsPages = false;
    _wearUndoSeconds = 2;
    final keys = [
      _lastHouseKey,
      _syncLastHouseKey,
      _notificationsEnabledKey,
      _pollIntervalMinutesKey,
      _notificationsIntroSeenKey,
      _unifiedPushEnabledKey,
      _localeKey,
      _themeModeKey,
      _checklistTapRowToToggleKey,
      _defaultItemTapActionKey,
      _defaultItemLongPressActionKey,
      _checklistCategorySpacingKey,
      _reuseExistingItemsKey,
      _suggestArchivedItemsKey,
      _shopAllStoresKey,
      _barcodeFillNameKey,
      _barcodeFillCategoryKey,
      _barcodeFillImageKey,
      _checklistViewKey,
      _checklistCheckboxPositionKey,
      _composeBarPositionKey,
      _checklistDensityKey,
      _swipeActionsEnabledKey,
      for (final setting in swipeChoices.keys) _swipeActionKey(setting),
      for (final setting in gestureChoices.keys) _gestureActionKey(setting),
      _startShoppingFabEnabledKey,
      _keepScreenOnWhileShoppingKey,
      _listMenuStyleKey,
      _listFiltersSharedKey,
      _truncateItemNamesKey,
      _smartItemInputKey,
      _notesCheckedToBottomKey,
      _itemDescriptionDisplayKey,
      _checklistListFilterKey,
      _hiddenItemChipsKey,
      _checklistDoneCollapsedKey,
      _allListsProgressHeroHiddenKey,
      _progressHeroHiddenListIdsKey,
      _restockNoticeHiddenListIdsKey,
      _putAwayOpenHouseIdsKey,
      _lastSeenOnboardingVersionKey,
      _pendingToursKey,
      _navOrderKey,
      _navDisabledKey,
      _themeColorKey,
      _useServerThemeColorKey,
      _phoneLocaleKey,
      _phoneUseServerThemeColorKey,
      _displayNameKey,
      _serverLanguageKey,
      _firstDayOfWeekKey,
      _devForceAllFeaturesKey,
      _checklistRefreshSecondsKey,
      _notesRefreshSecondsKey,
      _photosRefreshSecondsKey,
      _shoppingRefreshSecondsKey,
      _wearPollSecondsKey,
      _wearCrownTurnsPagesKey,
      _wearUndoSecondsKey,
    ];
    final futures = <Future>[];
    for (final key in keys) {
      futures.add(_storage.delete(key: key));
    }
    await Future.wait(futures);
    notifyListeners();
  }
}
