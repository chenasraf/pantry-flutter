// GENERATED FILE, do not edit!
// ignore_for_file: annotate_overrides, non_constant_identifier_names, prefer_single_quotes, unused_element, unused_field, unnecessary_string_interpolations, unnecessary_brace_in_string_interps
import 'package:i18n/i18n.dart' as i18n;

String get _languageCode => 'en';
String _plural(
  int count, {
  String? zero,
  String? one,
  String? two,
  String? few,
  String? many,
  String? other,
}) => i18n.plural(
  count,
  _languageCode,
  zero: zero,
  one: one,
  two: two,
  few: few,
  many: many,
  other: other,
);
String _ordinal(
  int count, {
  String? zero,
  String? one,
  String? two,
  String? few,
  String? many,
  String? other,
}) => i18n.ordinal(
  count,
  _languageCode,
  zero: zero,
  one: one,
  two: two,
  few: few,
  many: many,
  other: other,
);
String _cardinal(
  int count, {
  String? zero,
  String? one,
  String? two,
  String? few,
  String? many,
  String? other,
}) => i18n.cardinal(
  count,
  _languageCode,
  zero: zero,
  one: one,
  two: two,
  few: few,
  many: many,
  other: other,
);

class Messages {
  const Messages();
  String get locale => "en";
  String get languageCode => "en";
  CommonMessages get common => CommonMessages(this);
  LoginMessages get login => LoginMessages(this);
  HomeMessages get home => HomeMessages(this);
  NavMessages get nav => NavMessages(this);
  WidgetMessages get widget => WidgetMessages(this);
  OnboardingMessages get onboarding => OnboardingMessages(this);
  NotificationsIntroMessages get notificationsIntro =>
      NotificationsIntroMessages(this);
  AboutMessages get about => AboutMessages(this);
  SettingsMessages get settings => SettingsMessages(this);
  NotificationsMessages get notifications => NotificationsMessages(this);
  CategoriesMessages get categories => CategoriesMessages(this);
  CustomFieldsMessages get customFields => CustomFieldsMessages(this);
  StoresMessages get stores => StoresMessages(this);
  LabelsMessages get labels => LabelsMessages(this);
  ChecklistsMessages get checklists => ChecklistsMessages(this);
  ListKindsMessages get listKinds => ListKindsMessages(this);
  TemplatesMessages get templates => TemplatesMessages(this);
  StockMessages get stock => StockMessages(this);
  NotesWallMessages get notesWall => NotesWallMessages(this);
  PhotoBoardMessages get photoBoard => PhotoBoardMessages(this);
  ShoppingMessages get shopping => ShoppingMessages(this);
  ShareMessages get share => ShareMessages(this);
  RecurrenceMessages get recurrence => RecurrenceMessages(this);
  SyncMessages get sync => SyncMessages(this);
  MarkdownEditorMessages get markdownEditor => MarkdownEditorMessages(this);
  WearMessages get wear => WearMessages(this);
  WatchMessages get watch => WatchMessages(this);
  WatchTipsMessages get watchTips => WatchTipsMessages(this);
  TourMessages get tour => TourMessages(this);
  ImageActionsMessages get imageActions => ImageActionsMessages(this);
  SharingMessages get sharing => SharingMessages(this);
}

class CommonMessages {
  final Messages _parent;
  const CommonMessages(this._parent);

  /// ```dart
  /// "Show"
  /// ```
  String get scopeFilter => """Show""";

  /// ```dart
  /// "Everything"
  /// ```
  String get scopeEverything => """Everything""";

  /// ```dart
  /// "Global only"
  /// ```
  String get scopeGlobalOnly => """Global only""";

  /// ```dart
  /// "Pantry"
  /// ```
  String get appTitle => """Pantry""";

  /// ```dart
  /// "Add"
  /// ```
  String get add => """Add""";

  /// ```dart
  /// "Cancel"
  /// ```
  String get cancel => """Cancel""";

  /// ```dart
  /// "Delete"
  /// ```
  String get delete => """Delete""";

  /// ```dart
  /// "Save"
  /// ```
  String get save => """Save""";

  /// ```dart
  /// "Retry"
  /// ```
  String get retry => """Retry""";

  /// ```dart
  /// "Refresh"
  /// ```
  String get refresh => """Refresh""";

  /// ```dart
  /// "Logout"
  /// ```
  String get logout => """Logout""";

  /// ```dart
  /// "Loading..."
  /// ```
  String get loading => """Loading...""";

  /// ```dart
  /// "Error"
  /// ```
  String get error => """Error""";

  /// ```dart
  /// "Copy"
  /// ```
  String get copy => """Copy""";

  /// ```dart
  /// "Copied"
  /// ```
  String get copied => """Copied""";

  /// ```dart
  /// "Done"
  /// ```
  String get closeDialog => """Done""";

  /// ```dart
  /// "Dismiss"
  /// ```
  String get dismiss => """Dismiss""";

  /// ```dart
  /// "Remove"
  /// ```
  String get remove => """Remove""";

  /// ```dart
  /// "Nothing matches your search."
  /// ```
  String get noSearchResults => """Nothing matches your search.""";

  /// ```dart
  /// "Select all"
  /// ```
  String get selectAll => """Select all""";

  /// ```dart
  /// "Clear selection"
  /// ```
  String get clearSelection => """Clear selection""";

  /// ```dart
  /// "Select"
  /// ```
  String get select => """Select""";

  /// ```dart
  /// "${_plural(count, one: '1 selected', many: '$count selected')}"
  /// ```
  String selected(int count) =>
      """${_plural(count, one: '1 selected', many: '$count selected')}""";

  /// ```dart
  /// "Search"
  /// ```
  String get search => """Search""";

  /// ```dart
  /// "Clear"
  /// ```
  String get clear => """Clear""";

  /// ```dart
  /// "More"
  /// ```
  String get more => """More""";

  /// ```dart
  /// "Sort"
  /// ```
  String get sort => """Sort""";

  /// ```dart
  /// "You don't have permission to do that"
  /// ```
  String get permissionDenied => """You don't have permission to do that""";

  /// ```dart
  /// "No access"
  /// ```
  String get noAccessTitle => """No access""";

  /// ```dart
  /// "You don't have access to anything in this house yet. An admin can grant you permissions in the Pantry web app."
  /// ```
  String get noAccessBody =>
      """You don't have access to anything in this house yet. An admin can grant you permissions in the Pantry web app.""";

  /// ```dart
  /// "Sign-in expired"
  /// ```
  String get sessionExpiredTitle => """Sign-in expired""";

  /// ```dart
  /// "The server is no longer accepting your sign-in. Your data is still here, and any changes you make wait until you sign in again."
  /// ```
  String get sessionExpiredBody =>
      """The server is no longer accepting your sign-in. Your data is still here, and any changes you make wait until you sign in again.""";

  /// ```dart
  /// "Sign in again"
  /// ```
  String get signInAgain => """Sign in again""";

  /// ```dart
  /// "Server address has moved"
  /// ```
  String get serverMovedTitle => """Server address has moved""";

  /// ```dart
  /// "Your server now answers at ${address}. Changes you make wait here until the app uses the new address."
  /// ```
  String serverMovedBody(String address) =>
      """Your server now answers at ${address}. Changes you make wait here until the app uses the new address.""";

  /// ```dart
  /// "Your server is sending changes to another address, so they can't be saved. They wait here until you sign in again with the server's current address."
  /// ```
  String get serverMovedUnknownBody =>
      """Your server is sending changes to another address, so they can't be saved. They wait here until you sign in again with the server's current address.""";

  /// ```dart
  /// "Use new address"
  /// ```
  String get useNewAddress => """Use new address""";
}

class LoginMessages {
  final Messages _parent;
  const LoginMessages(this._parent);

  /// ```dart
  /// "Connect to your Nextcloud instance"
  /// ```
  String get connectToNextcloud => """Connect to your Nextcloud instance""";

  /// ```dart
  /// "Server URL"
  /// ```
  String get serverUrl => """Server URL""";

  /// ```dart
  /// "cloud.example.com"
  /// ```
  String get serverUrlHint => """cloud.example.com""";

  /// ```dart
  /// "Connect"
  /// ```
  String get connect => """Connect""";

  /// ```dart
  /// """
  /// Waiting for authentication...
  /// Please complete login in your browser.
  /// """
  /// ```
  String get waitingForAuth => """Waiting for authentication...
Please complete login in your browser.""";

  /// ```dart
  /// "Could not connect to server. Please check the URL."
  /// ```
  String get couldNotConnect =>
      """Could not connect to server. Please check the URL.""";

  /// ```dart
  /// "Login failed. Please try again."
  /// ```
  String get loginFailed => """Login failed. Please try again.""";

  /// ```dart
  /// "See details"
  /// ```
  String get seeDetails => """See details""";

  /// ```dart
  /// "Error details"
  /// ```
  String get errorDetailsTitle => """Error details""";

  /// ```dart
  /// "Untrusted certificate"
  /// ```
  String get untrustedCertTitle => """Untrusted certificate""";

  /// ```dart
  /// "${host} is using a certificate that isn't trusted by your device — usually because it's self-signed. Confirm the fingerprint matches the one your server admin gave you before trusting it."
  /// ```
  String untrustedCertBody(String host) =>
      """${host} is using a certificate that isn't trusted by your device — usually because it's self-signed. Confirm the fingerprint matches the one your server admin gave you before trusting it.""";

  /// ```dart
  /// "Only trust this certificate if you recognize the fingerprint. Trusting a certificate from someone you don't expect can let an attacker read your traffic."
  /// ```
  String get untrustedCertWarning =>
      """Only trust this certificate if you recognize the fingerprint. Trusting a certificate from someone you don't expect can let an attacker read your traffic.""";

  /// ```dart
  /// "Trust certificate"
  /// ```
  String get trustCertificate => """Trust certificate""";

  /// ```dart
  /// "SHA-256 fingerprint"
  /// ```
  String get certFingerprint => """SHA-256 fingerprint""";

  /// ```dart
  /// "Subject"
  /// ```
  String get certSubject => """Subject""";

  /// ```dart
  /// "Issuer"
  /// ```
  String get certIssuer => """Issuer""";

  /// ```dart
  /// "Valid"
  /// ```
  String get certValidity => """Valid""";

  /// ```dart
  /// "Sign in with an app password instead"
  /// ```
  String get useAppPassword => """Sign in with an app password instead""";

  /// ```dart
  /// "Sign in with your browser instead"
  /// ```
  String get useBrowserLogin => """Sign in with your browser instead""";

  /// ```dart
  /// "Username"
  /// ```
  String get username => """Username""";

  /// ```dart
  /// "App password"
  /// ```
  String get appPassword => """App password""";

  /// ```dart
  /// "Create an app password in Nextcloud under Settings → Security → Devices & sessions. Use this if the browser login won't open or your server uses a self-signed certificate."
  /// ```
  String get appPasswordHelp =>
      """Create an app password in Nextcloud under Settings → Security → Devices & sessions. Use this if the browser login won't open or your server uses a self-signed certificate.""";

  /// ```dart
  /// "Please enter your username and app password."
  /// ```
  String get appPasswordMissing =>
      """Please enter your username and app password.""";

  /// ```dart
  /// "Sign in"
  /// ```
  String get signIn => """Sign in""";

  /// ```dart
  /// "Couldn't reach the server. Check the address, and your network or VPN connection."
  /// ```
  String get couldNotReachServer =>
      """Couldn't reach the server. Check the address, and your network or VPN connection.""";

  /// ```dart
  /// "The server took too long to respond. Check your network or VPN connection and try again."
  /// ```
  String get connectionTimeout =>
      """The server took too long to respond. Check your network or VPN connection and try again.""";

  /// ```dart
  /// "Signed in, but this device couldn't save your sign-in. Clear Pantry's storage in your device settings, then sign in again."
  /// ```
  String get couldNotSaveSignIn =>
      """Signed in, but this device couldn't save your sign-in. Clear Pantry's storage in your device settings, then sign in again.""";

  /// ```dart
  /// "Couldn't read the server's certificate to verify it. The connection may be unstable, or the server may be unreachable."
  /// ```
  String get certProbeFailed =>
      """Couldn't read the server's certificate to verify it. The connection may be unstable, or the server may be unreachable.""";
}

class HomeMessages {
  final Messages _parent;
  const HomeMessages(this._parent);

  /// ```dart
  /// "No houses yet."
  /// ```
  String get noHouses => """No houses yet.""";

  /// ```dart
  /// "Houses are shared spaces for your household. Create your first house to start adding lists, photos and notes."
  /// ```
  String get noHousesBody =>
      """Houses are shared spaces for your household. Create your first house to start adding lists, photos and notes.""";

  /// ```dart
  /// "Create house"
  /// ```
  String get createHouse => """Create house""";

  /// ```dart
  /// "House name"
  /// ```
  String get houseName => """House name""";

  /// ```dart
  /// "Description (optional)"
  /// ```
  String get houseDescription => """Description (optional)""";

  /// ```dart
  /// "Failed to create house."
  /// ```
  String get createHouseFailed => """Failed to create house.""";

  /// ```dart
  /// "Failed to load houses."
  /// ```
  String get failedToLoadHouses => """Failed to load houses.""";

  /// ```dart
  /// "Pantry is not installed"
  /// ```
  String get serverAppMissingTitle => """Pantry is not installed""";

  /// ```dart
  /// "This app is a client for the Pantry app on Nextcloud. It looks like Pantry isn't installed on your server yet. Ask your administrator to install it from the Nextcloud app store, or install it yourself if you have admin access."
  /// ```
  String get serverAppMissingBody =>
      """This app is a client for the Pantry app on Nextcloud. It looks like Pantry isn't installed on your server yet. Ask your administrator to install it from the Nextcloud app store, or install it yourself if you have admin access.""";

  /// ```dart
  /// "Open Nextcloud apps"
  /// ```
  String get openAppStore => """Open Nextcloud apps""";

  /// ```dart
  /// "Learn more"
  /// ```
  String get learnMore => """Learn more""";
}

class NavMessages {
  final Messages _parent;
  const NavMessages(this._parent);

  /// ```dart
  /// "Checklists"
  /// ```
  String get checklists => """Checklists""";

  /// ```dart
  /// "Checklist"
  /// ```
  String get checklist => """Checklist""";

  /// ```dart
  /// "Lists"
  /// ```
  String get lists => """Lists""";

  /// ```dart
  /// "List"
  /// ```
  String get list => """List""";

  /// ```dart
  /// "Photo Board"
  /// ```
  String get photoBoard => """Photo Board""";

  /// ```dart
  /// "Notes Wall"
  /// ```
  String get notesWall => """Notes Wall""";
}

class WidgetMessages {
  final Messages _parent;
  const WidgetMessages(this._parent);

  /// ```dart
  /// "Choose lists"
  /// ```
  String get chooseListsTitle => """Choose lists""";

  /// ```dart
  /// "Pick which lists this widget shows."
  /// ```
  String get chooseListsSubtitle => """Pick which lists this widget shows.""";

  /// ```dart
  /// "Choose a list"
  /// ```
  String get chooseListTitle => """Choose a list""";

  /// ```dart
  /// "Pick the list this widget shows."
  /// ```
  String get chooseListSubtitle => """Pick the list this widget shows.""";

  /// ```dart
  /// "No lists available."
  /// ```
  String get noLists => """No lists available.""";

  /// ```dart
  /// "Hide checkboxes"
  /// ```
  String get hideCheckbox => """Hide checkboxes""";

  /// ```dart
  /// "Tap an item to check it off. Tap where the checkbox was to open the item."
  /// ```
  String get hideCheckboxBody =>
      """Tap an item to check it off. Tap where the checkbox was to open the item.""";
}

class OnboardingMessages {
  final Messages _parent;
  const OnboardingMessages(this._parent);

  /// ```dart
  /// "Next"
  /// ```
  String get next => """Next""";

  /// ```dart
  /// "Back"
  /// ```
  String get back => """Back""";

  /// ```dart
  /// "Skip"
  /// ```
  String get skip => """Skip""";

  /// ```dart
  /// "Get started"
  /// ```
  String get done => """Get started""";

  /// ```dart
  /// "Step ${current} of ${total}"
  /// ```
  String stepLabel(int current, int total) => """Step ${current} of ${total}""";

  /// ```dart
  /// "What's new"
  /// ```
  String get welcomeUpdateTitle => """What's new""";

  /// ```dart
  /// "Checklists got a fresh look"
  /// ```
  String get checklistsRedesignTitle => """Checklists got a fresh look""";

  /// ```dart
  /// "The checklist page has been rebuilt from the ground up — a cleaner layout, faster way to add items, and quick actions on every row. The next few pages walk through what's new."
  /// ```
  String get checklistsRedesignBody =>
      """The checklist page has been rebuilt from the ground up — a cleaner layout, faster way to add items, and quick actions on every row. The next few pages walk through what's new.""";

  /// ```dart
  /// "Switch lists from the top"
  /// ```
  String get checklistSelectorTitle => """Switch lists from the top""";

  /// ```dart
  /// "Tap the list name or its icon at the top of the screen to switch between lists or create a new one."
  /// ```
  String get checklistSelectorBody =>
      """Tap the list name or its icon at the top of the screen to switch between lists or create a new one.""";

  /// ```dart
  /// "Tap to switch lists"
  /// ```
  String get checklistSelectorHint => """Tap to switch lists""";

  /// ```dart
  /// "Groceries"
  /// ```
  String get mockListGroceries => """Groceries""";

  /// ```dart
  /// "Hardware store"
  /// ```
  String get mockListHardware => """Hardware store""";

  /// ```dart
  /// "Weekend trip"
  /// ```
  String get mockListWeekend => """Weekend trip""";

  /// ```dart
  /// "${count} items"
  /// ```
  String mockItemCountSummary(int count) => """${count} items""";

  /// ```dart
  /// "New list"
  /// ```
  String get newListLabel => """New list""";

  /// ```dart
  /// "Swipe for quick actions"
  /// ```
  String get swipeActionsTitle => """Swipe for quick actions""";

  /// ```dart
  /// "Swipe an item right to check it off, or left to remove or archive it. Swipe all the way across to do it in one go, with Undo right there if you didn't mean it."
  /// ```
  String get swipeActionsBody =>
      """Swipe an item right to check it off, or left to remove or archive it. Swipe all the way across to do it in one go, with Undo right there if you didn't mean it.""";

  /// ```dart
  /// "Swipe left"
  /// ```
  String get swipeActionsHint => """Swipe left""";

  /// ```dart
  /// "Swipe right"
  /// ```
  String get swipeActionsHintBack => """Swipe right""";

  /// ```dart
  /// "Swipe all the way"
  /// ```
  String get swipeActionsHintFull => """Swipe all the way""";

  /// ```dart
  /// "Everything in one menu"
  /// ```
  String get contextMenuTitle => """Everything in one menu""";

  /// ```dart
  /// "Long-press an item, list, note or photo to see everything you can do with it. With a mouse, right-click it instead."
  /// ```
  String get contextMenuBody =>
      """Long-press an item, list, note or photo to see everything you can do with it. With a mouse, right-click it instead.""";

  /// ```dart
  /// "Long-press"
  /// ```
  String get contextMenuHintTouch => """Long-press""";

  /// ```dart
  /// "A faster way to add items"
  /// ```
  String get addItemsTitle => """A faster way to add items""";

  /// ```dart
  /// "Tap the field at the bottom to type a new item, then tag it with a category, quantity, recurrence, or photo using the chips above."
  /// ```
  String get addItemsBody =>
      """Tap the field at the bottom to type a new item, then tag it with a category, quantity, recurrence, or photo using the chips above.""";

  /// ```dart
  /// "Groceries"
  /// ```
  String get mockComposeListName => """Groceries""";

  /// ```dart
  /// "Hide the progress card"
  /// ```
  String get progressHeroTitle => """Hide the progress card""";

  /// ```dart
  /// "Don't need the progress ring at the top? Swipe it away."
  /// ```
  String get progressHeroBody =>
      """Don't need the progress ring at the top? Swipe it away.""";

  /// ```dart
  /// "Bring it back anytime from the list menu → ${toggle}."
  /// ```
  String progressHeroBringBack(String toggle) =>
      """Bring it back anytime from the list menu → ${toggle}.""";

  /// ```dart
  /// "Swipe to dismiss"
  /// ```
  String get progressHeroHint => """Swipe to dismiss""";

  /// ```dart
  /// "Hide the progress card"
  /// ```
  String get progressHeroDismissTitle => """Hide the progress card""";

  /// ```dart
  /// "Don't need the progress ring at the top? Click the X on the card to hide it."
  /// ```
  String get progressHeroDismissBody =>
      """Don't need the progress ring at the top? Click the X on the card to hide it.""";

  /// ```dart
  /// "Choose lists for your widget"
  /// ```
  String get widgetListsTitle => """Choose lists for your widget""";

  /// ```dart
  /// "Add the Pantry widget to your home screen to see how many items are left on each list at a glance — no need to open the app."
  /// ```
  String get widgetListsBody =>
      """Add the Pantry widget to your home screen to see how many items are left on each list at a glance — no need to open the app.""";

  /// ```dart
  /// "Adding a widget lets you pick its lists right away. Tap ${action} on a widget to change them later, and add as many widgets as you like — each with its own lists."
  /// ```
  String widgetListsHow(String action) =>
      """Adding a widget lets you pick its lists right away. Tap ${action} on a widget to change them later, and add as many widgets as you like — each with its own lists.""";

  /// ```dart
  /// "Choose lists"
  /// ```
  String get widgetListsActionLabel => """Choose lists""";

  /// ```dart
  /// "Pantry"
  /// ```
  String get widgetListsWidgetTitle => """Pantry""";

  /// ```dart
  /// "${_plural(count, one: '1 left', many: '${count} left')}"
  /// ```
  String widgetListsWidgetItemsLeft(int count) =>
      """${_plural(count, one: '1 left', many: '${count} left')}""";

  /// ```dart
  /// "All done"
  /// ```
  String get widgetListsWidgetEmpty => """All done""";

  /// ```dart
  /// "Keep important notes on top"
  /// ```
  String get pinnedNotesTitle => """Keep important notes on top""";

  /// ```dart
  /// "Pin a note from its menu — long-press or right-click it — to lock it to the top of your Notes Wall, so it stays visible above newer notes."
  /// ```
  String get pinnedNotesBody =>
      """Pin a note from its menu — long-press or right-click it — to lock it to the top of your Notes Wall, so it stays visible above newer notes.""";

  /// ```dart
  /// "Wi-Fi password"
  /// ```
  String get mockPinnedNoteTitle => """Wi-Fi password""";

  /// ```dart
  /// """
  /// Network: Home
  /// Password: pantry-rocks
  /// """
  /// ```
  String get mockPinnedNoteContent => """Network: Home
Password: pantry-rocks""";

  /// ```dart
  /// "Tomatoes"
  /// ```
  String get mockItemName => """Tomatoes""";

  /// ```dart
  /// "x2"
  /// ```
  String get mockItemQuantity => """x2""";

  /// ```dart
  /// "Produce"
  /// ```
  String get mockItemCategory => """Produce""";

  /// ```dart
  /// "Light bulbs"
  /// ```
  String get mockHardwareItemName => """Light bulbs""";

  /// ```dart
  /// "Milk"
  /// ```
  String get mockBulkItemThird => """Milk""";

  /// ```dart
  /// "Bread"
  /// ```
  String get mockBulkItemFourth => """Bread""";

  /// ```dart
  /// "Everything in one view"
  /// ```
  String get allListsTitle => """Everything in one view""";

  /// ```dart
  /// "Open the All lists view from the list switcher to see items from every list together. When you add an item from here, the form asks which list to put it in — pick it from the List chip."
  /// ```
  String get allListsBody =>
      """Open the All lists view from the list switcher to see items from every list together. When you add an item from here, the form asks which list to put it in — pick it from the List chip.""";

  /// ```dart
  /// "Add many items at once"
  /// ```
  String get bulkAddTitle => """Add many items at once""";

  /// ```dart
  /// "Flip on the Multiple toggle and the input grows into a multi-line box — every line becomes its own item. Handy when you're pasting a list or jotting down a whole grocery run."
  /// ```
  String get bulkAddBody =>
      """Flip on the Multiple toggle and the input grows into a multi-line box — every line becomes its own item. Handy when you're pasting a list or jotting down a whole grocery run.""";

  /// ```dart
  /// "Act on many items at once"
  /// ```
  String get bulkSelectTitle => """Act on many items at once""";

  /// ```dart
  /// "Pick Select from an item's menu — or Select items in the list menu — to start selecting, then move, copy, set a category, or delete everything you picked in one go."
  /// ```
  String get bulkSelectBody =>
      """Pick Select from an item's menu — or Select items in the list menu — to start selecting, then move, copy, set a category, or delete everything you picked in one go.""";

  /// ```dart
  /// "Scan a barcode to add items"
  /// ```
  String get barcodeScanTitle => """Scan a barcode to add items""";

  /// ```dart
  /// "Tap the scan button in the add bar and point your camera at a product's barcode. Pantry looks up the name, category and photo and fills them in for you — or type the number by hand. The first scan of a product does the lookup; after that it's instant for everyone in your house."
  /// ```
  String get barcodeScanBody =>
      """Tap the scan button in the add bar and point your camera at a product's barcode. Pantry looks up the name, category and photo and fills them in for you — or type the number by hand. The first scan of a product does the lookup; after that it's instant for everyone in your house.""";

  /// ```dart
  /// "Coca-Cola Zero"
  /// ```
  String get barcodeScanMockName => """Coca-Cola Zero""";

  /// ```dart
  /// "Beverages"
  /// ```
  String get barcodeScanMockCategory => """Beverages""";

  /// ```dart
  /// "Add prices to your items"
  /// ```
  String get priceTitle => """Add prices to your items""";

  /// ```dart
  /// "Give any item a price — a single amount or a range — in your currency of choice. It shows as a chip on the item, and you can filter your list by price to keep a shop on budget."
  /// ```
  String get priceBody =>
      """Give any item a price — a single amount or a range — in your currency of choice. It shows as a chip on the item, and you can filter your list by price to keep a shop on budget.""";

  /// ```dart
  /// "Olive oil"
  /// ```
  String get priceMockName => """Olive oil""";

  /// ```dart
  /// "Shop store by store"
  /// ```
  String get shoppingIntroTitle => """Shop store by store""";

  /// ```dart
  /// "Start a shopping trip over your lists, walk each store in order, and check items off as you go — with a running price total."
  /// ```
  String get shoppingIntroBody =>
      """Start a shopping trip over your lists, walk each store in order, and check items off as you go — with a running price total.""";

  /// ```dart
  /// "Supermarket"
  /// ```
  String get shoppingMockStoreActive => """Supermarket""";

  /// ```dart
  /// "Pharmacy"
  /// ```
  String get shoppingMockStoreNext => """Pharmacy""";

  /// ```dart
  /// "Categories, per list"
  /// ```
  String get categoryScopeTitle => """Categories, per list""";

  /// ```dart
  /// "Keep a category on a single list, or make it global so it shows up on every list. New categories stay global unless you pick a list."
  /// ```
  String get categoryScopeBody =>
      """Keep a category on a single list, or make it global so it shows up on every list. New categories stay global unless you pick a list.""";

  /// ```dart
  /// "Shows on every list"
  /// ```
  String get categoryScopeGlobalCaption => """Shows on every list""";

  /// ```dart
  /// "Shows on this list only"
  /// ```
  String get categoryScopeScopedCaption => """Shows on this list only""";

  /// ```dart
  /// "Fields of your own"
  /// ```
  String get customFieldsTitle => """Fields of your own""";

  /// ```dart
  /// "Track the details that matter to you — an expiry date, an aisle, a size. Set a field up once for the whole house or for a single list, and it shows on every item."
  /// ```
  String get customFieldsBody =>
      """Track the details that matter to you — an expiry date, an aisle, a size. Set a field up once for the whole house or for a single list, and it shows on every item.""";

  /// ```dart
  /// "Expiry"
  /// ```
  String get customFieldsMockExpiry => """Expiry""";

  /// ```dart
  /// "12 Sep"
  /// ```
  String get customFieldsMockExpiryValue => """12 Sep""";

  /// ```dart
  /// "Aisle"
  /// ```
  String get customFieldsMockAisle => """Aisle""";

  /// ```dart
  /// "Dairy"
  /// ```
  String get customFieldsMockAisleValue => """Dairy""";

  /// ```dart
  /// "Pick the type that fits what you're tracking."
  /// ```
  String get customFieldsTypesCaption =>
      """Pick the type that fits what you're tracking.""";

  /// ```dart
  /// "* Requires Pantry for Nextcloud v${version}+"
  /// ```
  String serverRequirementNote(String version) =>
      """* Requires Pantry for Nextcloud v${version}+""";

  /// ```dart
  /// "Pantry on your wrist"
  /// ```
  String get watchTitle => """Pantry on your wrist""";

  /// ```dart
  /// "There's a Wear OS app. Your lists, notes and photo board on the watch, working with no signal at all — and shopping trips you can walk with the phone in your pocket."
  /// ```
  String get watchBody =>
      """There's a Wear OS app. Your lists, notes and photo board on the watch, working with no signal at all — and shopping trips you can walk with the phone in your pocket.""";

  /// ```dart
  /// "Open Pantry on your watch and it signs in from this phone. Tips for using it live in ${settings} → ${watch}."
  /// ```
  String watchHowTo(String settings, String watch) =>
      """Open Pantry on your watch and it signs in from this phone. Tips for using it live in ${settings} → ${watch}.""";

  /// ```dart
  /// "Shop a trip together"
  /// ```
  String get joinTripTitle => """Shop a trip together""";

  /// ```dart
  /// "When someone in your house is out shopping, a banner offers you their trip instead of a second one of your own. You walk it together — whatever one of you ticks off is gone for the other."
  /// ```
  String get joinTripBody =>
      """When someone in your house is out shopping, a banner offers you their trip instead of a second one of your own. You walk it together — whatever one of you ticks off is gone for the other.""";

  /// ```dart
  /// "Dana"
  /// ```
  String get joinTripMockHousemate => """Dana""";

  /// ```dart
  /// "Already shopping? Joining saves your own trip to your history first. Step out of a trip you joined and it keeps running for everyone still in it."
  /// ```
  String get joinTripHow =>
      """Already shopping? Joining saves your own trip to your history first. Step out of a trip you joined and it keeps running for everyone still in it.""";

  /// ```dart
  /// "Know what's in the cupboard"
  /// ```
  String get inventoryTitle => """Know what's in the cupboard""";

  /// ```dart
  /// "Inventories track how much of each thing you have and when it goes off. Step amounts down as you use them, and Pantry flags what runs low or is about to expire."
  /// ```
  String get inventoryBody =>
      """Inventories track how much of each thing you have and when it goes off. Step amounts down as you use them, and Pantry flags what runs low or is about to expire.""";

  /// ```dart
  /// "Give an inventory a restock checklist in its settings, and anything low or expiring is put on it for you. Tick it off at the shop and the inventory fills back up."
  /// ```
  String get inventoryHow =>
      """Give an inventory a restock checklist in its settings, and anything low or expiring is put on it for you. Tick it off at the shop and the inventory fills back up.""";

  /// ```dart
  /// "Eggs"
  /// ```
  String get inventoryMockEggs => """Eggs""";

  /// ```dart
  /// "Milk"
  /// ```
  String get inventoryMockMilk => """Milk""";

  /// ```dart
  /// "Flour"
  /// ```
  String get inventoryMockFlour => """Flour""";

  /// ```dart
  /// "Templates for what you always buy"
  /// ```
  String get templateTitle => """Templates for what you always buy""";

  /// ```dart
  /// "Keep the items you add again and again in a template. Attach it to a list, and typing there suggests its items, details and all."
  /// ```
  String get templateBody =>
      """Keep the items you add again and again in a template. Attach it to a list, and typing there suggests its items, details and all.""";

  /// ```dart
  /// "To copy a whole template in at once, open its menu in the list switcher and pick ${apply}."
  /// ```
  String templateHow(String apply) =>
      """To copy a whole template in at once, open its menu in the list switcher and pick ${apply}.""";

  /// ```dart
  /// "Weekly shop"
  /// ```
  String get templateMockName => """Weekly shop""";

  /// ```dart
  /// "Mi"
  /// ```
  String get templateMockTyped => """Mi""";

  /// ```dart
  /// "Milk"
  /// ```
  String get templateMockFirst => """Milk""";

  /// ```dart
  /// "Mince"
  /// ```
  String get templateMockSecond => """Mince""";

  /// ```dart
  /// "Type it the way you'd say it"
  /// ```
  String get smartInputTitle => """Type it the way you'd say it""";

  /// ```dart
  /// "Write "2 L milk" and Pantry fills in the amount, then suggests a category from what your household picked for that item before. Anything you type or pick yourself always wins."
  /// ```
  String get smartInputBody =>
      """Write "2 L milk" and Pantry fills in the amount, then suggests a category from what your household picked for that item before. Anything you type or pick yourself always wins.""";

  /// ```dart
  /// "Drop a guess you don't want with its ✕. To stop the guessing altogether, turn off ${toggle} in ${settings} → ${section} → ${page}."
  /// ```
  String smartInputHow(
    String settings,
    String section,
    String page,
    String toggle,
  ) =>
      """Drop a guess you don't want with its ✕. To stop the guessing altogether, turn off ${toggle} in ${settings} → ${section} → ${page}.""";

  /// ```dart
  /// "2 L milk"
  /// ```
  String get smartInputMockTyped => """2 L milk""";

  /// ```dart
  /// "milk"
  /// ```
  String get smartInputMockName => """milk""";

  /// ```dart
  /// "2 L"
  /// ```
  String get smartInputMockAmount => """2 L""";

  /// ```dart
  /// "Dairy"
  /// ```
  String get smartInputMockCategory => """Dairy""";

  /// ```dart
  /// "* Category suggestions require Pantry for Nextcloud v${version}+"
  /// ```
  String smartInputMemoryNote(String version) =>
      """* Category suggestions require Pantry for Nextcloud v${version}+""";
  DevOnboardingMessages get dev => DevOnboardingMessages(this);
}

class DevOnboardingMessages {
  final OnboardingMessages _parent;
  const DevOnboardingMessages(this._parent);

  /// ```dart
  /// "Show onboarding"
  /// ```
  String get showOnboarding => """Show onboarding""";

  /// ```dart
  /// "Preview what's new"
  /// ```
  String get pickLastSeenTitle => """Preview what's new""";

  /// ```dart
  /// "Pick a platform and the version to preview: you get the What's new and tours someone updating to it gets there."
  /// ```
  String get pickLastSeenBody =>
      """Pick a platform and the version to preview: you get the What's new and tours someone updating to it gets there.""";

  /// ```dart
  /// "Never seen (new user)"
  /// ```
  String get neverSeen => """Never seen (new user)""";

  /// ```dart
  /// "Android"
  /// ```
  String get platformAndroid => """Android""";

  /// ```dart
  /// "iPhone"
  /// ```
  String get platformIphone => """iPhone""";

  /// ```dart
  /// "Desktop"
  /// ```
  String get platformDesktop => """Desktop""";

  /// ```dart
  /// "The full tour"
  /// ```
  String get previewNewUser => """The full tour""";

  /// ```dart
  /// "No pages"
  /// ```
  String get previewNoPages => """No pages""";

  /// ```dart
  /// "${_plural(count, one: '1 page', many: '$count pages')}"
  /// ```
  String previewPages(int count) =>
      """${_plural(count, one: '1 page', many: '$count pages')}""";

  /// ```dart
  /// "${_plural(count, one: '1 tour', many: '$count tours')}"
  /// ```
  String previewTours(int count) =>
      """${_plural(count, one: '1 tour', many: '$count tours')}""";

  /// ```dart
  /// "Force-enable all features"
  /// ```
  String get forceAllFeatures => """Force-enable all features""";

  /// ```dart
  /// "Send test notification"
  /// ```
  String get sendTestNotification => """Send test notification""";

  /// ```dart
  /// "Pretend to use touch"
  /// ```
  String get pretendTouch => """Pretend to use touch""";
}

class NotificationsIntroMessages {
  final Messages _parent;
  const NotificationsIntroMessages(this._parent);

  /// ```dart
  /// "Stay in the loop"
  /// ```
  String get title => """Stay in the loop""";

  /// ```dart
  /// "Pantry can notify you when household members add items to lists, upload photos, or leave notes. Notifications are fetched from your own Nextcloud server — nothing goes through Google or third parties."
  /// ```
  String get body =>
      """Pantry can notify you when household members add items to lists, upload photos, or leave notes. Notifications are fetched from your own Nextcloud server — nothing goes through Google or third parties.""";

  /// ```dart
  /// "Household activity alerts"
  /// ```
  String get bullet1 => """Household activity alerts""";

  /// ```dart
  /// "Fetched directly from your server"
  /// ```
  String get bullet2 => """Fetched directly from your server""";

  /// ```dart
  /// "Works even when the app is closed"
  /// ```
  String get bullet3 => """Works even when the app is closed""";

  /// ```dart
  /// "Enable notifications"
  /// ```
  String get enableButton => """Enable notifications""";

  /// ```dart
  /// "Not now"
  /// ```
  String get skipButton => """Not now""";

  /// ```dart
  /// "Permission denied"
  /// ```
  String get permissionDeniedTitle => """Permission denied""";

  /// ```dart
  /// "You can enable notifications later in App Settings. If your device blocks them, you'll need to allow them in system settings first."
  /// ```
  String get permissionDeniedBody =>
      """You can enable notifications later in App Settings. If your device blocks them, you'll need to allow them in system settings first.""";

  /// ```dart
  /// "OK"
  /// ```
  String get ok => """OK""";
}

class AboutMessages {
  final Messages _parent;
  const AboutMessages(this._parent);

  /// ```dart
  /// "About"
  /// ```
  String get title => """About""";

  /// ```dart
  /// "Developer"
  /// ```
  String get developer => """Developer""";

  /// ```dart
  /// "Documentation"
  /// ```
  String get documentation => """Documentation""";

  /// ```dart
  /// "Take the tour"
  /// ```
  String get tour => """Take the tour""";

  /// ```dart
  /// "This takes you back to your lists and starts the tour there. The other tips, such as those for inventories and shopping trips, show again as you come across them."
  /// ```
  String get tourConfirmBody =>
      """This takes you back to your lists and starts the tour there. The other tips, such as those for inventories and shopping trips, show again as you come across them.""";

  /// ```dart
  /// "Start the tour"
  /// ```
  String get tourConfirmStart => """Start the tour""";

  /// ```dart
  /// "What's new"
  /// ```
  String get whatsNew => """What's new""";

  /// ```dart
  /// "Source code"
  /// ```
  String get repository => """Source code""";

  /// ```dart
  /// "Nextcloud app"
  /// ```
  String get nextcloudApp => """Nextcloud app""";

  /// ```dart
  /// "Privacy policy"
  /// ```
  String get privacyPolicy => """Privacy policy""";

  /// ```dart
  /// "Feedback & issues"
  /// ```
  String get feedback => """Feedback & issues""";

  /// ```dart
  /// "Nextcloud server"
  /// ```
  String get serverVersion => """Nextcloud server""";

  /// ```dart
  /// "Pantry on server"
  /// ```
  String get pantryServerVersion => """Pantry on server""";

  /// ```dart
  /// "Unknown"
  /// ```
  String get versionUnknown => """Unknown""";

  /// ```dart
  /// "Buy me a Coffee"
  /// ```
  String get buyMeACoffee => """Buy me a Coffee""";
}

class SettingsMessages {
  final Messages _parent;
  const SettingsMessages(this._parent);

  /// ```dart
  /// "App Settings"
  /// ```
  String get title => """App Settings""";

  /// ```dart
  /// "Search settings"
  /// ```
  String get searchHint => """Search settings""";

  /// ```dart
  /// "No settings match your search."
  /// ```
  String get searchEmpty => """No settings match your search.""";

  /// ```dart
  /// "General"
  /// ```
  String get generalSection => """General""";

  /// ```dart
  /// "Language, theme and colors"
  /// ```
  String get generalSectionBody => """Language, theme and colors""";

  /// ```dart
  /// "Interface"
  /// ```
  String get interfaceSection => """Interface""";

  /// ```dart
  /// "Navigation, lists, notes and photos"
  /// ```
  String get interfaceSectionBody => """Navigation, lists, notes and photos""";

  /// ```dart
  /// "House"
  /// ```
  String get houseSection => """House""";

  /// ```dart
  /// "Name, times, trash, categories, stores and more"
  /// ```
  String get houseSectionBody =>
      """Name, times, trash, categories, stores and more""";

  /// ```dart
  /// "Shared by everyone in ${house}."
  /// ```
  String houseBody(String house) => """Shared by everyone in ${house}.""";

  /// ```dart
  /// "Categories"
  /// ```
  String get houseCategories => """Categories""";

  /// ```dart
  /// "Group items and set the order you shop them in"
  /// ```
  String get houseCategoriesBody =>
      """Group items and set the order you shop them in""";

  /// ```dart
  /// "Labels"
  /// ```
  String get houseLabels => """Labels""";

  /// ```dart
  /// "Tag items across your lists"
  /// ```
  String get houseLabelsBody => """Tag items across your lists""";

  /// ```dart
  /// "Custom fields"
  /// ```
  String get houseCustomFields => """Custom fields""";

  /// ```dart
  /// "Extra details to keep on items"
  /// ```
  String get houseCustomFieldsBody => """Extra details to keep on items""";

  /// ```dart
  /// "Stores"
  /// ```
  String get houseStores => """Stores""";

  /// ```dart
  /// "Where you shop and what you buy there"
  /// ```
  String get houseStoresBody => """Where you shop and what you buy there""";

  /// ```dart
  /// "Shopping reminders"
  /// ```
  String get houseReminders => """Shopping reminders""";

  /// ```dart
  /// "What to remember when a trip starts"
  /// ```
  String get houseRemindersBody => """What to remember when a trip starts""";

  /// ```dart
  /// "General"
  /// ```
  String get houseGeneral => """General""";

  /// ```dart
  /// "Only the house's admins can change these."
  /// ```
  String get houseAdminOnly => """Only the house's admins can change these.""";

  /// ```dart
  /// "Description"
  /// ```
  String get houseDescriptionTitle => """Description""";

  /// ```dart
  /// "No description"
  /// ```
  String get houseNoDescription => """No description""";

  /// ```dart
  /// "Times"
  /// ```
  String get houseTimes => """Times""";

  /// ```dart
  /// "Timezone"
  /// ```
  String get houseTimezone => """Timezone""";

  /// ```dart
  /// "The reopen and reminder times, and when each day starts, follow this timezone."
  /// ```
  String get houseTimezoneBody =>
      """The reopen and reminder times, and when each day starts, follow this timezone.""";

  /// ```dart
  /// "Search timezones"
  /// ```
  String get houseTimezoneSearch => """Search timezones""";

  /// ```dart
  /// "Repeating items reopen"
  /// ```
  String get houseRecurrenceTime => """Repeating items reopen""";

  /// ```dart
  /// "Repeating items become due again around this time, in the house timezone."
  /// ```
  String get houseRecurrenceTimeBody =>
      """Repeating items become due again around this time, in the house timezone.""";

  /// ```dart
  /// "Repeating items become due again around this time, in the server's timezone."
  /// ```
  String get houseRecurrenceTimeBodyServer =>
      """Repeating items become due again around this time, in the server's timezone.""";

  /// ```dart
  /// "Date reminders"
  /// ```
  String get houseFieldReminderTime => """Date reminders""";

  /// ```dart
  /// "Reminders for date fields are sent around this time, in the house timezone."
  /// ```
  String get houseFieldReminderTimeBody =>
      """Reminders for date fields are sent around this time, in the house timezone.""";

  /// ```dart
  /// "Reminders for date fields are sent around this time, in the server's timezone."
  /// ```
  String get houseFieldReminderTimeBodyServer =>
      """Reminders for date fields are sent around this time, in the server's timezone.""";

  /// ```dart
  /// "Trash"
  /// ```
  String get houseTrash => """Trash""";

  /// ```dart
  /// "Keep in the trash"
  /// ```
  String get houseTrashRetention => """Keep in the trash""";

  /// ```dart
  /// "How long deleted lists, items, notes and photos stay in the trash before they're gone for good."
  /// ```
  String get houseTrashRetentionBody =>
      """How long deleted lists, items, notes and photos stay in the trash before they're gone for good.""";

  /// ```dart
  /// "${_plural(count, one: '1 day', many: '$count days')}"
  /// ```
  String houseTrashRetentionDays(int count) =>
      """${_plural(count, one: '1 day', many: '$count days')}""";

  /// ```dart
  /// "Until removed"
  /// ```
  String get houseTrashRetentionForever => """Until removed""";

  /// ```dart
  /// "Days"
  /// ```
  String get houseTrashRetentionLabel => """Days""";

  /// ```dart
  /// "0 keeps them until you remove them."
  /// ```
  String get houseTrashRetentionHint =>
      """0 keeps them until you remove them.""";

  /// ```dart
  /// "Enter a whole number from 0 to 3650."
  /// ```
  String get houseTrashRetentionInvalid =>
      """Enter a whole number from 0 to 3650.""";

  /// ```dart
  /// "Couldn't save the house settings."
  /// ```
  String get houseSaveFailed => """Couldn't save the house settings.""";

  /// ```dart
  /// "Navigation"
  /// ```
  String get interfaceNavigationSection => """Navigation""";

  /// ```dart
  /// "Lists"
  /// ```
  String get interfaceListsSection => """Lists""";

  /// ```dart
  /// "Item actions"
  /// ```
  String get interfaceItemActionsSection => """Item actions""";

  /// ```dart
  /// "Adding items"
  /// ```
  String get interfaceAddingSection => """Adding items""";

  /// ```dart
  /// "Notes"
  /// ```
  String get interfaceNotesSection => """Notes""";

  /// ```dart
  /// "Photos"
  /// ```
  String get interfacePhotosSection => """Photos""";

  /// ```dart
  /// "Navigation & menus"
  /// ```
  String get interfaceNavigationPage => """Navigation & menus""";

  /// ```dart
  /// "Tab order, bottom buttons and menu style"
  /// ```
  String get interfaceNavigationPageBody =>
      """Tab order, bottom buttons and menu style""";

  /// ```dart
  /// "Item rows, tapping, swiping and adding items"
  /// ```
  String get interfaceListsPageBody =>
      """Item rows, tapping, swiping and adding items""";

  /// ```dart
  /// "Order, tapping and long-pressing"
  /// ```
  String get interfaceNotesPageBody => """Order, tapping and long-pressing""";

  /// ```dart
  /// "Tapping and long-pressing"
  /// ```
  String get interfacePhotosPageBody => """Tapping and long-pressing""";

  /// ```dart
  /// "Device"
  /// ```
  String get interfaceDevicePage => """Device""";

  /// ```dart
  /// "Keeping the screen on"
  /// ```
  String get interfaceDevicePageBody => """Keeping the screen on""";

  /// ```dart
  /// "Display"
  /// ```
  String get interfaceDisplaySection => """Display""";

  /// ```dart
  /// "Tapping a note"
  /// ```
  String get noteTapAction => """Tapping a note""";

  /// ```dart
  /// "What happens when you tap a note."
  /// ```
  String get noteTapActionBody => """What happens when you tap a note.""";

  /// ```dart
  /// "Long-pressing a note"
  /// ```
  String get noteLongPressAction => """Long-pressing a note""";

  /// ```dart
  /// "What happens when you long-press a note without dragging it."
  /// ```
  String get noteLongPressActionBody =>
      """What happens when you long-press a note without dragging it.""";

  /// ```dart
  /// "Tapping a photo"
  /// ```
  String get photoTapAction => """Tapping a photo""";

  /// ```dart
  /// "What happens when you tap a photo."
  /// ```
  String get photoTapActionBody => """What happens when you tap a photo.""";

  /// ```dart
  /// "Long-pressing a photo"
  /// ```
  String get photoLongPressAction => """Long-pressing a photo""";

  /// ```dart
  /// "What happens when you long-press a photo without dragging it."
  /// ```
  String get photoLongPressActionBody =>
      """What happens when you long-press a photo without dragging it.""";
  GestureActionNamesSettingsMessages get gestureActionNames =>
      GestureActionNamesSettingsMessages(this);

  /// ```dart
  /// "Main button"
  /// ```
  String get mainButton => """Main button""";

  /// ```dart
  /// "The big button at the bottom of the screen."
  /// ```
  String get mainButtonBody =>
      """The big button at the bottom of the screen.""";

  /// ```dart
  /// "Side button"
  /// ```
  String get sideButton => """Side button""";

  /// ```dart
  /// "The small button above it, within thumb reach."
  /// ```
  String get sideButtonBody =>
      """The small button above it, within thumb reach.""";
  NavButtonNamesSettingsMessages get navButtonNames =>
      NavButtonNamesSettingsMessages(this);

  /// ```dart
  /// "Barcode scanning"
  /// ```
  String get interfaceBarcodeSection => """Barcode scanning""";

  /// ```dart
  /// "Filters"
  /// ```
  String get interfaceFiltersSection => """Filters""";

  /// ```dart
  /// "Remember filters"
  /// ```
  String get listFilters => """Remember filters""";

  /// ```dart
  /// "Whether checklists and inventories keep their own filters."
  /// ```
  String get listFiltersBody =>
      """Whether checklists and inventories keep their own filters.""";

  /// ```dart
  /// "Separate for checklists and inventories"
  /// ```
  String get listFiltersSeparate =>
      """Separate for checklists and inventories""";

  /// ```dart
  /// "Each kind of list keeps the filters you pick on it."
  /// ```
  String get listFiltersSeparateHint =>
      """Each kind of list keeps the filters you pick on it.""";

  /// ```dart
  /// "Shared by all lists"
  /// ```
  String get listFiltersShared => """Shared by all lists""";

  /// ```dart
  /// "A filter you pick applies to every list."
  /// ```
  String get listFiltersSharedHint =>
      """A filter you pick applies to every list.""";

  /// ```dart
  /// "Default item tap action"
  /// ```
  String get defaultItemTapAction => """Default item tap action""";

  /// ```dart
  /// "What happens when you tap an item row."
  /// ```
  String get defaultItemTapActionBody =>
      """What happens when you tap an item row.""";
  ItemTapActionNamesSettingsMessages get itemTapActionNames =>
      ItemTapActionNamesSettingsMessages(this);

  /// ```dart
  /// "Default item long-press action"
  /// ```
  String get defaultItemLongPressAction => """Default item long-press action""";

  /// ```dart
  /// "What happens when you long-press an item row."
  /// ```
  String get defaultItemLongPressActionBody =>
      """What happens when you long-press an item row.""";
  ItemLongPressActionHintsSettingsMessages get itemLongPressActionHints =>
      ItemLongPressActionHintsSettingsMessages(this);
  ItemLongPressActionNamesSettingsMessages get itemLongPressActionNames =>
      ItemLongPressActionNamesSettingsMessages(this);

  /// ```dart
  /// "Checkbox position"
  /// ```
  String get checkboxPosition => """Checkbox position""";

  /// ```dart
  /// "Which side of the row the checkbox appears on."
  /// ```
  String get checkboxPositionBody =>
      """Which side of the row the checkbox appears on.""";
  CheckboxPositionNamesSettingsMessages get checkboxPositionNames =>
      CheckboxPositionNamesSettingsMessages(this);

  /// ```dart
  /// "Add item bar position"
  /// ```
  String get composeBarPosition => """Add item bar position""";

  /// ```dart
  /// "Which edge of the checklist the bar for adding items sits against."
  /// ```
  String get composeBarPositionBody =>
      """Which edge of the checklist the bar for adding items sits against.""";
  ComposeBarPositionNamesSettingsMessages get composeBarPositionNames =>
      ComposeBarPositionNamesSettingsMessages(this);

  /// ```dart
  /// "Item view"
  /// ```
  String get itemView => """Item view""";

  /// ```dart
  /// "Show list items as rows, or as a grid of cards."
  /// ```
  String get itemViewBody =>
      """Show list items as rows, or as a grid of cards.""";
  ItemViewNamesSettingsMessages get itemViewNames =>
      ItemViewNamesSettingsMessages(this);

  /// ```dart
  /// "List density"
  /// ```
  String get density => """List density""";

  /// ```dart
  /// "How much space each item takes up in your lists."
  /// ```
  String get densityBody =>
      """How much space each item takes up in your lists.""";
  DensityHintsSettingsMessages get densityHints =>
      DensityHintsSettingsMessages(this);
  DensityNamesSettingsMessages get densityNames =>
      DensityNamesSettingsMessages(this);

  /// ```dart
  /// "Swipe actions"
  /// ```
  String get swipeActions => """Swipe actions""";

  /// ```dart
  /// "Swipe items either way to reveal quick actions. When off, actions move to a menu button on each item."
  /// ```
  String get swipeActionsBody =>
      """Swipe items either way to reveal quick actions. When off, actions move to a menu button on each item.""";

  /// ```dart
  /// "Swipe right on a checklist item"
  /// ```
  String get swipeChecklistRight => """Swipe right on a checklist item""";

  /// ```dart
  /// "Swipe left on a checklist item"
  /// ```
  String get swipeChecklistLeft => """Swipe left on a checklist item""";

  /// ```dart
  /// "Swipe right on an inventory item"
  /// ```
  String get swipeInventoryRight => """Swipe right on an inventory item""";

  /// ```dart
  /// "Swipe left on an inventory item"
  /// ```
  String get swipeInventoryLeft => """Swipe left on an inventory item""";

  /// ```dart
  /// "Swipe right while shopping"
  /// ```
  String get swipeShoppingRight => """Swipe right while shopping""";

  /// ```dart
  /// "A full swipe runs it right away."
  /// ```
  String get swipeSideBody => """A full swipe runs it right away.""";
  SwipeActionNamesSettingsMessages get swipeActionNames =>
      SwipeActionNamesSettingsMessages(this);

  /// ```dart
  /// "Item actions"
  /// ```
  String get itemActions => """Item actions""";

  /// ```dart
  /// "Show quick actions when you point at an item. When off, actions move to a menu button on each item."
  /// ```
  String get itemActionsBody =>
      """Show quick actions when you point at an item. When off, actions move to a menu button on each item.""";

  /// ```dart
  /// "List menu style"
  /// ```
  String get listMenuStyle => """List menu style""";

  /// ```dart
  /// "How the list menu presents its actions: cards grouped by category, or one list with every action."
  /// ```
  String get listMenuStyleBody =>
      """How the list menu presents its actions: cards grouped by category, or one list with every action.""";
  ListMenuStyleHintsSettingsMessages get listMenuStyleHints =>
      ListMenuStyleHintsSettingsMessages(this);
  ListMenuStyleNamesSettingsMessages get listMenuStyleNames =>
      ListMenuStyleNamesSettingsMessages(this);

  /// ```dart
  /// "Truncate long item names"
  /// ```
  String get truncateItemNames => """Truncate long item names""";

  /// ```dart
  /// "Keep each item name on a single line, ending with an ellipsis. When off, long names wrap onto multiple lines."
  /// ```
  String get truncateItemNamesBody =>
      """Keep each item name on a single line, ending with an ellipsis. When off, long names wrap onto multiple lines.""";

  /// ```dart
  /// "Move checked items to the bottom"
  /// ```
  String get notesCheckedToBottom => """Move checked items to the bottom""";

  /// ```dart
  /// "When you check an item in a note's checklist, move it below the unchecked items. Unchecking moves it back up."
  /// ```
  String get notesCheckedToBottomBody =>
      """When you check an item in a note's checklist, move it below the unchecked items. Unchecking moves it back up.""";

  /// ```dart
  /// "Keep screen on while shopping"
  /// ```
  String get keepScreenOnWhileShopping => """Keep screen on while shopping""";

  /// ```dart
  /// "Stop the screen from turning off by itself during a shopping trip. The power button still turns it off."
  /// ```
  String get keepScreenOnWhileShoppingBody =>
      """Stop the screen from turning off by itself during a shopping trip. The power button still turns it off.""";

  /// ```dart
  /// "Description on items"
  /// ```
  String get itemDescription => """Description on items""";

  /// ```dart
  /// "Where an item's description is shown on its row. A description too long to fit ends with an ellipsis either way."
  /// ```
  String get itemDescriptionBody =>
      """Where an item's description is shown on its row. A description too long to fit ends with an ellipsis either way.""";
  ItemDescriptionHintsSettingsMessages get itemDescriptionHints =>
      ItemDescriptionHintsSettingsMessages(this);
  ItemDescriptionNamesSettingsMessages get itemDescriptionNames =>
      ItemDescriptionNamesSettingsMessages(this);

  /// ```dart
  /// "Reuse existing items when adding"
  /// ```
  String get reuseExistingItems => """Reuse existing items when adding""";

  /// ```dart
  /// "When you try to add an item that already exists in the list, reuse that item."
  /// ```
  String get reuseExistingItemsBody =>
      """When you try to add an item that already exists in the list, reuse that item.""";
  ReuseExistingItemsHintsSettingsMessages get reuseExistingItemsHints =>
      ReuseExistingItemsHintsSettingsMessages(this);
  ReuseExistingItemsNamesSettingsMessages get reuseExistingItemsNames =>
      ReuseExistingItemsNamesSettingsMessages(this);

  /// ```dart
  /// "Suggest archived items"
  /// ```
  String get suggestArchivedItems => """Suggest archived items""";

  /// ```dart
  /// "When adding an item, also search archived items for reuse suggestions. Reusing an archived item unarchives it."
  /// ```
  String get suggestArchivedItemsBody =>
      """When adding an item, also search archived items for reuse suggestions. Reusing an archived item unarchives it.""";

  /// ```dart
  /// "Smart input"
  /// ```
  String get smartItemInput => """Smart input""";

  /// ```dart
  /// "Read amounts like "2 L milk" as you type, and suggest the category and amount used before."
  /// ```
  String get smartItemInputBody =>
      """Read amounts like "2 L milk" as you type, and suggest the category and amount used before.""";

  /// ```dart
  /// "Fill in the name"
  /// ```
  String get barcodeFillName => """Fill in the name""";

  /// ```dart
  /// "Use the product name from a scanned barcode as the item name."
  /// ```
  String get barcodeFillNameBody =>
      """Use the product name from a scanned barcode as the item name.""";

  /// ```dart
  /// "Fill in the category"
  /// ```
  String get barcodeFillCategory => """Fill in the category""";

  /// ```dart
  /// "Pick the closest matching category for a scanned product."
  /// ```
  String get barcodeFillCategoryBody =>
      """Pick the closest matching category for a scanned product.""";

  /// ```dart
  /// "Fill in the image"
  /// ```
  String get barcodeFillImage => """Fill in the image""";

  /// ```dart
  /// "Attach the product photo from a scanned barcode to the item."
  /// ```
  String get barcodeFillImageBody =>
      """Attach the product photo from a scanned barcode to the item.""";

  /// ```dart
  /// "Navigation order"
  /// ```
  String get navOrderTitle => """Navigation order""";

  /// ```dart
  /// "Reorder the bottom navigation tabs. The first item is opened on app start."
  /// ```
  String get navOrderSubtitle =>
      """Reorder the bottom navigation tabs. The first item is opened on app start.""";

  /// ```dart
  /// "Drag to reorder the tabs. The first visible section opens when the app starts. Turn off any section you don't use to hide its tab — at least one must stay on."
  /// ```
  String get navOrderBody =>
      """Drag to reorder the tabs. The first visible section opens when the app starts. Turn off any section you don't use to hide its tab — at least one must stay on.""";

  /// ```dart
  /// "Opens on app start"
  /// ```
  String get navOrderDefaultHint => """Opens on app start""";

  /// ```dart
  /// "Reset"
  /// ```
  String get navOrderReset => """Reset""";

  /// ```dart
  /// "Item details"
  /// ```
  String get visibleChipsTitle => """Item details""";

  /// ```dart
  /// "Choose which details show on each item."
  /// ```
  String get visibleChipsSubtitle =>
      """Choose which details show on each item.""";

  /// ```dart
  /// "Turn off any detail you don't want shown as a chip on item rows."
  /// ```
  String get visibleChipsBody =>
      """Turn off any detail you don't want shown as a chip on item rows.""";

  /// ```dart
  /// "Reset"
  /// ```
  String get visibleChipsReset => """Reset""";
  ChipNamesSettingsMessages get chipNames => ChipNamesSettingsMessages(this);

  /// ```dart
  /// "Language"
  /// ```
  String get language => """Language""";

  /// ```dart
  /// "System default"
  /// ```
  String get systemLanguage => """System default""";

  /// ```dart
  /// "Theme"
  /// ```
  String get theme => """Theme""";
  ThemeNamesSettingsMessages get themeNames => ThemeNamesSettingsMessages(this);

  /// ```dart
  /// "Use Nextcloud theme color"
  /// ```
  String get useServerThemeColor => """Use Nextcloud theme color""";

  /// ```dart
  /// "Tint the app with your Nextcloud user's theme color. Turn off to use the app's own colors."
  /// ```
  String get useServerThemeColorBody =>
      """Tint the app with your Nextcloud user's theme color. Turn off to use the app's own colors.""";

  /// ```dart
  /// "Sync open house"
  /// ```
  String get syncLastHouse => """Sync open house""";

  /// ```dart
  /// "Open the house you last used on any device, and let the web app and your other devices follow this one. Turn off to keep a house of your own here."
  /// ```
  String get syncLastHouseBody =>
      """Open the house you last used on any device, and let the web app and your other devices follow this one. Turn off to keep a house of your own here.""";

  /// ```dart
  /// "Notifications"
  /// ```
  String get notificationsSection => """Notifications""";

  /// ```dart
  /// "Alerts and how often to check for activity"
  /// ```
  String get notificationsSectionBody =>
      """Alerts and how often to check for activity""";

  /// ```dart
  /// "Enable notifications"
  /// ```
  String get enableNotifications => """Enable notifications""";

  /// ```dart
  /// "Show alerts when household members add or update content."
  /// ```
  String get enableNotificationsBody =>
      """Show alerts when household members add or update content.""";

  /// ```dart
  /// "Check for new activity"
  /// ```
  String get pollInterval => """Check for new activity""";

  /// ```dart
  /// "Every 15 minutes"
  /// ```
  String get pollInterval15m => """Every 15 minutes""";

  /// ```dart
  /// "Every 30 minutes"
  /// ```
  String get pollInterval30m => """Every 30 minutes""";

  /// ```dart
  /// "Every hour"
  /// ```
  String get pollInterval1h => """Every hour""";

  /// ```dart
  /// "Every 2 hours"
  /// ```
  String get pollInterval2h => """Every 2 hours""";

  /// ```dart
  /// "Every 6 hours"
  /// ```
  String get pollInterval6h => """Every 6 hours""";

  /// ```dart
  /// "Notification permission was denied. Enable it in system settings."
  /// ```
  String get permissionDenied =>
      """Notification permission was denied. Enable it in system settings.""";

  /// ```dart
  /// "Delivery"
  /// ```
  String get delivery => """Delivery""";

  /// ```dart
  /// "Scheduled checks"
  /// ```
  String get deliveryPolling => """Scheduled checks""";

  /// ```dart
  /// "UnifiedPush"
  /// ```
  String get deliveryUnifiedPush => """UnifiedPush""";

  /// ```dart
  /// "Pantry checks your server for new activity on a schedule."
  /// ```
  String get deliveryPollingBody =>
      """Pantry checks your server for new activity on a schedule.""";

  /// ```dart
  /// "Connecting through ${distributor}…"
  /// ```
  String deliveryConnecting(String distributor) =>
      """Connecting through ${distributor}…""";

  /// ```dart
  /// "Notifications arrive instantly through ${distributor}."
  /// ```
  String deliveryActive(String distributor) =>
      """Notifications arrive instantly through ${distributor}.""";

  /// ```dart
  /// "No UnifiedPush distributor is available. Pantry checks on a schedule until one is set up."
  /// ```
  String get deliveryNoDistributor =>
      """No UnifiedPush distributor is available. Pantry checks on a schedule until one is set up.""";

  /// ```dart
  /// "Your server doesn't accept web push. Pantry checks on a schedule instead."
  /// ```
  String get deliveryServerUnsupported =>
      """Your server doesn't accept web push. Pantry checks on a schedule instead.""";

  /// ```dart
  /// "Couldn't subscribe to push notifications. Pantry checks on a schedule instead."
  /// ```
  String get deliveryFailed =>
      """Couldn't subscribe to push notifications. Pantry checks on a schedule instead.""";

  /// ```dart
  /// "Install a distributor"
  /// ```
  String get noDistributorTitle => """Install a distributor""";

  /// ```dart
  /// "UnifiedPush delivers notifications through a separate distributor app, such as ntfy, NextPush or Sunup. Install one, then choose UnifiedPush again."
  /// ```
  String get noDistributorBody =>
      """UnifiedPush delivers notifications through a separate distributor app, such as ntfy, NextPush or Sunup. Install one, then choose UnifiedPush again.""";

  /// ```dart
  /// "Choose a distributor"
  /// ```
  String get chooseDistributor => """Choose a distributor""";

  /// ```dart
  /// "Learn more"
  /// ```
  String get learnMore => """Learn more""";

  /// ```dart
  /// "Your server doesn't accept web push. It needs Nextcloud 34 or later, with web push allowed under Administration settings → Notifications."
  /// ```
  String get serverNoWebPush =>
      """Your server doesn't accept web push. It needs Nextcloud 34 or later, with web push allowed under Administration settings → Notifications.""";

  /// ```dart
  /// "This is taking longer than usual. Make sure ${distributor} is running and connected to its server."
  /// ```
  String connectingSlow(String distributor) =>
      """This is taking longer than usual. Make sure ${distributor} is running and connected to its server.""";

  /// ```dart
  /// "Instant notifications are on."
  /// ```
  String get deliveryEnabled => """Instant notifications are on.""";

  /// ```dart
  /// "Setting up UnifiedPush"
  /// ```
  String get pushSetup => """Setting up UnifiedPush""";

  /// ```dart
  /// "What instant notifications need"
  /// ```
  String get pushSetupSubtitle => """What instant notifications need""";

  /// ```dart
  /// "Install a UnifiedPush distributor app, such as ntfy, NextPush or Sunup."
  /// ```
  String get pushSetupStep1 =>
      """Install a UnifiedPush distributor app, such as ntfy, NextPush or Sunup.""";

  /// ```dart
  /// "Your server needs Nextcloud 34 or later, with web push allowed by an administrator under Administration settings → Notifications."
  /// ```
  String get pushSetupStep2 =>
      """Your server needs Nextcloud 34 or later, with web push allowed by an administrator under Administration settings → Notifications.""";

  /// ```dart
  /// "Choose UnifiedPush under Delivery, then pick your distributor."
  /// ```
  String get pushSetupStep3 =>
      """Choose UnifiedPush under Delivery, then pick your distributor.""";

  /// ```dart
  /// "Pantry keeps checking on a schedule until your server confirms the subscription."
  /// ```
  String get pushSetupNote =>
      """Pantry keeps checking on a schedule until your server confirms the subscription.""";

  /// ```dart
  /// "Auto-refresh"
  /// ```
  String get refreshSection => """Auto-refresh""";

  /// ```dart
  /// "How often each screen checks the server for changes while you're viewing it. You can always pull down to refresh manually."
  /// ```
  String get refreshSectionBody =>
      """How often each screen checks the server for changes while you're viewing it. You can always pull down to refresh manually.""";

  /// ```dart
  /// "How often each screen checks for changes"
  /// ```
  String get refreshSectionSubtitle =>
      """How often each screen checks for changes""";

  /// ```dart
  /// "Checklists"
  /// ```
  String get checklistRefresh => """Checklists""";

  /// ```dart
  /// "Notes"
  /// ```
  String get notesRefresh => """Notes""";

  /// ```dart
  /// "Photos"
  /// ```
  String get photosRefresh => """Photos""";

  /// ```dart
  /// "Shopping mode"
  /// ```
  String get shoppingRefresh => """Shopping mode""";

  /// ```dart
  /// "Off"
  /// ```
  String get refreshOff => """Off""";

  /// ```dart
  /// "Same as checklists"
  /// ```
  String get refreshInherit => """Same as checklists""";

  /// ```dart
  /// "Every 15 seconds"
  /// ```
  String get refresh15s => """Every 15 seconds""";

  /// ```dart
  /// "Every 30 seconds"
  /// ```
  String get refresh30s => """Every 30 seconds""";

  /// ```dart
  /// "Every minute"
  /// ```
  String get refresh1m => """Every minute""";

  /// ```dart
  /// "Every 2 minutes"
  /// ```
  String get refresh2m => """Every 2 minutes""";

  /// ```dart
  /// "Every 5 minutes"
  /// ```
  String get refresh5m => """Every 5 minutes""";

  /// ```dart
  /// "Watch"
  /// ```
  String get watchSection => """Watch""";

  /// ```dart
  /// "Pair a Wear OS watch and sign it in"
  /// ```
  String get watchSubtitle => """Pair a Wear OS watch and sign it in""";
  DiagnosticsSettingsMessages get diagnostics =>
      DiagnosticsSettingsMessages(this);
}

class GestureActionNamesSettingsMessages {
  final SettingsMessages _parent;
  const GestureActionNamesSettingsMessages(this._parent);

  /// ```dart
  /// "Open"
  /// ```
  String get open => """Open""";

  /// ```dart
  /// "Edit"
  /// ```
  String get edit => """Edit""";

  /// ```dart
  /// "Show actions"
  /// ```
  String get menu => """Show actions""";

  /// ```dart
  /// "Select"
  /// ```
  String get select => """Select""";

  /// ```dart
  /// "Nothing"
  /// ```
  String get none => """Nothing""";
}

class NavButtonNamesSettingsMessages {
  final SettingsMessages _parent;
  const NavButtonNamesSettingsMessages(this._parent);

  /// ```dart
  /// "Search"
  /// ```
  String get search => """Search""";

  /// ```dart
  /// "Nothing"
  /// ```
  String get none => """Nothing""";

  /// ```dart
  /// "New note"
  /// ```
  String get addNote => """New note""";

  /// ```dart
  /// "Add photo"
  /// ```
  String get addPhoto => """Add photo""";
}

class ItemTapActionNamesSettingsMessages {
  final SettingsMessages _parent;
  const ItemTapActionNamesSettingsMessages(this._parent);

  /// ```dart
  /// "Mark as done"
  /// ```
  String get done => """Mark as done""";

  /// ```dart
  /// "View"
  /// ```
  String get view => """View""";

  /// ```dart
  /// "Edit"
  /// ```
  String get edit => """Edit""";

  /// ```dart
  /// "None"
  /// ```
  String get none => """None""";
}

class ItemLongPressActionHintsSettingsMessages {
  final SettingsMessages _parent;
  const ItemLongPressActionHintsSettingsMessages(this._parent);

  /// ```dart
  /// "Opens the item's actions. Hold and drag to reorder."
  /// ```
  String get menu => """Opens the item's actions. Hold and drag to reorder.""";

  /// ```dart
  /// "Starts selecting items. Hold and drag to reorder."
  /// ```
  String get multiselect =>
      """Starts selecting items. Hold and drag to reorder.""";
}

class ItemLongPressActionNamesSettingsMessages {
  final SettingsMessages _parent;
  const ItemLongPressActionNamesSettingsMessages(this._parent);

  /// ```dart
  /// "Show actions/Reorder"
  /// ```
  String get menu => """Show actions/Reorder""";

  /// ```dart
  /// "Multi-select/Reorder"
  /// ```
  String get multiselect => """Multi-select/Reorder""";

  /// ```dart
  /// "Mark as done"
  /// ```
  String get done => """Mark as done""";

  /// ```dart
  /// "View"
  /// ```
  String get view => """View""";

  /// ```dart
  /// "Edit"
  /// ```
  String get edit => """Edit""";

  /// ```dart
  /// "None"
  /// ```
  String get none => """None""";
}

class CheckboxPositionNamesSettingsMessages {
  final SettingsMessages _parent;
  const CheckboxPositionNamesSettingsMessages(this._parent);

  /// ```dart
  /// "Start"
  /// ```
  String get start => """Start""";

  /// ```dart
  /// "End"
  /// ```
  String get end => """End""";
}

class ComposeBarPositionNamesSettingsMessages {
  final SettingsMessages _parent;
  const ComposeBarPositionNamesSettingsMessages(this._parent);

  /// ```dart
  /// "Bottom"
  /// ```
  String get bottom => """Bottom""";

  /// ```dart
  /// "Top"
  /// ```
  String get top => """Top""";
}

class ItemViewNamesSettingsMessages {
  final SettingsMessages _parent;
  const ItemViewNamesSettingsMessages(this._parent);

  /// ```dart
  /// "List"
  /// ```
  String get list => """List""";

  /// ```dart
  /// "Cards"
  /// ```
  String get cards => """Cards""";
}

class DensityHintsSettingsMessages {
  final SettingsMessages _parent;
  const DensityHintsSettingsMessages(this._parent);

  /// ```dart
  /// "Roomy rows that are easy to tap."
  /// ```
  String get normal => """Roomy rows that are easy to tap.""";

  /// ```dart
  /// "Tighter rows, so more fit on screen."
  /// ```
  String get dense => """Tighter rows, so more fit on screen.""";

  /// ```dart
  /// "The most rows on screen, with smaller tap targets."
  /// ```
  String get compact =>
      """The most rows on screen, with smaller tap targets.""";
}

class DensityNamesSettingsMessages {
  final SettingsMessages _parent;
  const DensityNamesSettingsMessages(this._parent);

  /// ```dart
  /// "Normal"
  /// ```
  String get normal => """Normal""";

  /// ```dart
  /// "Dense"
  /// ```
  String get dense => """Dense""";

  /// ```dart
  /// "Extra dense"
  /// ```
  String get compact => """Extra dense""";
}

class SwipeActionNamesSettingsMessages {
  final SettingsMessages _parent;
  const SwipeActionNamesSettingsMessages(this._parent);

  /// ```dart
  /// "Check"
  /// ```
  String get done => """Check""";

  /// ```dart
  /// "Renew"
  /// ```
  String get renew => """Renew""";

  /// ```dart
  /// "View"
  /// ```
  String get view => """View""";

  /// ```dart
  /// "Edit"
  /// ```
  String get edit => """Edit""";

  /// ```dart
  /// "Move"
  /// ```
  String get move => """Move""";

  /// ```dart
  /// "Copy"
  /// ```
  String get copy => """Copy""";

  /// ```dart
  /// "Archive"
  /// ```
  String get archive => """Archive""";

  /// ```dart
  /// "Remove"
  /// ```
  String get delete => """Remove""";

  /// ```dart
  /// "Nothing"
  /// ```
  String get none => """Nothing""";
}

class ListMenuStyleHintsSettingsMessages {
  final SettingsMessages _parent;
  const ListMenuStyleHintsSettingsMessages(this._parent);

  /// ```dart
  /// "Actions grouped into cards by what they're for."
  /// ```
  String get grid => """Actions grouped into cards by what they're for.""";

  /// ```dart
  /// "Every action in one scrolling list."
  /// ```
  String get list => """Every action in one scrolling list.""";
}

class ListMenuStyleNamesSettingsMessages {
  final SettingsMessages _parent;
  const ListMenuStyleNamesSettingsMessages(this._parent);

  /// ```dart
  /// "Cards"
  /// ```
  String get grid => """Cards""";

  /// ```dart
  /// "List"
  /// ```
  String get list => """List""";
}

class ItemDescriptionHintsSettingsMessages {
  final SettingsMessages _parent;
  const ItemDescriptionHintsSettingsMessages(this._parent);

  /// ```dart
  /// "A small icon shows an item has a description. Open the item to read it."
  /// ```
  String get off =>
      """A small icon shows an item has a description. Open the item to read it.""";

  /// ```dart
  /// "The description shows under the item's name."
  /// ```
  String get line => """The description shows under the item's name.""";

  /// ```dart
  /// "The description shows inside the note chip, among the item's details."
  /// ```
  String get chip =>
      """The description shows inside the note chip, among the item's details.""";
}

class ItemDescriptionNamesSettingsMessages {
  final SettingsMessages _parent;
  const ItemDescriptionNamesSettingsMessages(this._parent);

  /// ```dart
  /// "Note icon only"
  /// ```
  String get off => """Note icon only""";

  /// ```dart
  /// "On its own line"
  /// ```
  String get line => """On its own line""";

  /// ```dart
  /// "In the note chip"
  /// ```
  String get chip => """In the note chip""";
}

class ReuseExistingItemsHintsSettingsMessages {
  final SettingsMessages _parent;
  const ReuseExistingItemsHintsSettingsMessages(this._parent);

  /// ```dart
  /// "Asks whether to reuse the item or add a new one."
  /// ```
  String get ask => """Asks whether to reuse the item or add a new one.""";

  /// ```dart
  /// "Reuses the item already in the list without asking."
  /// ```
  String get reuse => """Reuses the item already in the list without asking.""";

  /// ```dart
  /// "Always adds a new item."
  /// ```
  String get never => """Always adds a new item.""";
}

class ReuseExistingItemsNamesSettingsMessages {
  final SettingsMessages _parent;
  const ReuseExistingItemsNamesSettingsMessages(this._parent);

  /// ```dart
  /// "Always ask"
  /// ```
  String get ask => """Always ask""";

  /// ```dart
  /// "Always reuse"
  /// ```
  String get reuse => """Always reuse""";

  /// ```dart
  /// "Never reuse"
  /// ```
  String get never => """Never reuse""";
}

class ChipNamesSettingsMessages {
  final SettingsMessages _parent;
  const ChipNamesSettingsMessages(this._parent);

  /// ```dart
  /// "Category"
  /// ```
  String get category => """Category""";

  /// ```dart
  /// "Store"
  /// ```
  String get store => """Store""";

  /// ```dart
  /// "Label"
  /// ```
  String get label => """Label""";

  /// ```dart
  /// "Quantity"
  /// ```
  String get quantity => """Quantity""";

  /// ```dart
  /// "Price"
  /// ```
  String get price => """Price""";

  /// ```dart
  /// "Description"
  /// ```
  String get note => """Description""";

  /// ```dart
  /// "One-time"
  /// ```
  String get oneTime => """One-time""";

  /// ```dart
  /// "Recurring"
  /// ```
  String get recurring => """Recurring""";

  /// ```dart
  /// "List"
  /// ```
  String get list => """List""";
}

class ThemeNamesSettingsMessages {
  final SettingsMessages _parent;
  const ThemeNamesSettingsMessages(this._parent);

  /// ```dart
  /// "System default"
  /// ```
  String get system => """System default""";

  /// ```dart
  /// "Light"
  /// ```
  String get light => """Light""";

  /// ```dart
  /// "Dark"
  /// ```
  String get dark => """Dark""";
}

class DiagnosticsSettingsMessages {
  final SettingsMessages _parent;
  const DiagnosticsSettingsMessages(this._parent);

  /// ```dart
  /// "Diagnostic logs"
  /// ```
  String get title => """Diagnostic logs""";

  /// ```dart
  /// "View and share an anonymized log for bug reports"
  /// ```
  String get subtitle => """View and share an anonymized log for bug reports""";

  /// ```dart
  /// "Pantry keeps a short log of its requests, syncing and errors on this device. Server addresses, usernames, passwords and tokens are masked, and what's in your lists, items and notes is never recorded. Share it when you report a problem."
  /// ```
  String get body =>
      """Pantry keeps a short log of its requests, syncing and errors on this device. Server addresses, usernames, passwords and tokens are masked, and what's in your lists, items and notes is never recorded. Share it when you report a problem.""";

  /// ```dart
  /// "This device"
  /// ```
  String get thisDevice => """This device""";

  /// ```dart
  /// "Watch"
  /// ```
  String get watch => """Watch""";

  /// ```dart
  /// "Problems only"
  /// ```
  String get problemsOnly => """Problems only""";

  /// ```dart
  /// "Nothing logged yet"
  /// ```
  String get empty => """Nothing logged yet""";

  /// ```dart
  /// "Log copied"
  /// ```
  String get copied => """Log copied""";

  /// ```dart
  /// "Share"
  /// ```
  String get share => """Share""";

  /// ```dart
  /// "Couldn't share the log"
  /// ```
  String get shareFailed => """Couldn't share the log""";

  /// ```dart
  /// "Clear the log?"
  /// ```
  String get clearTitle => """Clear the log?""";

  /// ```dart
  /// "This deletes everything logged on this device so far."
  /// ```
  String get clearBody =>
      """This deletes everything logged on this device so far.""";

  /// ```dart
  /// "Asking your watch…"
  /// ```
  String get watchLoading => """Asking your watch…""";

  /// ```dart
  /// "Couldn't reach your watch. Open Pantry on the watch and try again."
  /// ```
  String get watchUnavailable =>
      """Couldn't reach your watch. Open Pantry on the watch and try again.""";
}

class NotificationsMessages {
  final Messages _parent;
  const NotificationsMessages(this._parent);

  /// ```dart
  /// "Notifications"
  /// ```
  String get title => """Notifications""";

  /// ```dart
  /// "No new notifications."
  /// ```
  String get empty => """No new notifications.""";

  /// ```dart
  /// "Failed to load notifications."
  /// ```
  String get failedToLoad => """Failed to load notifications.""";

  /// ```dart
  /// "Dismiss all"
  /// ```
  String get dismissAll => """Dismiss all""";

  /// ```dart
  /// "just now"
  /// ```
  String get justNow => """just now""";

  /// ```dart
  /// "Notification dismissed"
  /// ```
  String get dismissed => """Notification dismissed""";

  /// ```dart
  /// "${count}m ago"
  /// ```
  String minutesAgo(int count) => """${count}m ago""";

  /// ```dart
  /// "${count}h ago"
  /// ```
  String hoursAgo(int count) => """${count}h ago""";

  /// ```dart
  /// "${count}d ago"
  /// ```
  String daysAgo(int count) => """${count}d ago""";
}

class CategoriesMessages {
  final Messages _parent;
  const CategoriesMessages(this._parent);

  /// ```dart
  /// "Manage categories"
  /// ```
  String get manageTitle => """Manage categories""";

  /// ```dart
  /// "No categories yet."
  /// ```
  String get noCategories => """No categories yet.""";

  /// ```dart
  /// "Edit category"
  /// ```
  String get editTitle => """Edit category""";

  /// ```dart
  /// "New category"
  /// ```
  String get addTitle => """New category""";

  /// ```dart
  /// "Name"
  /// ```
  String get name => """Name""";

  /// ```dart
  /// "Icon"
  /// ```
  String get icon => """Icon""";

  /// ```dart
  /// "Color"
  /// ```
  String get color => """Color""";

  /// ```dart
  /// "Failed to save category."
  /// ```
  String get saveFailed => """Failed to save category.""";

  /// ```dart
  /// "Failed to delete category."
  /// ```
  String get deleteFailed => """Failed to delete category.""";

  /// ```dart
  /// "Delete this category?"
  /// ```
  String get deleteConfirm => """Delete this category?""";

  /// ```dart
  /// "Items currently in this category will be uncategorized. This cannot be undone."
  /// ```
  String get deleteConfirmBody =>
      """Items currently in this category will be uncategorized. This cannot be undone.""";

  /// ```dart
  /// "List"
  /// ```
  String get list => """List""";

  /// ```dart
  /// "All lists (global)"
  /// ```
  String get globalList => """All lists (global)""";

  /// ```dart
  /// "A category with this name already exists"
  /// ```
  String get nameTaken => """A category with this name already exists""";
  SortCategoriesMessages get sort => SortCategoriesMessages(this);
  StoreOrderCategoriesMessages get storeOrder =>
      StoreOrderCategoriesMessages(this);
}

class SortCategoriesMessages {
  final CategoriesMessages _parent;
  const SortCategoriesMessages(this._parent);

  /// ```dart
  /// "Name A–Z"
  /// ```
  String get nameAZ => """Name A–Z""";

  /// ```dart
  /// "Name Z–A"
  /// ```
  String get nameZA => """Name Z–A""";

  /// ```dart
  /// "Custom"
  /// ```
  String get custom => """Custom""";
}

class StoreOrderCategoriesMessages {
  final CategoriesMessages _parent;
  const StoreOrderCategoriesMessages(this._parent);

  /// ```dart
  /// "Aisle order"
  /// ```
  String get title => """Aisle order""";

  /// ```dart
  /// "Arrange the categories in the order you walk this store. Shopping mode follows this order while you're there."
  /// ```
  String get hint =>
      """Arrange the categories in the order you walk this store. Shopping mode follows this order while you're there.""";

  /// ```dart
  /// "Store"
  /// ```
  String get store => """Store""";

  /// ```dart
  /// "No stores yet. Add a store to give it an order of its own."
  /// ```
  String get noStores =>
      """No stores yet. Add a store to give it an order of its own.""";

  /// ```dart
  /// "Drag to reorder"
  /// ```
  String get dragHandle => """Drag to reorder""";

  /// ```dart
  /// "Use the shared order"
  /// ```
  String get useSharedOrder => """Use the shared order""";

  /// ```dart
  /// "Couldn't load the order for this store."
  /// ```
  String get loadFailed => """Couldn't load the order for this store.""";
}

class CustomFieldsMessages {
  final Messages _parent;
  const CustomFieldsMessages(this._parent);

  /// ```dart
  /// "Custom fields"
  /// ```
  String get manageTitle => """Custom fields""";

  /// ```dart
  /// "No custom fields yet. Add one to attach extra info to items."
  /// ```
  String get empty =>
      """No custom fields yet. Add one to attach extra info to items.""";

  /// ```dart
  /// "Add field"
  /// ```
  String get addField => """Add field""";

  /// ```dart
  /// "New field"
  /// ```
  String get addTitle => """New field""";

  /// ```dart
  /// "Edit field"
  /// ```
  String get editTitle => """Edit field""";

  /// ```dart
  /// "All lists"
  /// ```
  String get allLists => """All lists""";

  /// ```dart
  /// "Delete field"
  /// ```
  String get deleteTitle => """Delete field""";

  /// ```dart
  /// "Delete this field? Values already set on items are kept but hidden."
  /// ```
  String get deleteConfirm =>
      """Delete this field? Values already set on items are kept but hidden.""";

  /// ```dart
  /// "Failed to remove option."
  /// ```
  String get optionDeleteFailed => """Failed to remove option.""";
  TypesCustomFieldsMessages get types => TypesCustomFieldsMessages(this);

  /// ```dart
  /// "Name"
  /// ```
  String get name => """Name""";

  /// ```dart
  /// "e.g. Expiry, Aisle"
  /// ```
  String get namePlaceholder => """e.g. Expiry, Aisle""";

  /// ```dart
  /// "Type"
  /// ```
  String get type => """Type""";

  /// ```dart
  /// "The type can't be changed after the field is created."
  /// ```
  String get typeLocked =>
      """The type can't be changed after the field is created.""";

  /// ```dart
  /// "Scope"
  /// ```
  String get scope => """Scope""";

  /// ```dart
  /// "Hint text"
  /// ```
  String get hint => """Hint text""";

  /// ```dart
  /// "Shown as the value's placeholder"
  /// ```
  String get hintPlaceholder => """Shown as the value's placeholder""";

  /// ```dart
  /// "Multi-line text area"
  /// ```
  String get multiline => """Multi-line text area""";

  /// ```dart
  /// "Options"
  /// ```
  String get options => """Options""";

  /// ```dart
  /// "Option label"
  /// ```
  String get optionPlaceholder => """Option label""";

  /// ```dart
  /// "Add option"
  /// ```
  String get addOption => """Add option""";

  /// ```dart
  /// "Remove option"
  /// ```
  String get removeOption => """Remove option""";

  /// ```dart
  /// "Date entry"
  /// ```
  String get entryMode => """Date entry""";

  /// ```dart
  /// "Absolute"
  /// ```
  String get dateAbsolute => """Absolute""";

  /// ```dart
  /// "Relative"
  /// ```
  String get dateRelative => """Relative""";

  /// ```dart
  /// "Default offset (days)"
  /// ```
  String get defaultOffset => """Default offset (days)""";

  /// ```dart
  /// "e.g. 7"
  /// ```
  String get defaultOffsetPlaceholder => """e.g. 7""";

  /// ```dart
  /// "Remind by default"
  /// ```
  String get notifyDefault => """Remind by default""";

  /// ```dart
  /// "Remind"
  /// ```
  String get leadTime => """Remind""";

  /// ```dart
  /// "On the day"
  /// ```
  String get leadOnDay => """On the day""";

  /// ```dart
  /// "1 day before"
  /// ```
  String get leadDay1 => """1 day before""";

  /// ```dart
  /// "2 days before"
  /// ```
  String get leadDay2 => """2 days before""";

  /// ```dart
  /// "3 days before"
  /// ```
  String get leadDay3 => """3 days before""";

  /// ```dart
  /// "1 week before"
  /// ```
  String get leadWeek1 => """1 week before""";

  /// ```dart
  /// "Reminder override"
  /// ```
  String get overridePolicy => """Reminder override""";

  /// ```dart
  /// "Same reminder for every item"
  /// ```
  String get overrideFieldOnly => """Same reminder for every item""";

  /// ```dart
  /// "Each item sets its own reminder"
  /// ```
  String get overrideItem => """Each item sets its own reminder""";

  /// ```dart
  /// "Stop reminding once the item is done"
  /// ```
  String get stopWhenDone => """Stop reminding once the item is done""";

  /// ```dart
  /// "Default value"
  /// ```
  String get defaultValue => """Default value""";

  /// ```dart
  /// "On by default"
  /// ```
  String get defaultChecked => """On by default""";

  /// ```dart
  /// "No default"
  /// ```
  String get noDefault => """No default""";

  /// ```dart
  /// "No value"
  /// ```
  String get noValue => """No value""";

  /// ```dart
  /// "Days from today"
  /// ```
  String get daysFromToday => """Days from today""";

  /// ```dart
  /// "Due ${date}"
  /// ```
  String due(String date) => """Due ${date}""";

  /// ```dart
  /// "Re-anchor date"
  /// ```
  String get reanchor => """Re-anchor date""";

  /// ```dart
  /// "Remind me"
  /// ```
  String get remindMe => """Remind me""";

  /// ```dart
  /// "Custom reminder for this item"
  /// ```
  String get customReminder => """Custom reminder for this item""";

  /// ```dart
  /// "Use field default"
  /// ```
  String get useFieldDefault => """Use field default""";

  /// ```dart
  /// "Done"
  /// ```
  String get done => """Done""";

  /// ```dart
  /// "Option in use"
  /// ```
  String get remapTitle => """Option in use""";

  /// ```dart
  /// "Clear it from those items"
  /// ```
  String get remapClear => """Clear it from those items""";

  /// ```dart
  /// "Move it to ${label}"
  /// ```
  String remapMoveTo(String label) => """Move it to ${label}""";

  /// ```dart
  /// "${_plural(count, one: '${label} is used by 1 item. What should happen to it?', many: '${label} is used by ${count} items. What should happen to them?')}"
  /// ```
  String remapPrompt(int count, String label) =>
      """${_plural(count, one: '${label} is used by 1 item. What should happen to it?', many: '${label} is used by ${count} items. What should happen to them?')}""";
}

class TypesCustomFieldsMessages {
  final CustomFieldsMessages _parent;
  const TypesCustomFieldsMessages(this._parent);

  /// ```dart
  /// "Text"
  /// ```
  String get text => """Text""";

  /// ```dart
  /// "Number"
  /// ```
  String get number => """Number""";

  /// ```dart
  /// "Checkbox"
  /// ```
  String get checkbox => """Checkbox""";

  /// ```dart
  /// "Date"
  /// ```
  String get date => """Date""";

  /// ```dart
  /// "Select"
  /// ```
  String get select => """Select""";
}

class StoresMessages {
  final Messages _parent;
  const StoresMessages(this._parent);

  /// ```dart
  /// "Manage stores"
  /// ```
  String get manageTitle => """Manage stores""";

  /// ```dart
  /// "No stores yet."
  /// ```
  String get noStores => """No stores yet.""";

  /// ```dart
  /// "${_plural(count, one: '1 store', many: '$count stores')}"
  /// ```
  String count(int count) =>
      """${_plural(count, one: '1 store', many: '$count stores')}""";

  /// ```dart
  /// "Stores"
  /// ```
  String get itemStoresTitle => """Stores""";

  /// ```dart
  /// "Edit store"
  /// ```
  String get editTitle => """Edit store""";

  /// ```dart
  /// "New store"
  /// ```
  String get addTitle => """New store""";

  /// ```dart
  /// "Name"
  /// ```
  String get name => """Name""";

  /// ```dart
  /// "Icon"
  /// ```
  String get icon => """Icon""";

  /// ```dart
  /// "Color"
  /// ```
  String get color => """Color""";

  /// ```dart
  /// "Failed to save store."
  /// ```
  String get saveFailed => """Failed to save store.""";

  /// ```dart
  /// "Failed to delete store."
  /// ```
  String get deleteFailed => """Failed to delete store.""";

  /// ```dart
  /// "Delete this store?"
  /// ```
  String get deleteConfirm => """Delete this store?""";

  /// ```dart
  /// "This store will be removed from all items. This cannot be undone."
  /// ```
  String get deleteConfirmBody =>
      """This store will be removed from all items. This cannot be undone.""";

  /// ```dart
  /// "Brand/chain"
  /// ```
  String get brand => """Brand/chain""";

  /// ```dart
  /// "e.g. Walmart, IKEA"
  /// ```
  String get brandHint => """e.g. Walmart, IKEA""";

  /// ```dart
  /// "Location"
  /// ```
  String get location => """Location""";

  /// ```dart
  /// "e.g. 12 Main Street"
  /// ```
  String get locationHint => """e.g. 12 Main Street""";

  /// ```dart
  /// "Opening hours"
  /// ```
  String get openingHours => """Opening hours""";

  /// ```dart
  /// "Aisle order"
  /// ```
  String get aisleOrder => """Aisle order""";

  /// ```dart
  /// "The order you walk this store's aisles in"
  /// ```
  String get aisleOrderBody => """The order you walk this store's aisles in""";

  /// ```dart
  /// "Add opening hours"
  /// ```
  String get addOpeningHours => """Add opening hours""";

  /// ```dart
  /// "Start"
  /// ```
  String get openingHoursStart => """Start""";

  /// ```dart
  /// "End"
  /// ```
  String get openingHoursEnd => """End""";

  /// ```dart
  /// "Add"
  /// ```
  String get openingHoursAdd => """Add""";

  /// ```dart
  /// "Contact"
  /// ```
  String get contact => """Contact""";

  /// ```dart
  /// "e.g. phone, website, social media"
  /// ```
  String get contactHint => """e.g. phone, website, social media""";

  /// ```dart
  /// "Responsible"
  /// ```
  String get responsible => """Responsible""";

  /// ```dart
  /// "e.g. store manager"
  /// ```
  String get responsibleHint => """e.g. store manager""";

  /// ```dart
  /// "Notes"
  /// ```
  String get notes => """Notes""";

  /// ```dart
  /// "Anything else worth remembering"
  /// ```
  String get notesHint => """Anything else worth remembering""";

  /// ```dart
  /// "No details added yet."
  /// ```
  String get noDetails => """No details added yet.""";

  /// ```dart
  /// "Edit"
  /// ```
  String get editAction => """Edit""";
  SortStoresMessages get sort => SortStoresMessages(this);
}

class SortStoresMessages {
  final StoresMessages _parent;
  const SortStoresMessages(this._parent);

  /// ```dart
  /// "Name A–Z"
  /// ```
  String get nameAZ => """Name A–Z""";

  /// ```dart
  /// "Name Z–A"
  /// ```
  String get nameZA => """Name Z–A""";

  /// ```dart
  /// "Custom"
  /// ```
  String get custom => """Custom""";
}

class LabelsMessages {
  final Messages _parent;
  const LabelsMessages(this._parent);

  /// ```dart
  /// "Manage labels"
  /// ```
  String get manageTitle => """Manage labels""";

  /// ```dart
  /// "No labels yet."
  /// ```
  String get noLabels => """No labels yet.""";

  /// ```dart
  /// "Edit label"
  /// ```
  String get editTitle => """Edit label""";

  /// ```dart
  /// "New label"
  /// ```
  String get addTitle => """New label""";

  /// ```dart
  /// "Name"
  /// ```
  String get name => """Name""";

  /// ```dart
  /// "Icon"
  /// ```
  String get icon => """Icon""";

  /// ```dart
  /// "Color"
  /// ```
  String get color => """Color""";

  /// ```dart
  /// "Failed to save label."
  /// ```
  String get saveFailed => """Failed to save label.""";

  /// ```dart
  /// "Failed to delete label."
  /// ```
  String get deleteFailed => """Failed to delete label.""";

  /// ```dart
  /// "Delete this label?"
  /// ```
  String get deleteConfirm => """Delete this label?""";

  /// ```dart
  /// "This label will be removed from all items. This cannot be undone."
  /// ```
  String get deleteConfirmBody =>
      """This label will be removed from all items. This cannot be undone.""";

  /// ```dart
  /// "List"
  /// ```
  String get list => """List""";

  /// ```dart
  /// "All lists (global)"
  /// ```
  String get globalList => """All lists (global)""";
  SortLabelsMessages get sort => SortLabelsMessages(this);
}

class SortLabelsMessages {
  final LabelsMessages _parent;
  const SortLabelsMessages(this._parent);

  /// ```dart
  /// "Name A–Z"
  /// ```
  String get nameAZ => """Name A–Z""";

  /// ```dart
  /// "Name Z–A"
  /// ```
  String get nameZA => """Name Z–A""";

  /// ```dart
  /// "Custom"
  /// ```
  String get custom => """Custom""";
}

class ChecklistsMessages {
  final Messages _parent;
  const ChecklistsMessages(this._parent);

  /// ```dart
  /// "Categories"
  /// ```
  String get categories => """Categories""";

  /// ```dart
  /// "No checklists yet."
  /// ```
  String get noChecklists => """No checklists yet.""";

  /// ```dart
  /// "No items in this list."
  /// ```
  String get noItems => """No items in this list.""";

  /// ```dart
  /// "No items match your search."
  /// ```
  String get noSearchResults => """No items match your search.""";

  /// ```dart
  /// "Type to filter..."
  /// ```
  String get searchHint => """Type to filter...""";
  SearchChecklistsMessages get search => SearchChecklistsMessages(this);
  BarcodeChecklistsMessages get barcode => BarcodeChecklistsMessages(this);

  /// ```dart
  /// "All"
  /// ```
  String get allCategories => """All""";

  /// ```dart
  /// "All"
  /// ```
  String get allListsChip => """All""";

  /// ```dart
  /// "Filter by list"
  /// ```
  String get filterByList => """Filter by list""";

  /// ```dart
  /// "Filter by category"
  /// ```
  String get filterByCategory => """Filter by category""";
  FiltersChecklistsMessages get filters => FiltersChecklistsMessages(this);

  /// ```dart
  /// "Failed to load checklists."
  /// ```
  String get failedToLoad => """Failed to load checklists.""";

  /// ```dart
  /// "Failed to load items."
  /// ```
  String get failedToLoadItems => """Failed to load items.""";

  /// ```dart
  /// "Completed ($count)"
  /// ```
  String completedCount(int count) => """Completed ($count)""";

  /// ```dart
  /// "Edit item"
  /// ```
  String get editItem => """Edit item""";

  /// ```dart
  /// "Remove item"
  /// ```
  String get removeItem => """Remove item""";

  /// ```dart
  /// "Move to list"
  /// ```
  String get moveItem => """Move to list""";

  /// ```dart
  /// "Failed to move item."
  /// ```
  String get moveFailed => """Failed to move item.""";

  /// ```dart
  /// "Copy to list"
  /// ```
  String get copyItem => """Copy to list""";

  /// ```dart
  /// "Failed to copy item."
  /// ```
  String get copyFailed => """Failed to copy item.""";

  /// ```dart
  /// "Item copied"
  /// ```
  String get itemCopied => """Item copied""";

  /// ```dart
  /// "Item marked as done"
  /// ```
  String get itemMarkedDone => """Item marked as done""";

  /// ```dart
  /// "Item removed"
  /// ```
  String get itemRemoved => """Item removed""";

  /// ```dart
  /// "Undo"
  /// ```
  String get undo => """Undo""";

  /// ```dart
  /// "Select items"
  /// ```
  String get selectItems => """Select items""";
  TasksSyncChecklistsMessages get tasksSync =>
      TasksSyncChecklistsMessages(this);
  MenuChecklistsMessages get menu => MenuChecklistsMessages(this);
  BatchChecklistsMessages get batch => BatchChecklistsMessages(this);

  /// ```dart
  /// "View trash"
  /// ```
  String get viewTrash => """View trash""";

  /// ```dart
  /// "Exit trash"
  /// ```
  String get exitTrash => """Exit trash""";

  /// ```dart
  /// "Show who added each item"
  /// ```
  String get showAddedBy => """Show who added each item""";

  /// ```dart
  /// "Show progress card on this list"
  /// ```
  String get showProgressHero => """Show progress card on this list""";

  /// ```dart
  /// "Added by $name"
  /// ```
  String addedBy(String name) => """Added by $name""";

  /// ```dart
  /// "Trash"
  /// ```
  String get trashTitle => """Trash""";

  /// ```dart
  /// "Trash is empty."
  /// ```
  String get noTrashedItems => """Trash is empty.""";

  /// ```dart
  /// "Empty trash"
  /// ```
  String get emptyTrash => """Empty trash""";

  /// ```dart
  /// "Empty the trash?"
  /// ```
  String get emptyTrashConfirm => """Empty the trash?""";

  /// ```dart
  /// "All items in the trash will be permanently deleted. This cannot be undone."
  /// ```
  String get emptyTrashConfirmBody =>
      """All items in the trash will be permanently deleted. This cannot be undone.""";

  /// ```dart
  /// "Failed to empty trash."
  /// ```
  String get emptyTrashFailed => """Failed to empty trash.""";

  /// ```dart
  /// "Restore"
  /// ```
  String get restoreItem => """Restore""";

  /// ```dart
  /// "Delete"
  /// ```
  String get permanentlyDeleteItem => """Delete""";

  /// ```dart
  /// "Permanently delete this item?"
  /// ```
  String get permanentlyDeleteConfirm => """Permanently delete this item?""";

  /// ```dart
  /// "This cannot be undone."
  /// ```
  String get permanentlyDeleteConfirmBody => """This cannot be undone.""";

  /// ```dart
  /// "Failed to restore item."
  /// ```
  String get restoreFailed => """Failed to restore item.""";

  /// ```dart
  /// "Failed to delete item."
  /// ```
  String get permanentlyDeleteFailed => """Failed to delete item.""";

  /// ```dart
  /// "Item restored"
  /// ```
  String get itemRestored => """Item restored""";

  /// ```dart
  /// "View archive"
  /// ```
  String get viewArchive => """View archive""";

  /// ```dart
  /// "Exit archive"
  /// ```
  String get exitArchive => """Exit archive""";

  /// ```dart
  /// "Archive"
  /// ```
  String get archiveTitle => """Archive""";

  /// ```dart
  /// "No category"
  /// ```
  String get noCategory => """No category""";

  /// ```dart
  /// "No store"
  /// ```
  String get noStore => """No store""";

  /// ```dart
  /// "Archive is empty."
  /// ```
  String get noArchivedItems => """Archive is empty.""";

  /// ```dart
  /// "Archive"
  /// ```
  String get archiveItem => """Archive""";

  /// ```dart
  /// "Unarchive"
  /// ```
  String get unarchiveItem => """Unarchive""";

  /// ```dart
  /// "Failed to archive item."
  /// ```
  String get archiveFailed => """Failed to archive item.""";

  /// ```dart
  /// "Failed to unarchive item."
  /// ```
  String get unarchiveFailed => """Failed to unarchive item.""";

  /// ```dart
  /// "Item archived"
  /// ```
  String get itemArchived => """Item archived""";

  /// ```dart
  /// "Item unarchived"
  /// ```
  String get itemUnarchived => """Item unarchived""";

  /// ```dart
  /// "Failed to load archive."
  /// ```
  String get failedToLoadArchive => """Failed to load archive.""";

  /// ```dart
  /// "Deleted lists"
  /// ```
  String get viewListsTrash => """Deleted lists""";

  /// ```dart
  /// "Deleted lists"
  /// ```
  String get listsTrashTitle => """Deleted lists""";

  /// ```dart
  /// "Failed to load trash."
  /// ```
  String get failedToLoadTrash => """Failed to load trash.""";

  /// ```dart
  /// "No deleted lists."
  /// ```
  String get listTrashEmpty => """No deleted lists.""";

  /// ```dart
  /// "Copy link"
  /// ```
  String get copyLink => """Copy link""";

  /// ```dart
  /// "Add to Home screen"
  /// ```
  String get addToHomeScreen => """Add to Home screen""";

  /// ```dart
  /// "Couldn't add the shortcut."
  /// ```
  String get addToHomeScreenFailed => """Couldn't add the shortcut.""";

  /// ```dart
  /// "Remove list"
  /// ```
  String get removeList => """Remove list""";

  /// ```dart
  /// "Edit list"
  /// ```
  String get editList => """Edit list""";

  /// ```dart
  /// "Edit list"
  /// ```
  String get editListTitle => """Edit list""";

  /// ```dart
  /// "Save changes"
  /// ```
  String get saveListButton => """Save changes""";

  /// ```dart
  /// "Failed to update list."
  /// ```
  String get updateListFailed => """Failed to update list.""";

  /// ```dart
  /// "Remove list?"
  /// ```
  String get removeListConfirm => """Remove list?""";

  /// ```dart
  /// "Remove the list "$name"? You can restore it from the trash."
  /// ```
  String removeListConfirmBody(String name) =>
      """Remove the list "$name"? You can restore it from the trash.""";

  /// ```dart
  /// "Failed to remove list."
  /// ```
  String get removeListFailed => """Failed to remove list.""";

  /// ```dart
  /// "Restore list"
  /// ```
  String get restoreList => """Restore list""";

  /// ```dart
  /// "Delete forever"
  /// ```
  String get permanentlyDeleteList => """Delete forever""";

  /// ```dart
  /// "Delete ${_plural(count, one: '1 list', many: '$count lists')} forever?"
  /// ```
  String permanentlyDeleteListsConfirm(int count) =>
      """Delete ${_plural(count, one: '1 list', many: '$count lists')} forever?""";

  /// ```dart
  /// "List removed"
  /// ```
  String get listRemoved => """List removed""";

  /// ```dart
  /// "Archived checklists"
  /// ```
  String get archivedLists => """Archived checklists""";

  /// ```dart
  /// "Archived checklists"
  /// ```
  String get archivedListsTitle => """Archived checklists""";

  /// ```dart
  /// "Archived checklists will appear here."
  /// ```
  String get archivedListsEmpty => """Archived checklists will appear here.""";

  /// ```dart
  /// "Failed to load archived checklists."
  /// ```
  String get failedToLoadArchivedLists =>
      """Failed to load archived checklists.""";

  /// ```dart
  /// "Archive"
  /// ```
  String get archiveList => """Archive""";

  /// ```dart
  /// "Unarchive"
  /// ```
  String get unarchiveList => """Unarchive""";

  /// ```dart
  /// "Checklist archived"
  /// ```
  String get listArchived => """Checklist archived""";

  /// ```dart
  /// "Failed to archive checklist."
  /// ```
  String get archiveListFailed => """Failed to archive checklist.""";

  /// ```dart
  /// "Failed to unarchive checklist."
  /// ```
  String get unarchiveListFailed => """Failed to unarchive checklist.""";

  /// ```dart
  /// "Duplicate"
  /// ```
  String get duplicateList => """Duplicate""";

  /// ```dart
  /// "Duplicate list"
  /// ```
  String get duplicateListTitle => """Duplicate list""";

  /// ```dart
  /// "Duplicate of $name"
  /// ```
  String duplicateListName(String name) => """Duplicate of $name""";

  /// ```dart
  /// "Set all items to undone"
  /// ```
  String get duplicateListResetDone => """Set all items to undone""";

  /// ```dart
  /// "Failed to duplicate checklist."
  /// ```
  String get duplicateListFailed => """Failed to duplicate checklist.""";

  /// ```dart
  /// "New list"
  /// ```
  String get createList => """New list""";

  /// ```dart
  /// "List name"
  /// ```
  String get listName => """List name""";

  /// ```dart
  /// "Description (optional)"
  /// ```
  String get listDescription => """Description (optional)""";

  /// ```dart
  /// "Icon"
  /// ```
  String get listIcon => """Icon""";

  /// ```dart
  /// "Failed to create list."
  /// ```
  String get createListFailed => """Failed to create list.""";
  ViewItemChecklistsMessages get viewItem => ViewItemChecklistsMessages(this);
  ItemFormChecklistsMessages get itemForm => ItemFormChecklistsMessages(this);
  SortChecklistsMessages get sort => SortChecklistsMessages(this);

  /// ```dart
  /// "${_plural(count, one: '1 item left', many: '$count items left')}"
  /// ```
  String itemsLeft(int count) =>
      """${_plural(count, one: '1 item left', many: '$count items left')}""";

  /// ```dart
  /// "All done 🎉"
  /// ```
  String get allDone => """All done 🎉""";

  /// ```dart
  /// "$done of $total done"
  /// ```
  String listProgress(int done, int total) => """$done of $total done""";

  /// ```dart
  /// "Completed · $when"
  /// ```
  String completedAt(String when) => """Completed · $when""";

  /// ```dart
  /// "Hide progress card"
  /// ```
  String get hideProgressHero => """Hide progress card""";

  /// ```dart
  /// "Sort"
  /// ```
  String get sortTooltip => """Sort""";

  /// ```dart
  /// "Done · $count"
  /// ```
  String doneCount(int count) => """Done · $count""";

  /// ```dart
  /// "Estimated total:"
  /// ```
  String get estimatedTotal => """Estimated total:""";

  /// ```dart
  /// "Uncheck all"
  /// ```
  String get uncheckAll => """Uncheck all""";

  /// ```dart
  /// "Uncheck all items?"
  /// ```
  String get uncheckAllConfirm => """Uncheck all items?""";

  /// ```dart
  /// "Every checked item in this list will be returned to the active list."
  /// ```
  String get uncheckAllConfirmBody =>
      """Every checked item in this list will be returned to the active list.""";

  /// ```dart
  /// "${_plural(count, one: 'Unchecked 1 item', many: 'Unchecked $count items')}"
  /// ```
  String uncheckedCount(int count) =>
      """${_plural(count, one: 'Unchecked 1 item', many: 'Unchecked $count items')}""";

  /// ```dart
  /// "Remove all"
  /// ```
  String get removeAll => """Remove all""";

  /// ```dart
  /// "Remove all done items?"
  /// ```
  String get removeAllConfirm => """Remove all done items?""";

  /// ```dart
  /// "Every checked item in this list will be moved to the trash. You can restore them afterwards."
  /// ```
  String get removeAllConfirmBody =>
      """Every checked item in this list will be moved to the trash. You can restore them afterwards.""";

  /// ```dart
  /// "${_plural(count, one: 'Removed 1 item', many: 'Removed $count items')}"
  /// ```
  String removedCount(int count) =>
      """${_plural(count, one: 'Removed 1 item', many: 'Removed $count items')}""";

  /// ```dart
  /// "Archive all"
  /// ```
  String get archiveAll => """Archive all""";

  /// ```dart
  /// "Archive all done items?"
  /// ```
  String get archiveAllConfirm => """Archive all done items?""";

  /// ```dart
  /// "Every checked item in this list will be moved to the archive. You can unarchive them afterwards."
  /// ```
  String get archiveAllConfirmBody =>
      """Every checked item in this list will be moved to the archive. You can unarchive them afterwards.""";
  ResetOrderChecklistsMessages get resetOrder =>
      ResetOrderChecklistsMessages(this);

  /// ```dart
  /// "Add to $name…"
  /// ```
  String addToList(String name) => """Add to $name…""";

  /// ```dart
  /// "Add your first item…"
  /// ```
  String get addFirstItem => """Add your first item…""";

  /// ```dart
  /// "Nothing on this list yet"
  /// ```
  String get noItemsTitle => """Nothing on this list yet""";

  /// ```dart
  /// "Add your first item with the bar below — set a category, quantity or schedule with the chips."
  /// ```
  String get noItemsBody =>
      """Add your first item with the bar below — set a category, quantity or schedule with the chips.""";

  /// ```dart
  /// "No checklists yet"
  /// ```
  String get noListsTitle => """No checklists yet""";

  /// ```dart
  /// "Create your first list to start tracking groceries, errands, tasks, or anything your household needs to keep on top of."
  /// ```
  String get noListsBody =>
      """Create your first list to start tracking groceries, errands, tasks, or anything your household needs to keep on top of.""";

  /// ```dart
  /// "Create your first list"
  /// ```
  String get createFirstList => """Create your first list""";

  /// ```dart
  /// "Your checklists"
  /// ```
  String get yourChecklists => """Your checklists""";

  /// ```dart
  /// "${_plural(count, one: '1 list', many: '$count lists')}"
  /// ```
  String listsCount(int count) =>
      """${_plural(count, one: '1 list', many: '$count lists')}""";

  /// ```dart
  /// "${_plural(count, one: '1 item', many: '$count items')}"
  /// ```
  String itemsSummary(int count) =>
      """${_plural(count, one: '1 item', many: '$count items')}""";

  /// ```dart
  /// "All done · 0 left"
  /// ```
  String get allDoneSummary => """All done · 0 left""";

  /// ```dart
  /// "All done · $when"
  /// ```
  String allDoneSummaryAt(String when) => """All done · $when""";

  /// ```dart
  /// "New checklist"
  /// ```
  String get newChecklist => """New checklist""";

  /// ```dart
  /// "Create list"
  /// ```
  String get createListButton => """Create list""";

  /// ```dart
  /// "View"
  /// ```
  String get view => """View""";

  /// ```dart
  /// "View"
  /// ```
  String get swipeView => """View""";

  /// ```dart
  /// "Edit"
  /// ```
  String get swipeEdit => """Edit""";

  /// ```dart
  /// "Move"
  /// ```
  String get swipeMove => """Move""";

  /// ```dart
  /// "Copy"
  /// ```
  String get swipeCopy => """Copy""";

  /// ```dart
  /// "Remove"
  /// ```
  String get swipeDelete => """Remove""";

  /// ```dart
  /// "Archive"
  /// ```
  String get swipeArchive => """Archive""";

  /// ```dart
  /// "Check"
  /// ```
  String get swipeCheck => """Check""";

  /// ```dart
  /// "Uncheck"
  /// ```
  String get swipeUncheck => """Uncheck""";

  /// ```dart
  /// "Progress card hidden"
  /// ```
  String get progressHeroHidden => """Progress card hidden""";

  /// ```dart
  /// "More actions"
  /// ```
  String get moreActions => """More actions""";

  /// ```dart
  /// "Color"
  /// ```
  String get listColor => """Color""";
  ListRecurrenceChecklistsMessages get listRecurrence =>
      ListRecurrenceChecklistsMessages(this);

  /// ```dart
  /// "List settings"
  /// ```
  String get listSettingsTitle => """List settings""";

  /// ```dart
  /// "This list's own settings and the values new items start with"
  /// ```
  String get listSettingsBody =>
      """This list's own settings and the values new items start with""";
  PrivacyChecklistsMessages get privacy => PrivacyChecklistsMessages(this);
  ItemDefaultsChecklistsMessages get itemDefaults =>
      ItemDefaultsChecklistsMessages(this);
  ItemTypesChecklistsMessages get itemTypes =>
      ItemTypesChecklistsMessages(this);
  ComposeChecklistsMessages get compose => ComposeChecklistsMessages(this);
  PriceChecklistsMessages get price => PriceChecklistsMessages(this);
  ReuseChecklistsMessages get reuse => ReuseChecklistsMessages(this);

  /// ```dart
  /// "All lists"
  /// ```
  String get allLists => """All lists""";

  /// ```dart
  /// "Items from every list"
  /// ```
  String get allListsSubtitle => """Items from every list""";

  /// ```dart
  /// "Add an item…"
  /// ```
  String get addToAnyList => """Add an item…""";

  /// ```dart
  /// "Add to which list?"
  /// ```
  String get pickListTitle => """Add to which list?""";
  MarkdownChecklistsMessages get markdown => MarkdownChecklistsMessages(this);
}

class SearchChecklistsMessages {
  final ChecklistsMessages _parent;
  const SearchChecklistsMessages(this._parent);

  /// ```dart
  /// "Clear search"
  /// ```
  String get clear => """Clear search""";

  /// ```dart
  /// "Search options"
  /// ```
  String get options => """Search options""";

  /// ```dart
  /// "Include archived"
  /// ```
  String get includeArchived => """Include archived""";

  /// ```dart
  /// "Search all lists"
  /// ```
  String get allLists => """Search all lists""";

  /// ```dart
  /// "Search all inventories"
  /// ```
  String get allInventories => """Search all inventories""";

  /// ```dart
  /// "Archived"
  /// ```
  String get archived => """Archived""";

  /// ```dart
  /// "No match for ${operator}"
  /// ```
  String noMatch(String operator) => """No match for ${operator}""";
  OperatorsSearchChecklistsMessages get operators =>
      OperatorsSearchChecklistsMessages(this);
}

class OperatorsSearchChecklistsMessages {
  final SearchChecklistsMessages _parent;
  const OperatorsSearchChecklistsMessages(this._parent);

  /// ```dart
  /// "cat"
  /// ```
  String get category => """cat""";

  /// ```dart
  /// "label"
  /// ```
  String get label => """label""";

  /// ```dart
  /// "store"
  /// ```
  String get store => """store""";

  /// ```dart
  /// "list"
  /// ```
  String get list => """list""";

  /// ```dart
  /// "is"
  /// ```
  String get isKeyword => """is""";

  /// ```dart
  /// "archived"
  /// ```
  String get archived => """archived""";

  /// ```dart
  /// "yes"
  /// ```
  String get yes => """yes""";

  /// ```dart
  /// "no"
  /// ```
  String get no => """no""";
}

class BarcodeChecklistsMessages {
  final ChecklistsMessages _parent;
  const BarcodeChecklistsMessages(this._parent);

  /// ```dart
  /// "Scan barcode"
  /// ```
  String get scan => """Scan barcode""";

  /// ```dart
  /// "Scan barcode"
  /// ```
  String get scanTitle => """Scan barcode""";

  /// ```dart
  /// "Point your camera at a product barcode"
  /// ```
  String get scanInstructions => """Point your camera at a product barcode""";

  /// ```dart
  /// "Toggle flash"
  /// ```
  String get torch => """Toggle flash""";

  /// ```dart
  /// "Enter manually"
  /// ```
  String get enterManually => """Enter manually""";

  /// ```dart
  /// "Enter barcode"
  /// ```
  String get manualTitle => """Enter barcode""";

  /// ```dart
  /// "Barcode number"
  /// ```
  String get manualHint => """Barcode number""";

  /// ```dart
  /// "That doesn't look like a valid barcode"
  /// ```
  String get invalidBarcode => """That doesn't look like a valid barcode""";

  /// ```dart
  /// "Couldn't find product info for that barcode"
  /// ```
  String get notFound => """Couldn't find product info for that barcode""";

  /// ```dart
  /// "Products provided by ${linkStart}Open Food Facts${linkEnd}, ${linkStart}Open Beauty Facts${linkEnd} and ${linkStart}Open Products Facts${linkEnd}, external community databases that Pantry does not own or control."
  /// ```
  String disclaimer(String linkStart, String linkEnd) =>
      """Products provided by ${linkStart}Open Food Facts${linkEnd}, ${linkStart}Open Beauty Facts${linkEnd} and ${linkStart}Open Products Facts${linkEnd}, external community databases that Pantry does not own or control.""";
}

class FiltersChecklistsMessages {
  final ChecklistsMessages _parent;
  const FiltersChecklistsMessages(this._parent);

  /// ```dart
  /// "Clear filters"
  /// ```
  String get clear => """Clear filters""";

  /// ```dart
  /// "Lists"
  /// ```
  String get lists => """Lists""";

  /// ```dart
  /// "Categories"
  /// ```
  String get categories => """Categories""";

  /// ```dart
  /// "Stores"
  /// ```
  String get stores => """Stores""";

  /// ```dart
  /// "Labels"
  /// ```
  String get labels => """Labels""";

  /// ```dart
  /// "All lists"
  /// ```
  String get allLists => """All lists""";

  /// ```dart
  /// "All categories"
  /// ```
  String get allCategories => """All categories""";

  /// ```dart
  /// "All stores"
  /// ```
  String get allStores => """All stores""";

  /// ```dart
  /// "All labels"
  /// ```
  String get allLabels => """All labels""";

  /// ```dart
  /// "No category"
  /// ```
  String get noCategory => """No category""";

  /// ```dart
  /// "No stores"
  /// ```
  String get noStores => """No stores""";

  /// ```dart
  /// "No label"
  /// ```
  String get noLabels => """No label""";

  /// ```dart
  /// "Price"
  /// ```
  String get price => """Price""";

  /// ```dart
  /// "Any currency"
  /// ```
  String get anyCurrency => """Any currency""";
}

class TasksSyncChecklistsMessages {
  final ChecklistsMessages _parent;
  const TasksSyncChecklistsMessages(this._parent);

  /// ```dart
  /// "Sync with Tasks …"
  /// ```
  String get menuAction => """Sync with Tasks …""";

  /// ```dart
  /// "Sync with Tasks"
  /// ```
  String get title => """Sync with Tasks""";

  /// ```dart
  /// "Items on this list show up in Nextcloud Tasks and any to-do app connected to your account. Only you see them; other members can turn this on for themselves."
  /// ```
  String get hint =>
      """Items on this list show up in Nextcloud Tasks and any to-do app connected to your account. Only you see them; other members can turn this on for themselves.""";

  /// ```dart
  /// "The task list this list synced into is gone or can no longer be changed. Pick another one."
  /// ```
  String get taskListGone =>
      """The task list this list synced into is gone or can no longer be changed. Pick another one.""";

  /// ```dart
  /// "Task list"
  /// ```
  String get taskList => """Task list""";

  /// ```dart
  /// "New task list"
  /// ```
  String get newTaskList => """New task list""";

  /// ```dart
  /// "Name of the new task list"
  /// ```
  String get newName => """Name of the new task list""";

  /// ```dart
  /// "Items to sync"
  /// ```
  String get scope => """Items to sync""";

  /// ```dart
  /// "All items"
  /// ```
  String get scopeAll => """All items""";

  /// ```dart
  /// "Only scheduled items"
  /// ```
  String get scopeScheduled => """Only scheduled items""";

  /// ```dart
  /// "Turn on"
  /// ```
  String get turnOn => """Turn on""";

  /// ```dart
  /// "Save"
  /// ```
  String get save => """Save""";

  /// ```dart
  /// "Cancel"
  /// ```
  String get cancel => """Cancel""";

  /// ```dart
  /// "Turn off"
  /// ```
  String get turnOff => """Turn off""";

  /// ```dart
  /// "Back"
  /// ```
  String get back => """Back""";

  /// ```dart
  /// "What should happen to the synced tasks?"
  /// ```
  String get offQuestion => """What should happen to the synced tasks?""";

  /// ```dart
  /// "Remove the synced tasks"
  /// ```
  String get removeTasks => """Remove the synced tasks""";

  /// ```dart
  /// "Keep them as normal tasks"
  /// ```
  String get keepTasks => """Keep them as normal tasks""";

  /// ```dart
  /// "The tasks are removed from Tasks. A task list Pantry created is removed too once it is empty."
  /// ```
  String get removeTasksHint =>
      """The tasks are removed from Tasks. A task list Pantry created is removed too once it is empty.""";

  /// ```dart
  /// "The tasks stay in Tasks as your own. Changes in Pantry no longer reach them, and changes to them no longer reach Pantry."
  /// ```
  String get keepTasksHint =>
      """The tasks stay in Tasks as your own. Changes in Pantry no longer reach them, and changes to them no longer reach Pantry.""";

  /// ```dart
  /// "Tasks sync is on"
  /// ```
  String get turnedOn => """Tasks sync is on""";

  /// ```dart
  /// "Tasks sync is off"
  /// ```
  String get turnedOff => """Tasks sync is off""";

  /// ```dart
  /// "Couldn't load your task lists."
  /// ```
  String get loadFailed => """Couldn't load your task lists.""";

  /// ```dart
  /// "Couldn't update Tasks sync."
  /// ```
  String get saveFailed => """Couldn't update Tasks sync.""";

  /// ```dart
  /// "Sync to Tasks"
  /// ```
  String get syncToTasks => """Sync to Tasks""";

  /// ```dart
  /// "To Tasks"
  /// ```
  String get swipeSyncToTasks => """To Tasks""";

  /// ```dart
  /// ""$name" is back in your Tasks"
  /// ```
  String relinked(String name) => """"$name" is back in your Tasks""";

  /// ```dart
  /// "Couldn't sync the item to Tasks."
  /// ```
  String get relinkFailed => """Couldn't sync the item to Tasks.""";
}

class MenuChecklistsMessages {
  final ChecklistsMessages _parent;
  const MenuChecklistsMessages(this._parent);

  /// ```dart
  /// "Sort & view"
  /// ```
  String get sortAndView => """Sort & view""";

  /// ```dart
  /// "More display settings…"
  /// ```
  String get moreDisplaySettings => """More display settings…""";

  /// ```dart
  /// "Manage"
  /// ```
  String get manage => """Manage""";

  /// ```dart
  /// "List"
  /// ```
  String get list => """List""";

  /// ```dart
  /// "Shopping"
  /// ```
  String get shopping => """Shopping""";

  /// ```dart
  /// "Developer"
  /// ```
  String get developer => """Developer""";
}

class BatchChecklistsMessages {
  final ChecklistsMessages _parent;
  const BatchChecklistsMessages(this._parent);

  /// ```dart
  /// "${_plural(count, one: '1 selected', many: '$count selected')}"
  /// ```
  String selected(int count) =>
      """${_plural(count, one: '1 selected', many: '$count selected')}""";

  /// ```dart
  /// "Move items to"
  /// ```
  String get moveTitle => """Move items to""";

  /// ```dart
  /// "Copy items to"
  /// ```
  String get copyTitle => """Copy items to""";

  /// ```dart
  /// "Set category"
  /// ```
  String get categoryTitle => """Set category""";

  /// ```dart
  /// "Set stores"
  /// ```
  String get storesTitle => """Set stores""";

  /// ```dart
  /// "Set labels"
  /// ```
  String get labelsTitle => """Set labels""";

  /// ```dart
  /// "No category"
  /// ```
  String get clearCategory => """No category""";

  /// ```dart
  /// "The selected items are on different lists, which share no categories."
  /// ```
  String get noSharedCategories =>
      """The selected items are on different lists, which share no categories.""";

  /// ```dart
  /// "The selected items are on different lists, which share no labels."
  /// ```
  String get noSharedLabels =>
      """The selected items are on different lists, which share no labels.""";

  /// ```dart
  /// "Move"
  /// ```
  String get move => """Move""";

  /// ```dart
  /// "Copy"
  /// ```
  String get copy => """Copy""";

  /// ```dart
  /// "Category"
  /// ```
  String get category => """Category""";

  /// ```dart
  /// "Stores"
  /// ```
  String get stores => """Stores""";

  /// ```dart
  /// "Labels"
  /// ```
  String get labels => """Labels""";

  /// ```dart
  /// "Delete"
  /// ```
  String get delete => """Delete""";

  /// ```dart
  /// "Archive"
  /// ```
  String get archive => """Archive""";

  /// ```dart
  /// "Unarchive"
  /// ```
  String get unarchive => """Unarchive""";

  /// ```dart
  /// "Delete items?"
  /// ```
  String get deleteConfirmTitle => """Delete items?""";

  /// ```dart
  /// "${_plural(count, one: 'Delete 1 selected item? You can restore it from the trash.', many: 'Delete $count selected items? You can restore them from the trash.')}"
  /// ```
  String deleteConfirmBody(int count) =>
      """${_plural(count, one: 'Delete 1 selected item? You can restore it from the trash.', many: 'Delete $count selected items? You can restore them from the trash.')}""";

  /// ```dart
  /// "${_plural(count, one: 'Moved 1 item', many: 'Moved $count items')}"
  /// ```
  String moved(int count) =>
      """${_plural(count, one: 'Moved 1 item', many: 'Moved $count items')}""";

  /// ```dart
  /// "${_plural(count, one: 'Copied 1 item', many: 'Copied $count items')}"
  /// ```
  String copied(int count) =>
      """${_plural(count, one: 'Copied 1 item', many: 'Copied $count items')}""";

  /// ```dart
  /// "${_plural(count, one: 'Deleted 1 item', many: 'Deleted $count items')}"
  /// ```
  String deleted(int count) =>
      """${_plural(count, one: 'Deleted 1 item', many: 'Deleted $count items')}""";

  /// ```dart
  /// "${_plural(count, one: 'Restored 1 item', many: 'Restored $count items')}"
  /// ```
  String restored(int count) =>
      """${_plural(count, one: 'Restored 1 item', many: 'Restored $count items')}""";

  /// ```dart
  /// "${_plural(count, one: 'Archived 1 item', many: 'Archived $count items')}"
  /// ```
  String archived(int count) =>
      """${_plural(count, one: 'Archived 1 item', many: 'Archived $count items')}""";

  /// ```dart
  /// "${_plural(count, one: 'Unarchived 1 item', many: 'Unarchived $count items')}"
  /// ```
  String unarchived(int count) =>
      """${_plural(count, one: 'Unarchived 1 item', many: 'Unarchived $count items')}""";

  /// ```dart
  /// "${_plural(count, one: 'Updated 1 item', many: 'Updated $count items')}"
  /// ```
  String categorySet(int count) =>
      """${_plural(count, one: 'Updated 1 item', many: 'Updated $count items')}""";

  /// ```dart
  /// "${_plural(count, one: 'Updated 1 item', many: 'Updated $count items')}"
  /// ```
  String storesSet(int count) =>
      """${_plural(count, one: 'Updated 1 item', many: 'Updated $count items')}""";

  /// ```dart
  /// "${_plural(count, one: 'Updated 1 item', many: 'Updated $count items')}"
  /// ```
  String labelsSet(int count) =>
      """${_plural(count, one: 'Updated 1 item', many: 'Updated $count items')}""";

  /// ```dart
  /// "${_plural(count, one: '1 skipped', many: '$count skipped')}"
  /// ```
  String skipped(int count) =>
      """${_plural(count, one: '1 skipped', many: '$count skipped')}""";

  /// ```dart
  /// "Something went wrong. Please try again."
  /// ```
  String get failed => """Something went wrong. Please try again.""";
}

class ViewItemChecklistsMessages {
  final ChecklistsMessages _parent;
  const ViewItemChecklistsMessages(this._parent);

  /// ```dart
  /// "Quantity:"
  /// ```
  String get quantity => """Quantity:""";

  /// ```dart
  /// "Category:"
  /// ```
  String get category => """Category:""";

  /// ```dart
  /// "Recurrence:"
  /// ```
  String get recurrence => """Recurrence:""";

  /// ```dart
  /// "Next due:"
  /// ```
  String get nextDue => """Next due:""";

  /// ```dart
  /// "Next due (from completion):"
  /// ```
  String get nextDueFromCompletion => """Next due (from completion):""";

  /// ```dart
  /// "Overdue"
  /// ```
  String get overdue => """Overdue""";

  /// ```dart
  /// "Quantity"
  /// ```
  String get quantityLabel => """Quantity""";

  /// ```dart
  /// "Recurrence"
  /// ```
  String get typeLabel => """Recurrence""";

  /// ```dart
  /// "Price"
  /// ```
  String get priceLabel => """Price""";

  /// ```dart
  /// "Barcode"
  /// ```
  String get barcodeLabel => """Barcode""";

  /// ```dart
  /// "Description"
  /// ```
  String get descriptionLabel => """Description""";

  /// ```dart
  /// "No description added."
  /// ```
  String get noDescription => """No description added.""";

  /// ```dart
  /// "Added by $name · $time"
  /// ```
  String addedByMeta(String name, String time) => """Added by $name · $time""";

  /// ```dart
  /// "Added by you · $time"
  /// ```
  String addedByYouMeta(String time) => """Added by you · $time""";

  /// ```dart
  /// "Added $time"
  /// ```
  String addedMeta(String time) => """Added $time""";

  /// ```dart
  /// "Done by $name · $time"
  /// ```
  String doneByMeta(String name, String time) => """Done by $name · $time""";

  /// ```dart
  /// "Done by you · $time"
  /// ```
  String doneByYouMeta(String time) => """Done by you · $time""";

  /// ```dart
  /// "Done $time"
  /// ```
  String doneMeta(String time) => """Done $time""";

  /// ```dart
  /// "just now"
  /// ```
  String get relJustNow => """just now""";

  /// ```dart
  /// "today"
  /// ```
  String get relToday => """today""";

  /// ```dart
  /// "yesterday"
  /// ```
  String get relYesterday => """yesterday""";

  /// ```dart
  /// "$n days ago"
  /// ```
  String relDaysAgo(int n) => """$n days ago""";

  /// ```dart
  /// "${_plural(n, one: '1 week ago', many: '$n weeks ago')}"
  /// ```
  String relWeeksAgo(int n) =>
      """${_plural(n, one: '1 week ago', many: '$n weeks ago')}""";

  /// ```dart
  /// "${_plural(n, one: '1 month ago', many: '$n months ago')}"
  /// ```
  String relMonthsAgo(int n) =>
      """${_plural(n, one: '1 month ago', many: '$n months ago')}""";

  /// ```dart
  /// "${_plural(n, one: '1 year ago', many: '$n years ago')}"
  /// ```
  String relYearsAgo(int n) =>
      """${_plural(n, one: '1 year ago', many: '$n years ago')}""";
}

class ItemFormChecklistsMessages {
  final ChecklistsMessages _parent;
  const ItemFormChecklistsMessages(this._parent);

  /// ```dart
  /// "Add item"
  /// ```
  String get addTitle => """Add item""";

  /// ```dart
  /// "Add details"
  /// ```
  String get addDetails => """Add details""";

  /// ```dart
  /// "Edit item"
  /// ```
  String get editTitle => """Edit item""";

  /// ```dart
  /// "Item name"
  /// ```
  String get name => """Item name""";

  /// ```dart
  /// "Description"
  /// ```
  String get description => """Description""";

  /// ```dart
  /// "Quantity"
  /// ```
  String get quantity => """Quantity""";

  /// ```dart
  /// "Category"
  /// ```
  String get category => """Category""";

  /// ```dart
  /// "None"
  /// ```
  String get noCategory => """None""";

  /// ```dart
  /// "No categories available."
  /// ```
  String get noCategories => """No categories available.""";

  /// ```dart
  /// "New category"
  /// ```
  String get createCategory => """New category""";

  /// ```dart
  /// "Name"
  /// ```
  String get categoryName => """Name""";

  /// ```dart
  /// "Icon"
  /// ```
  String get categoryIcon => """Icon""";

  /// ```dart
  /// "Color"
  /// ```
  String get categoryColor => """Color""";

  /// ```dart
  /// "Category created."
  /// ```
  String get categoryCreated => """Category created.""";

  /// ```dart
  /// "Failed to create category."
  /// ```
  String get categoryCreateFailed => """Failed to create category.""";

  /// ```dart
  /// "Stores"
  /// ```
  String get stores => """Stores""";

  /// ```dart
  /// "None"
  /// ```
  String get noStores => """None""";

  /// ```dart
  /// "New store"
  /// ```
  String get createStore => """New store""";

  /// ```dart
  /// "Change"
  /// ```
  String get storesChange => """Change""";

  /// ```dart
  /// "Pick some"
  /// ```
  String get storesPick => """Pick some""";

  /// ```dart
  /// "Labels"
  /// ```
  String get labels => """Labels""";

  /// ```dart
  /// "None"
  /// ```
  String get noLabels => """None""";

  /// ```dart
  /// "New label"
  /// ```
  String get createLabel => """New label""";

  /// ```dart
  /// "Change"
  /// ```
  String get labelsChange => """Change""";

  /// ```dart
  /// "Pick some"
  /// ```
  String get labelsPick => """Pick some""";

  /// ```dart
  /// "Repeat"
  /// ```
  String get repeat => """Repeat""";

  /// ```dart
  /// "Once"
  /// ```
  String get once => """Once""";

  /// ```dart
  /// "Delete this item once it is marked as done."
  /// ```
  String get onceDescription =>
      """Delete this item once it is marked as done.""";

  /// ```dart
  /// "Image"
  /// ```
  String get image => """Image""";

  /// ```dart
  /// "Barcode"
  /// ```
  String get barcode => """Barcode""";

  /// ```dart
  /// "e.g. 0062338016108"
  /// ```
  String get barcodeHint => """e.g. 0062338016108""";

  /// ```dart
  /// "Add image"
  /// ```
  String get addImage => """Add image""";

  /// ```dart
  /// "Take photo"
  /// ```
  String get takePhoto => """Take photo""";

  /// ```dart
  /// "From device"
  /// ```
  String get fromDevice => """From device""";

  /// ```dart
  /// "From computer"
  /// ```
  String get fromComputer => """From computer""";

  /// ```dart
  /// "From Nextcloud"
  /// ```
  String get fromNextcloud => """From Nextcloud""";

  /// ```dart
  /// "Replace"
  /// ```
  String get replaceImage => """Replace""";

  /// ```dart
  /// "Remove"
  /// ```
  String get removeImage => """Remove""";

  /// ```dart
  /// "No connection — the image will be attached once you are back online."
  /// ```
  String get imageQueuedOffline =>
      """No connection — the image will be attached once you are back online.""";

  /// ```dart
  /// "Failed to save item."
  /// ```
  String get saveFailed => """Failed to save item.""";

  /// ```dart
  /// "Failed to delete item."
  /// ```
  String get deleteFailed => """Failed to delete item.""";

  /// ```dart
  /// "Delete this item?"
  /// ```
  String get deleteConfirm => """Delete this item?""";

  /// ```dart
  /// "Save changes"
  /// ```
  String get save => """Save changes""";

  /// ```dart
  /// "Add a description (optional)"
  /// ```
  String get descHint => """Add a description (optional)""";

  /// ```dart
  /// "Change"
  /// ```
  String get categoryChange => """Change""";

  /// ```dart
  /// "Pick one"
  /// ```
  String get categoryPick => """Pick one""";

  /// ```dart
  /// "Untitled item"
  /// ```
  String get untitledItem => """Untitled item""";

  /// ```dart
  /// "Staple item"
  /// ```
  String get typeStaple => """Staple item""";

  /// ```dart
  /// "One-time item"
  /// ```
  String get typeOnce => """One-time item""";

  /// ```dart
  /// "Recurring"
  /// ```
  String get typeRecurring => """Recurring""";
}

class SortChecklistsMessages {
  final ChecklistsMessages _parent;
  const SortChecklistsMessages(this._parent);

  /// ```dart
  /// "Newest first"
  /// ```
  String get newestFirst => """Newest first""";

  /// ```dart
  /// "Oldest first"
  /// ```
  String get oldestFirst => """Oldest first""";

  /// ```dart
  /// "Name A–Z"
  /// ```
  String get nameAZ => """Name A–Z""";

  /// ```dart
  /// "Name Z–A"
  /// ```
  String get nameZA => """Name Z–A""";

  /// ```dart
  /// "By category"
  /// ```
  String get category => """By category""";

  /// ```dart
  /// "By store"
  /// ```
  String get store => """By store""";

  /// ```dart
  /// "Custom"
  /// ```
  String get custom => """Custom""";
}

class ResetOrderChecklistsMessages {
  final ChecklistsMessages _parent;
  const ResetOrderChecklistsMessages(this._parent);

  /// ```dart
  /// "Reset custom order…"
  /// ```
  String get menuLabel => """Reset custom order…""";

  /// ```dart
  /// "Reset custom order to…"
  /// ```
  String get pickTitle => """Reset custom order to…""";

  /// ```dart
  /// "Reset custom order?"
  /// ```
  String get confirmTitle => """Reset custom order?""";

  /// ```dart
  /// "This overwrites the current custom order for this list. You can rearrange items afterwards."
  /// ```
  String get confirmBody =>
      """This overwrites the current custom order for this list. You can rearrange items afterwards.""";

  /// ```dart
  /// "Reset order"
  /// ```
  String get action => """Reset order""";

  /// ```dart
  /// "Custom order reset"
  /// ```
  String get success => """Custom order reset""";

  /// ```dart
  /// "Date added"
  /// ```
  String get basisDateAdded => """Date added""";

  /// ```dart
  /// "Name A–Z"
  /// ```
  String get basisNameAsc => """Name A–Z""";

  /// ```dart
  /// "Name Z–A"
  /// ```
  String get basisNameDesc => """Name Z–A""";
}

class ListRecurrenceChecklistsMessages {
  final ChecklistsMessages _parent;
  const ListRecurrenceChecklistsMessages(this._parent);

  /// ```dart
  /// "Default recurrence"
  /// ```
  String get label => """Default recurrence""";

  /// ```dart
  /// "Remember last"
  /// ```
  String get remember => """Remember last""";

  /// ```dart
  /// "New items start with the same recurrence as the last item added to this list."
  /// ```
  String get rememberHint =>
      """New items start with the same recurrence as the last item added to this list.""";

  /// ```dart
  /// "None"
  /// ```
  String get none => """None""";

  /// ```dart
  /// "New items stay on the list after they are marked done."
  /// ```
  String get noneHint =>
      """New items stay on the list after they are marked done.""";

  /// ```dart
  /// "One-time"
  /// ```
  String get once => """One-time""";

  /// ```dart
  /// "New items are removed from the list once marked done."
  /// ```
  String get onceHint =>
      """New items are removed from the list once marked done.""";

  /// ```dart
  /// "Recurring"
  /// ```
  String get recurring => """Recurring""";

  /// ```dart
  /// "New items come back on the schedule below."
  /// ```
  String get recurringHint => """New items come back on the schedule below.""";
}

class PrivacyChecklistsMessages {
  final ChecklistsMessages _parent;
  const PrivacyChecklistsMessages(this._parent);

  /// ```dart
  /// "Private"
  /// ```
  String get label => """Private""";

  /// ```dart
  /// "Only you and the people you share it with can see it. House admins can't see it either."
  /// ```
  String get hint =>
      """Only you and the people you share it with can see it. House admins can't see it either.""";

  /// ```dart
  /// "The list becomes yours. Everyone else loses access unless you share it with them."
  /// ```
  String get takeoverHint =>
      """The list becomes yours. Everyone else loses access unless you share it with them.""";

  /// ```dart
  /// "Private: only its owner and the people they share it with can see it"
  /// ```
  String get badge =>
      """Private: only its owner and the people they share it with can see it""";

  /// ```dart
  /// "Give to"
  /// ```
  String get giveTo => """Give to""";

  /// ```dart
  /// "Choose a member"
  /// ```
  String get giveToPlaceholder => """Choose a member""";

  /// ```dart
  /// "They become the owner. You lose access unless they share it with you."
  /// ```
  String get giveToPrivateHint =>
      """They become the owner. You lose access unless they share it with you.""";

  /// ```dart
  /// "The list becomes private to them. Everyone else, you included, loses access unless they share it."
  /// ```
  String get giveToHouseHint =>
      """The list becomes private to them. Everyone else, you included, loses access unless they share it.""";

  /// ```dart
  /// "Don't give it away"
  /// ```
  String get keepOwner => """Don't give it away""";

  /// ```dart
  /// "Couldn't change who can see this list"
  /// ```
  String get changeFailed => """Couldn't change who can see this list""";

  /// ```dart
  /// "Couldn't give this list away"
  /// ```
  String get giveFailed => """Couldn't give this list away""";

  /// ```dart
  /// "${name} now owns this list"
  /// ```
  String given(String name) => """${name} now owns this list""";
}

class ItemDefaultsChecklistsMessages {
  final ChecklistsMessages _parent;
  const ItemDefaultsChecklistsMessages(this._parent);

  /// ```dart
  /// "Item defaults"
  /// ```
  String get title => """Item defaults""";

  /// ```dart
  /// "New items on this list start with these values."
  /// ```
  String get intro => """New items on this list start with these values.""";

  /// ```dart
  /// "Only people who can edit this list can change its item defaults."
  /// ```
  String get readOnly =>
      """Only people who can edit this list can change its item defaults.""";

  /// ```dart
  /// "Edit item defaults"
  /// ```
  String get edit => """Edit item defaults""";

  /// ```dart
  /// "Not set"
  /// ```
  String get modeNone => """Not set""";

  /// ```dart
  /// "Fixed"
  /// ```
  String get modeFixed => """Fixed""";

  /// ```dart
  /// "Remember last"
  /// ```
  String get modeRemember => """Remember last""";

  /// ```dart
  /// "Field default"
  /// ```
  String get modeFieldDefault => """Field default""";

  /// ```dart
  /// "New items start without a value."
  /// ```
  String get noneHint => """New items start without a value.""";

  /// ```dart
  /// "New items always start with the value below."
  /// ```
  String get fixedHint => """New items always start with the value below.""";

  /// ```dart
  /// "New items start with the value of the last item added to this list."
  /// ```
  String get rememberHint =>
      """New items start with the value of the last item added to this list.""";

  /// ```dart
  /// "${field}: last used"
  /// ```
  String lastUsed(String field) => """${field}: last used""";

  /// ```dart
  /// "Uses the field default: ${value}"
  /// ```
  String inheritValue(String value) => """Uses the field default: ${value}""";

  /// ```dart
  /// "Uses the field default, which is empty."
  /// ```
  String get inheritEmpty => """Uses the field default, which is empty.""";

  /// ```dart
  /// "${_plural(count, one: 'In 1 day', many: 'In ${count} days')}"
  /// ```
  String inDays(int count) =>
      """${_plural(count, one: 'In 1 day', many: 'In ${count} days')}""";

  /// ```dart
  /// "${_plural(count, one: '1 field set', many: '${count} fields set')}"
  /// ```
  String fieldsSet(int count) =>
      """${_plural(count, one: '1 field set', many: '${count} fields set')}""";

  /// ```dart
  /// "Checked"
  /// ```
  String get checked => """Checked""";
}

class ItemTypesChecklistsMessages {
  final ChecklistsMessages _parent;
  const ItemTypesChecklistsMessages(this._parent);

  /// ```dart
  /// "Recurrence"
  /// ```
  String get label => """Recurrence""";

  /// ```dart
  /// "Staple"
  /// ```
  String get staple => """Staple""";

  /// ```dart
  /// "Stays on the list after you complete it"
  /// ```
  String get stapleBody => """Stays on the list after you complete it""";

  /// ```dart
  /// "One-time"
  /// ```
  String get onceTime => """One-time""";

  /// ```dart
  /// "Removed once you complete it"
  /// ```
  String get onceTimeBody => """Removed once you complete it""";

  /// ```dart
  /// "Recurring"
  /// ```
  String get recurring => """Recurring""";

  /// ```dart
  /// "Comes back on a schedule"
  /// ```
  String get recurringBody => """Comes back on a schedule""";

  /// ```dart
  /// "Weekly"
  /// ```
  String get weekly => """Weekly""";

  /// ```dart
  /// "Every $n wks"
  /// ```
  String everyNWeeks(int n) => """Every $n wks""";
}

class ComposeChecklistsMessages {
  final ChecklistsMessages _parent;
  const ComposeChecklistsMessages(this._parent);

  /// ```dart
  /// "Open the full form"
  /// ```
  String get expand => """Open the full form""";

  /// ```dart
  /// "Category"
  /// ```
  String get chipCategory => """Category""";

  /// ```dart
  /// "Stores"
  /// ```
  String get chipStore => """Stores""";

  /// ```dart
  /// "Labels"
  /// ```
  String get chipLabel => """Labels""";

  /// ```dart
  /// "Quantity"
  /// ```
  String get chipQuantity => """Quantity""";

  /// ```dart
  /// "Recurrence"
  /// ```
  String get chipType => """Recurrence""";

  /// ```dart
  /// "Image"
  /// ```
  String get chipImage => """Image""";

  /// ```dart
  /// "Description"
  /// ```
  String get chipDescription => """Description""";

  /// ```dart
  /// "Notes, instructions, links…"
  /// ```
  String get descHint => """Notes, instructions, links…""";

  /// ```dart
  /// "e.g. 2 L, 500 g"
  /// ```
  String get qtyHint => """e.g. 2 L, 500 g""";

  /// ```dart
  /// "＋ / − change the number and keep the unit."
  /// ```
  String get qtyStepperHelp => """＋ / − change the number and keep the unit.""";

  /// ```dart
  /// "None"
  /// ```
  String get none => """None""";

  /// ```dart
  /// "Every"
  /// ```
  String get every => """Every""";

  /// ```dart
  /// "week"
  /// ```
  String get week => """week""";

  /// ```dart
  /// "weeks"
  /// ```
  String get weeks => """weeks""";

  /// ```dart
  /// "List"
  /// ```
  String get chipTargetList => """List""";

  /// ```dart
  /// "Pick a list"
  /// ```
  String get pickTargetList => """Pick a list""";

  /// ```dart
  /// "Multiple"
  /// ```
  String get multiple => """Multiple""";

  /// ```dart
  /// "Separate items by new lines"
  /// ```
  String get multipleHint => """Separate items by new lines""";

  /// ```dart
  /// "Suggested"
  /// ```
  String get suggested => """Suggested""";

  /// ```dart
  /// "Remove suggestion"
  /// ```
  String get dropSuggestion => """Remove suggestion""";
}

class PriceChecklistsMessages {
  final ChecklistsMessages _parent;
  const PriceChecklistsMessages(this._parent);

  /// ```dart
  /// "Price"
  /// ```
  String get label => """Price""";

  /// ```dart
  /// "Set"
  /// ```
  String get set => """Set""";

  /// ```dart
  /// "Range"
  /// ```
  String get range => """Range""";

  /// ```dart
  /// "Amount"
  /// ```
  String get amount => """Amount""";

  /// ```dart
  /// "Min"
  /// ```
  String get min => """Min""";

  /// ```dart
  /// "Max"
  /// ```
  String get max => """Max""";

  /// ```dart
  /// "Currency"
  /// ```
  String get currency => """Currency""";

  /// ```dart
  /// "Clear price"
  /// ```
  String get clear => """Clear price""";

  /// ```dart
  /// "Any store"
  /// ```
  String get anyStore => """Any store""";

  /// ```dart
  /// "Store"
  /// ```
  String get store => """Store""";

  /// ```dart
  /// "Add price"
  /// ```
  String get addPrice => """Add price""";

  /// ```dart
  /// "Remove price"
  /// ```
  String get removePrice => """Remove price""";
}

class ReuseChecklistsMessages {
  final ChecklistsMessages _parent;
  const ReuseChecklistsMessages(this._parent);

  /// ```dart
  /// "Item already exists"
  /// ```
  String get dialogTitle => """Item already exists""";

  /// ```dart
  /// "An item named "$name" already exists in this list. Reuse it instead of adding a new one?"
  /// ```
  String dialogBody(String name) =>
      """An item named "$name" already exists in this list. Reuse it instead of adding a new one?""";

  /// ```dart
  /// "Reuse existing"
  /// ```
  String get reuseExisting => """Reuse existing""";

  /// ```dart
  /// "Add anyway"
  /// ```
  String get addAnyway => """Add anyway""";

  /// ```dart
  /// "Reused existing item “$name”"
  /// ```
  String reusedSnack(String name) => """Reused existing item “$name”""";

  /// ```dart
  /// "Already on this list"
  /// ```
  String get suggestionsHeader => """Already on this list""";

  /// ```dart
  /// "Archived"
  /// ```
  String get archivedBadge => """Archived""";

  /// ```dart
  /// "An archived item named "$name" already exists. Reuse it instead of adding a new one? It will be unarchived."
  /// ```
  String archivedDialogBody(String name) =>
      """An archived item named "$name" already exists. Reuse it instead of adding a new one? It will be unarchived.""";

  /// ```dart
  /// "Reused archived item “$name”"
  /// ```
  String reusedArchivedSnack(String name) => """Reused archived item “$name”""";
}

class MarkdownChecklistsMessages {
  final ChecklistsMessages _parent;
  const MarkdownChecklistsMessages(this._parent);

  /// ```dart
  /// "Exported $date"
  /// ```
  String exported(String date) => """Exported $date""";

  /// ```dart
  /// "Uncategorized"
  /// ```
  String get uncategorized => """Uncategorized""";

  /// ```dart
  /// "Export to Markdown"
  /// ```
  String get exportTitle => """Export to Markdown""";

  /// ```dart
  /// "Import from Markdown"
  /// ```
  String get importTitle => """Import from Markdown""";

  /// ```dart
  /// "Import to"
  /// ```
  String get importToLabel => """Import to""";

  /// ```dart
  /// "Include completed items"
  /// ```
  String get includeCompleted => """Include completed items""";

  /// ```dart
  /// "Edit the text below to modify the exported list"
  /// ```
  String get editHint => """Edit the text below to modify the exported list""";

  /// ```dart
  /// "Copy"
  /// ```
  String get copy => """Copy""";

  /// ```dart
  /// "Download .md"
  /// ```
  String get download => """Download .md""";

  /// ```dart
  /// "Copied to clipboard"
  /// ```
  String get copied => """Copied to clipboard""";

  /// ```dart
  /// "Could not copy to clipboard"
  /// ```
  String get copyFailed => """Could not copy to clipboard""";

  /// ```dart
  /// "Close"
  /// ```
  String get close => """Close""";

  /// ```dart
  /// "Could not export the file"
  /// ```
  String get shareFailed => """Could not export the file""";

  /// ```dart
  /// "Upload .md file"
  /// ```
  String get uploadFile => """Upload .md file""";

  /// ```dart
  /// "Paste Markdown"
  /// ```
  String get pasteLabel => """Paste Markdown""";

  /// ```dart
  /// "Paste a Markdown list here…"
  /// ```
  String get pastePlaceholder => """Paste a Markdown list here…""";

  /// ```dart
  /// "No list items found in the text."
  /// ```
  String get noneFound => """No list items found in the text.""";

  /// ```dart
  /// "Select all"
  /// ```
  String get selectAll => """Select all""";

  /// ```dart
  /// "Deselect all"
  /// ```
  String get deselectAll => """Deselect all""";

  /// ```dart
  /// "Reuse existing items instead of adding duplicates"
  /// ```
  String get reuseExisting =>
      """Reuse existing items instead of adding duplicates""";

  /// ```dart
  /// "Defaults applied to every imported item"
  /// ```
  String get defaultFields => """Defaults applied to every imported item""";

  /// ```dart
  /// "${_plural(count, one: '1 item found', many: '$count items found')}"
  /// ```
  String itemsFound(int count) =>
      """${_plural(count, one: '1 item found', many: '$count items found')}""";

  /// ```dart
  /// "${_plural(count, one: 'Add 1 item', many: 'Add $count items')}"
  /// ```
  String addItems(int count) =>
      """${_plural(count, one: 'Add 1 item', many: 'Add $count items')}""";

  /// ```dart
  /// "${_plural(count, one: 'Imported 1 item', many: 'Imported $count items')}"
  /// ```
  String imported(int count) =>
      """${_plural(count, one: 'Imported 1 item', many: 'Imported $count items')}""";
}

class ListKindsMessages {
  final Messages _parent;
  const ListKindsMessages(this._parent);

  /// ```dart
  /// "Duplicate as:"
  /// ```
  String get duplicateAs => """Duplicate as:""";

  /// ```dart
  /// "${_plural(count, one: '1 item was skipped because you cannot edit it.', many: '$count items were skipped because you cannot edit them.')}"
  /// ```
  String itemsSkippedNoEdit(int count) =>
      """${_plural(count, one: '1 item was skipped because you cannot edit it.', many: '$count items were skipped because you cannot edit them.')}""";

  /// ```dart
  /// "${_plural(count, one: '1 item could not be unchecked.', many: '$count items could not be unchecked.')}"
  /// ```
  String itemsSkippedUncheck(int count) =>
      """${_plural(count, one: '1 item could not be unchecked.', many: '$count items could not be unchecked.')}""";
  ChecklistListKindsMessages get checklist => ChecklistListKindsMessages(this);
  InventoryListKindsMessages get inventory => InventoryListKindsMessages(this);
  TemplateListKindsMessages get template => TemplateListKindsMessages(this);
}

class ChecklistListKindsMessages {
  final ListKindsMessages _parent;
  const ChecklistListKindsMessages(this._parent);

  /// ```dart
  /// "Checklists"
  /// ```
  String get title => """Checklists""";

  /// ```dart
  /// "Checklist"
  /// ```
  String get name => """Checklist""";

  /// ```dart
  /// "New checklist"
  /// ```
  String get newList => """New checklist""";

  /// ```dart
  /// "Create a checklist"
  /// ```
  String get createTitle => """Create a checklist""";

  /// ```dart
  /// "Edit checklist"
  /// ```
  String get editTitle => """Edit checklist""";

  /// ```dart
  /// "Duplicate checklist"
  /// ```
  String get duplicateTitle => """Duplicate checklist""";

  /// ```dart
  /// "Could not duplicate the checklist"
  /// ```
  String get duplicateFailed => """Could not duplicate the checklist""";

  /// ```dart
  /// "Checklist actions"
  /// ```
  String get listMenu => """Checklist actions""";

  /// ```dart
  /// "Remove checklist"
  /// ```
  String get deleteDialogTitle => """Remove checklist""";

  /// ```dart
  /// "No checklists yet"
  /// ```
  String get emptyTitle => """No checklists yet""";

  /// ```dart
  /// "Create your first checklist to start adding items."
  /// ```
  String get emptyBody =>
      """Create your first checklist to start adding items.""";

  /// ```dart
  /// "Checklists trash"
  /// ```
  String get trashTitle => """Checklists trash""";

  /// ```dart
  /// "Deleted checklists will appear here."
  /// ```
  String get trashEmptyBody => """Deleted checklists will appear here.""";

  /// ```dart
  /// "Archived checklists"
  /// ```
  String get archiveTitle => """Archived checklists""";

  /// ```dart
  /// "No archived checklists"
  /// ```
  String get archiveEmptyTitle => """No archived checklists""";

  /// ```dart
  /// "Archived checklists will appear here."
  /// ```
  String get archiveEmptyBody => """Archived checklists will appear here.""";

  /// ```dart
  /// "This will permanently delete every checklist in the trash, along with all of their items. This cannot be undone."
  /// ```
  String get emptyTrashBody =>
      """This will permanently delete every checklist in the trash, along with all of their items. This cannot be undone.""";

  /// ```dart
  /// "Checklist restored"
  /// ```
  String get listRestored => """Checklist restored""";

  /// ```dart
  /// "Checklist moved to trash"
  /// ```
  String get listMovedToTrash => """Checklist moved to trash""";

  /// ```dart
  /// "Checklist archived"
  /// ```
  String get listArchived => """Checklist archived""";

  /// ```dart
  /// "Checklist unarchived"
  /// ```
  String get listUnarchived => """Checklist unarchived""";
}

class InventoryListKindsMessages {
  final ListKindsMessages _parent;
  const InventoryListKindsMessages(this._parent);

  /// ```dart
  /// "Inventories"
  /// ```
  String get title => """Inventories""";

  /// ```dart
  /// "Inventory"
  /// ```
  String get name => """Inventory""";

  /// ```dart
  /// "New inventory"
  /// ```
  String get newList => """New inventory""";

  /// ```dart
  /// "Create an inventory"
  /// ```
  String get createTitle => """Create an inventory""";

  /// ```dart
  /// "Edit inventory"
  /// ```
  String get editTitle => """Edit inventory""";

  /// ```dart
  /// "Duplicate inventory"
  /// ```
  String get duplicateTitle => """Duplicate inventory""";

  /// ```dart
  /// "Could not duplicate the inventory"
  /// ```
  String get duplicateFailed => """Could not duplicate the inventory""";

  /// ```dart
  /// "Inventory actions"
  /// ```
  String get listMenu => """Inventory actions""";

  /// ```dart
  /// "Remove inventory"
  /// ```
  String get deleteDialogTitle => """Remove inventory""";

  /// ```dart
  /// "No inventories yet"
  /// ```
  String get emptyTitle => """No inventories yet""";

  /// ```dart
  /// "Create your first inventory to start adding items."
  /// ```
  String get emptyBody =>
      """Create your first inventory to start adding items.""";

  /// ```dart
  /// "Inventories trash"
  /// ```
  String get trashTitle => """Inventories trash""";

  /// ```dart
  /// "Deleted inventories will appear here."
  /// ```
  String get trashEmptyBody => """Deleted inventories will appear here.""";

  /// ```dart
  /// "Archived inventories"
  /// ```
  String get archiveTitle => """Archived inventories""";

  /// ```dart
  /// "No archived inventories"
  /// ```
  String get archiveEmptyTitle => """No archived inventories""";

  /// ```dart
  /// "Archived inventories will appear here."
  /// ```
  String get archiveEmptyBody => """Archived inventories will appear here.""";

  /// ```dart
  /// "This will permanently delete every inventory in the trash, along with all of their items. This cannot be undone."
  /// ```
  String get emptyTrashBody =>
      """This will permanently delete every inventory in the trash, along with all of their items. This cannot be undone.""";

  /// ```dart
  /// "Inventory restored"
  /// ```
  String get listRestored => """Inventory restored""";

  /// ```dart
  /// "Inventory moved to trash"
  /// ```
  String get listMovedToTrash => """Inventory moved to trash""";

  /// ```dart
  /// "Inventory archived"
  /// ```
  String get listArchived => """Inventory archived""";

  /// ```dart
  /// "Inventory unarchived"
  /// ```
  String get listUnarchived => """Inventory unarchived""";

  /// ```dart
  /// "All inventories"
  /// ```
  String get allTitle => """All inventories""";

  /// ```dart
  /// "Items from every inventory"
  /// ```
  String get allSubtitle => """Items from every inventory""";
}

class TemplateListKindsMessages {
  final ListKindsMessages _parent;
  const TemplateListKindsMessages(this._parent);

  /// ```dart
  /// "Templates"
  /// ```
  String get title => """Templates""";

  /// ```dart
  /// "Template"
  /// ```
  String get name => """Template""";

  /// ```dart
  /// "New template"
  /// ```
  String get newList => """New template""";

  /// ```dart
  /// "Create a template"
  /// ```
  String get createTitle => """Create a template""";

  /// ```dart
  /// "Edit template"
  /// ```
  String get editTitle => """Edit template""";

  /// ```dart
  /// "Duplicate template"
  /// ```
  String get duplicateTitle => """Duplicate template""";

  /// ```dart
  /// "Could not duplicate the template"
  /// ```
  String get duplicateFailed => """Could not duplicate the template""";

  /// ```dart
  /// "Template actions"
  /// ```
  String get listMenu => """Template actions""";

  /// ```dart
  /// "Remove template"
  /// ```
  String get deleteDialogTitle => """Remove template""";

  /// ```dart
  /// "No templates yet"
  /// ```
  String get emptyTitle => """No templates yet""";

  /// ```dart
  /// "Create your first template to start adding items."
  /// ```
  String get emptyBody =>
      """Create your first template to start adding items.""";

  /// ```dart
  /// "Templates trash"
  /// ```
  String get trashTitle => """Templates trash""";

  /// ```dart
  /// "Deleted templates will appear here."
  /// ```
  String get trashEmptyBody => """Deleted templates will appear here.""";

  /// ```dart
  /// "Archived templates"
  /// ```
  String get archiveTitle => """Archived templates""";

  /// ```dart
  /// "No archived templates"
  /// ```
  String get archiveEmptyTitle => """No archived templates""";

  /// ```dart
  /// "Archived templates will appear here."
  /// ```
  String get archiveEmptyBody => """Archived templates will appear here.""";

  /// ```dart
  /// "This will permanently delete every template in the trash, along with all of their items. This cannot be undone."
  /// ```
  String get emptyTrashBody =>
      """This will permanently delete every template in the trash, along with all of their items. This cannot be undone.""";

  /// ```dart
  /// "Template restored"
  /// ```
  String get listRestored => """Template restored""";

  /// ```dart
  /// "Template moved to trash"
  /// ```
  String get listMovedToTrash => """Template moved to trash""";

  /// ```dart
  /// "Template archived"
  /// ```
  String get listArchived => """Template archived""";

  /// ```dart
  /// "Template unarchived"
  /// ```
  String get listUnarchived => """Template unarchived""";
}

class TemplatesMessages {
  final Messages _parent;
  const TemplatesMessages(this._parent);

  /// ```dart
  /// "Suggestions"
  /// ```
  String get suggestionsHeader => """Suggestions""";

  /// ```dart
  /// "From templates: $names"
  /// ```
  String fromTemplates(String names) => """From templates: $names""";

  /// ```dart
  /// "Added "$name" from a template"
  /// ```
  String addedFromTemplate(String name) => """Added "$name" from a template""";

  /// ```dart
  /// "Could not add the item from the template"
  /// ```
  String get drawFailed => """Could not add the item from the template""";

  /// ```dart
  /// "Templates:"
  /// ```
  String get attachedLabel => """Templates:""";

  /// ```dart
  /// "No templates"
  /// ```
  String get attachedPlaceholder => """No templates""";

  /// ```dart
  /// "Typing a new item suggests matching items from these templates."
  /// ```
  String get attachedHint =>
      """Typing a new item suggests matching items from these templates.""";

  /// ```dart
  /// "Typing a new item suggests matching items from these templates, and from $names, which every list uses."
  /// ```
  String attachedEveryListHint(String names) =>
      """Typing a new item suggests matching items from these templates, and from $names, which every list uses.""";

  /// ```dart
  /// "Suggest in:"
  /// ```
  String get suggestInLabel => """Suggest in:""";

  /// ```dart
  /// "Every list"
  /// ```
  String get everyList => """Every list""";

  /// ```dart
  /// "No lists"
  /// ```
  String get suggestInPlaceholder => """No lists""";

  /// ```dart
  /// "Typing a new item on these lists suggests matching items from this template. Selecting "Every list" includes lists made later."
  /// ```
  String get suggestInHint =>
      """Typing a new item on these lists suggests matching items from this template. Selecting "Every list" includes lists made later.""";

  /// ```dart
  /// "Automatically add new items from attached lists"
  /// ```
  String get learnItems =>
      """Automatically add new items from attached lists""";

  /// ```dart
  /// "An item added on these lists is copied into this template, unless a template attached to that list already has an item with the same name."
  /// ```
  String get learnItemsHint =>
      """An item added on these lists is copied into this template, unless a template attached to that list already has an item with the same name.""";

  /// ```dart
  /// "Learn from lists:"
  /// ```
  String get learnLabel => """Learn from lists:""";

  /// ```dart
  /// "Don't add items from attached lists"
  /// ```
  String get learnOff => """Don't add items from attached lists""";

  /// ```dart
  /// "Add new items and keep them up to date"
  /// ```
  String get updateItems => """Add new items and keep them up to date""";

  /// ```dart
  /// "An item added on these lists is copied into this template, and changing it there changes this template's item of the same name. Each list keeps its own remembered amounts, and an inventory's amount on hand is never copied. Cleared details never reach the template, and an image is only added when the template's item has none. Only people who can edit this template change it this way."
  /// ```
  String get updateItemsHint =>
      """An item added on these lists is copied into this template, and changing it there changes this template's item of the same name. Each list keeps its own remembered amounts, and an inventory's amount on hand is never copied. Cleared details never reach the template, and an image is only added when the template's item has none. Only people who can edit this template change it this way.""";

  /// ```dart
  /// "Details to keep up to date"
  /// ```
  String get updateFieldsLabel => """Details to keep up to date""";

  /// ```dart
  /// "All details"
  /// ```
  String get updateFieldsAll => """All details""";

  /// ```dart
  /// "${_plural(count, one: '1 detail', many: '$count details')}"
  /// ```
  String updateFieldsSome(int count) =>
      """${_plural(count, one: '1 detail', many: '$count details')}""";
  UpdateFieldsTemplatesMessages get updateFields =>
      UpdateFieldsTemplatesMessages(this);

  /// ```dart
  /// "Update template"
  /// ```
  String get updateTemplate => """Update template""";

  /// ```dart
  /// "Pick the template whose "$item" to update."
  /// ```
  String updatePickHint(String item) =>
      """Pick the template whose "$item" to update.""";

  /// ```dart
  /// "${_plural(count, one: '1 detail differs', many: '$count details differ')}"
  /// ```
  String updateDiffering(int count) =>
      """${_plural(count, one: '1 detail differs', many: '$count details differ')}""";

  /// ```dart
  /// "Nothing to change"
  /// ```
  String get updateNothing => """Nothing to change""";

  /// ```dart
  /// "The item in $template already matches this one."
  /// ```
  String updateNothingIn(String template) =>
      """The item in $template already matches this one.""";

  /// ```dart
  /// "Copy the ticked details of this item, as last saved, into $template."
  /// ```
  String updateSummary(String template) =>
      """Copy the ticked details of this item, as last saved, into $template.""";

  /// ```dart
  /// "${_plural(count, one: 'Update 1 detail', many: 'Update $count details')}"
  /// ```
  String updateDetails(int count) =>
      """${_plural(count, one: 'Update 1 detail', many: 'Update $count details')}""";

  /// ```dart
  /// "None"
  /// ```
  String get updateEmpty => """None""";

  /// ```dart
  /// "Has an image"
  /// ```
  String get updateHasImage => """Has an image""";

  /// ```dart
  /// "$field: $value"
  /// ```
  String updateFieldValue(String field, String value) => """$field: $value""";

  /// ```dart
  /// "Reorder point: $value"
  /// ```
  String updateReorderPoint(String value) => """Reorder point: $value""";

  /// ```dart
  /// "Updated $template"
  /// ```
  String updated(String template) => """Updated $template""";

  /// ```dart
  /// "Could not update the template"
  /// ```
  String get updateFailed => """Could not update the template""";

  /// ```dart
  /// "$list ($kind)"
  /// ```
  String listWithKind(String list, String kind) => """$list ($kind)""";

  /// ```dart
  /// "Could not save the attached templates"
  /// ```
  String get attachFailed => """Could not save the attached templates""";

  /// ```dart
  /// "Fill template items from these defaults"
  /// ```
  String get fillLabel => """Fill template items from these defaults""";

  /// ```dart
  /// "When an item is added from a template, the details it leaves empty start with the values above. Each person can override this in their personal settings."
  /// ```
  String get fillHint =>
      """When an item is added from a template, the details it leaves empty start with the values above. Each person can override this in their personal settings.""";

  /// ```dart
  /// "Fill template items from item defaults"
  /// ```
  String get fillPrefLabel => """Fill template items from item defaults""";

  /// ```dart
  /// "When you add an item from a template, fill the details it leaves empty from the list's item defaults. Each list can switch this off in its item defaults."
  /// ```
  String get fillPrefHint =>
      """When you add an item from a template, fill the details it leaves empty from the list's item defaults. Each list can switch this off in its item defaults.""";
  FillPrefNamesTemplatesMessages get fillPrefNames =>
      FillPrefNamesTemplatesMessages(this);

  /// ```dart
  /// "Could not save the setting"
  /// ```
  String get fillPrefFailed => """Could not save the setting""";

  /// ```dart
  /// "Apply to list"
  /// ```
  String get applyToList => """Apply to list""";

  /// ```dart
  /// "Apply template"
  /// ```
  String get applyTemplate => """Apply template""";

  /// ```dart
  /// "Attached to this list"
  /// ```
  String get attachedTemplates => """Attached to this list""";

  /// ```dart
  /// "Other templates"
  /// ```
  String get otherTemplates => """Other templates""";

  /// ```dart
  /// "There are no checklists or inventories to apply this template to."
  /// ```
  String get noTargets =>
      """There are no checklists or inventories to apply this template to.""";

  /// ```dart
  /// "This template has no items."
  /// ```
  String get noItems => """This template has no items.""";

  /// ```dart
  /// "Already on list"
  /// ```
  String get alreadyOnList => """Already on list""";

  /// ```dart
  /// "Copy the ticked items from $template into $list."
  /// ```
  String reviewSummary(String template, String list) =>
      """Copy the ticked items from $template into $list.""";

  /// ```dart
  /// "${_plural(count, one: 'Apply 1 item', many: 'Apply $count items')}"
  /// ```
  String applyItems(int count) =>
      """${_plural(count, one: 'Apply 1 item', many: 'Apply $count items')}""";

  /// ```dart
  /// "${_plural(count, one: 'Added 1 item to $list', many: 'Added $count items to $list')}"
  /// ```
  String appliedAdded(int count, String list) =>
      """${_plural(count, one: 'Added 1 item to $list', many: 'Added $count items to $list')}""";

  /// ```dart
  /// "${_plural(count, one: '1 item was already on $list and was brought back', many: '$count items were already on $list and were brought back')}"
  /// ```
  String appliedReused(int count, String list) =>
      """${_plural(count, one: '1 item was already on $list and was brought back', many: '$count items were already on $list and were brought back')}""";

  /// ```dart
  /// "$list: $added added, $reused brought back"
  /// ```
  String appliedMixed(String list, int added, int reused) =>
      """$list: $added added, $reused brought back""";

  /// ```dart
  /// "Could not apply the template"
  /// ```
  String get applyFailed => """Could not apply the template""";

  /// ```dart
  /// "Could not load the templates"
  /// ```
  String get loadFailed => """Could not load the templates""";

  /// ```dart
  /// "Back"
  /// ```
  String get back => """Back""";
}

class UpdateFieldsTemplatesMessages {
  final TemplatesMessages _parent;
  const UpdateFieldsTemplatesMessages(this._parent);

  /// ```dart
  /// "Quantity"
  /// ```
  String get quantity => """Quantity""";

  /// ```dart
  /// "Category"
  /// ```
  String get category => """Category""";

  /// ```dart
  /// "Description"
  /// ```
  String get description => """Description""";

  /// ```dart
  /// "Stores"
  /// ```
  String get stores => """Stores""";

  /// ```dart
  /// "Prices"
  /// ```
  String get prices => """Prices""";

  /// ```dart
  /// "Labels"
  /// ```
  String get labels => """Labels""";

  /// ```dart
  /// "Barcode"
  /// ```
  String get barcode => """Barcode""";

  /// ```dart
  /// "Image"
  /// ```
  String get image => """Image""";

  /// ```dart
  /// "Custom fields"
  /// ```
  String get customFields => """Custom fields""";

  /// ```dart
  /// "Repeat"
  /// ```
  String get recurrence => """Repeat""";

  /// ```dart
  /// "Stock settings"
  /// ```
  String get stock => """Stock settings""";
}

class FillPrefNamesTemplatesMessages {
  final TemplatesMessages _parent;
  const FillPrefNamesTemplatesMessages(this._parent);

  /// ```dart
  /// "Follow each list"
  /// ```
  String get list => """Follow each list""";

  /// ```dart
  /// "Always fill"
  /// ```
  String get always => """Always fill""";

  /// ```dart
  /// "Never fill"
  /// ```
  String get never => """Never fill""";
}

class StockMessages {
  final Messages _parent;
  const StockMessages(this._parent);

  /// ```dart
  /// "In stock"
  /// ```
  String get inStock => """In stock""";

  /// ```dart
  /// "Full"
  /// ```
  String get full => """Full""";

  /// ```dart
  /// "Low"
  /// ```
  String get low => """Low""";

  /// ```dart
  /// "Out"
  /// ```
  String get out => """Out""";

  /// ```dart
  /// "Low · buy $amount"
  /// ```
  String lowBuy(String amount) => """Low · buy $amount""";

  /// ```dart
  /// "Out · buy $amount"
  /// ```
  String outBuy(String amount) => """Out · buy $amount""";

  /// ```dart
  /// "No target"
  /// ```
  String get noTarget => """No target""";

  /// ```dart
  /// "No amount"
  /// ```
  String get noAmount => """No amount""";

  /// ```dart
  /// "Expired $date"
  /// ```
  String expiredOn(String date) => """Expired $date""";

  /// ```dart
  /// "Expired $date · buy $amount"
  /// ```
  String expiredOnBuy(String date, String amount) =>
      """Expired $date · buy $amount""";

  /// ```dart
  /// "Expires today"
  /// ```
  String get expiresToday => """Expires today""";

  /// ```dart
  /// "Expires today · buy $amount"
  /// ```
  String expiresTodayBuy(String amount) => """Expires today · buy $amount""";

  /// ```dart
  /// "Expires tomorrow"
  /// ```
  String get expiresTomorrow => """Expires tomorrow""";

  /// ```dart
  /// "Expires tomorrow · buy $amount"
  /// ```
  String expiresTomorrowBuy(String amount) =>
      """Expires tomorrow · buy $amount""";

  /// ```dart
  /// "${_plural(count, one: 'Expires in 1 day', many: 'Expires in $count days')}"
  /// ```
  String expiresInDays(int count) =>
      """${_plural(count, one: 'Expires in 1 day', many: 'Expires in $count days')}""";

  /// ```dart
  /// "${_plural(count, one: 'Expires in 1 day · buy $amount', many: 'Expires in $count days · buy $amount')}"
  /// ```
  String expiresInDaysBuy(int count, String amount) =>
      """${_plural(count, one: 'Expires in 1 day · buy $amount', many: 'Expires in $count days · buy $amount')}""";

  /// ```dart
  /// "Good until $date"
  /// ```
  String goodUntil(String date) => """Good until $date""";

  /// ```dart
  /// "$onHand / $target"
  /// ```
  String amount(String onHand, String target) => """$onHand / $target""";

  /// ```dart
  /// "Decrease the amount on hand"
  /// ```
  String get decrease => """Decrease the amount on hand""";

  /// ```dart
  /// "Increase the amount on hand"
  /// ```
  String get increase => """Increase the amount on hand""";

  /// ```dart
  /// "Amount on hand"
  /// ```
  String get onHandEdit => """Amount on hand""";

  /// ```dart
  /// "Stock level: $level"
  /// ```
  String levelButton(String level) => """Stock level: $level""";

  /// ```dart
  /// "${_plural(count, one: '1 item needs restock', many: '$count items need restock')}"
  /// ```
  String needsRestockCount(int count) =>
      """${_plural(count, one: '1 item needs restock', many: '$count items need restock')}""";

  /// ```dart
  /// "Stock"
  /// ```
  String get filter => """Stock""";

  /// ```dart
  /// "All items"
  /// ```
  String get filterAll => """All items""";

  /// ```dart
  /// "Needs restock"
  /// ```
  String get filterNeedsRestock => """Needs restock""";

  /// ```dart
  /// "In stock"
  /// ```
  String get filterInStock => """In stock""";

  /// ```dart
  /// "Could not save the stock change. The inventory now shows what the server has."
  /// ```
  String get writeRefused =>
      """Could not save the stock change. The inventory now shows what the server has.""";
  SettingsStockMessages get settings => SettingsStockMessages(this);
  CardStockMessages get card => CardStockMessages(this);
  ExpiryStockMessages get expiry => ExpiryStockMessages(this);
  ComposeStockMessages get compose => ComposeStockMessages(this);

  /// ```dart
  /// "This inventory has no restock checklist, so these items are only marked here. Pick one in the inventory settings."
  /// ```
  String get noRestockChecklist =>
      """This inventory has no restock checklist, so these items are only marked here. Pick one in the inventory settings.""";

  /// ```dart
  /// "Renew expiry → $date"
  /// ```
  String renewChip(String date) => """Renew expiry → $date""";

  /// ```dart
  /// "Renew expiry"
  /// ```
  String get renewAction => """Renew expiry""";

  /// ```dart
  /// "Daily stock summary"
  /// ```
  String get summaryPref => """Daily stock summary""";

  /// ```dart
  /// "Once a day, what newly ran low or started expiring in this house's inventories."
  /// ```
  String get summaryPrefHint =>
      """Once a day, what newly ran low or started expiring in this house's inventories.""";

  /// ```dart
  /// "Could not save the stock summary setting."
  /// ```
  String get summaryPrefFailed =>
      """Could not save the stock summary setting.""";
  LinksStockMessages get links => LinksStockMessages(this);
  RestockStockMessages get restock => RestockStockMessages(this);
}

class SettingsStockMessages {
  final StockMessages _parent;
  const SettingsStockMessages(this._parent);

  /// ```dart
  /// "Inventory settings"
  /// ```
  String get action => """Inventory settings""";

  /// ```dart
  /// "Expiry warnings and the restock checklist"
  /// ```
  String get summary => """Expiry warnings and the restock checklist""";

  /// ```dart
  /// "Inventory settings"
  /// ```
  String get title => """Inventory settings""";

  /// ```dart
  /// "Name"
  /// ```
  String get name => """Name""";

  /// ```dart
  /// "Icon, colour and sharing work as they do on checklists."
  /// ```
  String get nameHint =>
      """Icon, colour and sharing work as they do on checklists.""";

  /// ```dart
  /// "Expiry warning"
  /// ```
  String get expiryWarning => """Expiry warning""";

  /// ```dart
  /// "Warn $days days before expiry"
  /// ```
  String warnBefore(String days) => """Warn $days days before expiry""";

  /// ```dart
  /// "Days before expiry"
  /// ```
  String get daysBefore => """Days before expiry""";

  /// ```dart
  /// "Set 0 to warn on the expiry date itself."
  /// ```
  String get warnHint => """Set 0 to warn on the expiry date itself.""";

  /// ```dart
  /// "Restock checklist"
  /// ```
  String get restockChecklist => """Restock checklist""";

  /// ```dart
  /// "None"
  /// ```
  String get restockNone => """None""";

  /// ```dart
  /// "Items that run low or start expiring are added to this checklist."
  /// ```
  String get restockSetHint =>
      """Items that run low or start expiring are added to this checklist.""";

  /// ```dart
  /// "Without one, low and expiring items are only marked here."
  /// ```
  String get restockUnsetHint =>
      """Without one, low and expiring items are only marked here.""";

  /// ```dart
  /// "Notifications"
  /// ```
  String get notifications => """Notifications""";

  /// ```dart
  /// "Daily stock summary"
  /// ```
  String get stockSummary => """Daily stock summary""";

  /// ```dart
  /// "Once a day, tell members what newly ran low or started expiring here. Each member can also turn it off in their personal settings."
  /// ```
  String get stockSummaryHint =>
      """Once a day, tell members what newly ran low or started expiring here. Each member can also turn it off in their personal settings.""";

  /// ```dart
  /// "Cancel"
  /// ```
  String get cancel => """Cancel""";

  /// ```dart
  /// "Save"
  /// ```
  String get save => """Save""";
}

class CardStockMessages {
  final StockMessages _parent;
  const CardStockMessages(this._parent);

  /// ```dart
  /// "Stock"
  /// ```
  String get title => """Stock""";

  /// ```dart
  /// "Stock mode"
  /// ```
  String get mode => """Stock mode""";

  /// ```dart
  /// "Count"
  /// ```
  String get count => """Count""";

  /// ```dart
  /// "Level"
  /// ```
  String get level => """Level""";

  /// ```dart
  /// "Track how many you have, e.g. 4 of 12 eggs."
  /// ```
  String get countHint => """Track how many you have, e.g. 4 of 12 eggs.""";

  /// ```dart
  /// "Track it as Full, Low or Out, e.g. flour or spices."
  /// ```
  String get levelHint =>
      """Track it as Full, Low or Out, e.g. flour or spices.""";

  /// ```dart
  /// "On hand"
  /// ```
  String get onHand => """On hand""";

  /// ```dart
  /// "e.g. 4"
  /// ```
  String get onHandPlaceholder => """e.g. 4""";

  /// ```dart
  /// "Target"
  /// ```
  String get target => """Target""";

  /// ```dart
  /// "e.g. 12 eggs"
  /// ```
  String get targetPlaceholder => """e.g. 12 eggs""";

  /// ```dart
  /// "Reorder point"
  /// ```
  String get reorderPoint => """Reorder point""";

  /// ```dart
  /// "e.g. 4"
  /// ```
  String get reorderPlaceholder => """e.g. 4""";

  /// ```dart
  /// "Stock level"
  /// ```
  String get stockLevel => """Stock level""";

  /// ```dart
  /// "Restock amount"
  /// ```
  String get restockAmount => """Restock amount""";

  /// ```dart
  /// "e.g. 1 kg bag"
  /// ```
  String get restockPlaceholder => """e.g. 1 kg bag""";

  /// ```dart
  /// "Converted: level $level, restock amount "$amount"."
  /// ```
  String convertedLevelAmount(String level, String amount) =>
      """Converted: level $level, restock amount "$amount".""";

  /// ```dart
  /// "Converted: level $level."
  /// ```
  String convertedLevel(String level) => """Converted: level $level.""";

  /// ```dart
  /// "Converted: on hand "$onHand", target "$target"."
  /// ```
  String convertedCount(String onHand, String target) =>
      """Converted: on hand "$onHand", target "$target".""";

  /// ```dart
  /// "Converted: target "$target". Enter the amount on hand."
  /// ```
  String convertedTargetOnly(String target) =>
      """Converted: target "$target". Enter the amount on hand.""";

  /// ```dart
  /// "Converted to a count. Enter the amount on hand and a target."
  /// ```
  String get convertedBlank =>
      """Converted to a count. Enter the amount on hand and a target.""";

  /// ```dart
  /// "Expired: buy $amount."
  /// ```
  String statusExpiredBuy(String amount) => """Expired: buy $amount.""";

  /// ```dart
  /// "Expired."
  /// ```
  String get statusExpired => """Expired.""";

  /// ```dart
  /// "Expiring soon: buy $amount."
  /// ```
  String statusExpiringBuy(String amount) => """Expiring soon: buy $amount.""";

  /// ```dart
  /// "Expiring soon."
  /// ```
  String get statusExpiring => """Expiring soon.""";

  /// ```dart
  /// "Low: buy $amount."
  /// ```
  String statusLowBuy(String amount) => """Low: buy $amount.""";

  /// ```dart
  /// "Low."
  /// ```
  String get statusLow => """Low.""";

  /// ```dart
  /// "Out: buy $amount."
  /// ```
  String statusOutBuy(String amount) => """Out: buy $amount.""";

  /// ```dart
  /// "Out."
  /// ```
  String get statusOut => """Out.""";

  /// ```dart
  /// "No target: set how many you want to have, so Pantry can tell when it runs low."
  /// ```
  String get noTargetHint =>
      """No target: set how many you want to have, so Pantry can tell when it runs low.""";

  /// ```dart
  /// "No amount: enter how many you have, so Pantry can tell when it runs low."
  /// ```
  String get noAmountHint =>
      """No amount: enter how many you have, so Pantry can tell when it runs low.""";

  /// ```dart
  /// "In stock."
  /// ```
  String get statusInStock => """In stock.""";

  /// ```dart
  /// "With no stock mode picked, it uses the inventory's default."
  /// ```
  String get templateDefaultMode =>
      """With no stock mode picked, it uses the inventory's default.""";

  /// ```dart
  /// "Drawn into an inventory, it starts full with $amount on hand."
  /// ```
  String templateStartsCount(String amount) =>
      """Drawn into an inventory, it starts full with $amount on hand.""";

  /// ```dart
  /// "Drawn into an inventory, it starts Full and restocks $amount."
  /// ```
  String templateStartsLevelAmount(String amount) =>
      """Drawn into an inventory, it starts Full and restocks $amount.""";

  /// ```dart
  /// "Drawn into an inventory, it starts Full."
  /// ```
  String get templateStartsLevel =>
      """Drawn into an inventory, it starts Full.""";

  /// ```dart
  /// "Drawn into an inventory without a target, it is not counted."
  /// ```
  String get templateUncounted =>
      """Drawn into an inventory without a target, it is not counted.""";
}

class ExpiryStockMessages {
  final StockMessages _parent;
  const ExpiryStockMessages(this._parent);

  /// ```dart
  /// "Expiry"
  /// ```
  String get title => """Expiry""";

  /// ```dart
  /// "How the item expires"
  /// ```
  String get mode => """How the item expires""";

  /// ```dart
  /// "None"
  /// ```
  String get none => """None""";

  /// ```dart
  /// "Date"
  /// ```
  String get date => """Date""";

  /// ```dart
  /// "Keeps N days"
  /// ```
  String get keeps => """Keeps N days""";

  /// ```dart
  /// "Expiry date"
  /// ```
  String get expiryDate => """Expiry date""";

  /// ```dart
  /// "Days it keeps"
  /// ```
  String get daysItKeeps => """Days it keeps""";

  /// ```dart
  /// "Expired $date."
  /// ```
  String expiredSummary(String date) => """Expired $date.""";

  /// ```dart
  /// "Good until $date."
  /// ```
  String goodUntilSummary(String date) => """Good until $date.""";

  /// ```dart
  /// "${_plural(count, one: 'Each restock renews it to 1 day from that day.', many: 'Each restock renews it to $count days from that day.')}"
  /// ```
  String renews(int count) =>
      """${_plural(count, one: 'Each restock renews it to 1 day from that day.', many: 'Each restock renews it to $count days from that day.')}""";

  /// ```dart
  /// "${_plural(count, one: 'Drawn into an inventory, it expires 1 day later.', many: 'Drawn into an inventory, it expires $count days later.')}"
  /// ```
  String templateExpires(int count) =>
      """${_plural(count, one: 'Drawn into an inventory, it expires 1 day later.', many: 'Drawn into an inventory, it expires $count days later.')}""";

  /// ```dart
  /// "Expiry"
  /// ```
  String get chip => """Expiry""";

  /// ```dart
  /// "Expires $date"
  /// ```
  String chipExpires(String date) => """Expires $date""";

  /// ```dart
  /// "Expired $date"
  /// ```
  String chipExpired(String date) => """Expired $date""";

  /// ```dart
  /// "${_plural(count, one: 'Keeps 1 day', many: 'Keeps $count days')}"
  /// ```
  String chipKeeps(int count) =>
      """${_plural(count, one: 'Keeps 1 day', many: 'Keeps $count days')}""";
}

class ComposeStockMessages {
  final StockMessages _parent;
  const ComposeStockMessages(this._parent);

  /// ```dart
  /// "Stock"
  /// ```
  String get chip => """Stock""";

  /// ```dart
  /// "Count"
  /// ```
  String get count => """Count""";

  /// ```dart
  /// "Level"
  /// ```
  String get level => """Level""";

  /// ```dart
  /// "Level · $amount"
  /// ```
  String levelAmount(String amount) => """Level · $amount""";

  /// ```dart
  /// "Target: $target"
  /// ```
  String targetValue(String target) => """Target: $target""";

  /// ```dart
  /// "Full when empty"
  /// ```
  String get fullWhenEmpty => """Full when empty""";
}

class LinksStockMessages {
  final StockMessages _parent;
  const LinksStockMessages(this._parent);

  /// ```dart
  /// "Shopping list"
  /// ```
  String get caption => """Shopping list""";

  /// ```dart
  /// "Linked to $row on $list"
  /// ```
  String tooltipLinked(String row, String list) =>
      """Linked to $row on $list""";

  /// ```dart
  /// "${_plural(count, one: 'Not linked: 1 match, pick one', many: 'Not linked: $count matches, pick one')}"
  /// ```
  String tooltipNeedsPick(int count) =>
      """${_plural(count, one: 'Not linked: 1 match, pick one', many: 'Not linked: $count matches, pick one')}""";

  /// ```dart
  /// "Not linked yet: added to the shopping list when low"
  /// ```
  String get tooltipAutoOn =>
      """Not linked yet: added to the shopping list when low""";

  /// ```dart
  /// "Not linked: never added to a shopping list"
  /// ```
  String get tooltipAutoOff => """Not linked: never added to a shopping list""";

  /// ```dart
  /// "$row on $list · $state"
  /// ```
  String rowOnList(String row, String list, String state) =>
      """$row on $list · $state""";

  /// ```dart
  /// "open"
  /// ```
  String get stateOpen => """open""";

  /// ```dart
  /// "checked"
  /// ```
  String get stateChecked => """checked""";

  /// ```dart
  /// "archived"
  /// ```
  String get stateArchived => """archived""";

  /// ```dart
  /// "in the trash"
  /// ```
  String get stateTrashed => """in the trash""";

  /// ```dart
  /// "× $quantity"
  /// ```
  String stateQuantity(String quantity) => """× $quantity""";

  /// ```dart
  /// "Unlink"
  /// ```
  String get unlink => """Unlink""";

  /// ```dart
  /// "Which one is it?"
  /// ```
  String get whichOne => """Which one is it?""";

  /// ```dart
  /// "$row, $list, $state"
  /// ```
  String candidate(String row, String list, String state) =>
      """$row, $list, $state""";

  /// ```dart
  /// "Add to shopping list when low"
  /// ```
  String get autoLink => """Add to shopping list when low""";

  /// ```dart
  /// "Link by hand"
  /// ```
  String get linkByHand => """Link by hand""";

  /// ```dart
  /// "${_plural(count, one: 'Not linked · 1 match, pick one', many: 'Not linked · $count matches, pick one')}"
  /// ```
  String chipNeedsPick(int count) =>
      """${_plural(count, one: 'Not linked · 1 match, pick one', many: 'Not linked · $count matches, pick one')}""";

  /// ```dart
  /// "Not added to a shopping list"
  /// ```
  String get chipNotAdded => """Not added to a shopping list""";

  /// ```dart
  /// "Linked to $row on $list · $state"
  /// ```
  String cardLinked(String row, String list, String state) =>
      """Linked to $row on $list · $state""";

  /// ```dart
  /// "Link to a different item …"
  /// ```
  String get linkDifferent => """Link to a different item …""";

  /// ```dart
  /// "When it runs low or starts expiring, this item is put back on that list."
  /// ```
  String get linkedHint =>
      """When it runs low or starts expiring, this item is put back on that list.""";

  /// ```dart
  /// "${_plural(count, one: '1 item matches', many: '$count items match')}"
  /// ```
  String matches(int count) =>
      """${_plural(count, one: '1 item matches', many: '$count items match')}""";

  /// ```dart
  /// "$matches on the restock checklist. Which one is this?"
  /// ```
  String matchesQuestion(String matches) =>
      """$matches on the restock checklist. Which one is this?""";

  /// ```dart
  /// "Link"
  /// ```
  String get link => """Link""";

  /// ```dart
  /// "Finds or adds "$item" on $list when it is needed."
  /// ```
  String autoHintOn(String item, String list) =>
      """Finds or adds "$item" on $list when it is needed.""";

  /// ```dart
  /// "Pick a restock checklist in the inventory settings to find or add this item there."
  /// ```
  String get autoHintNoChecklist =>
      """Pick a restock checklist in the inventory settings to find or add this item there.""";

  /// ```dart
  /// "This item is only marked here when it runs low."
  /// ```
  String get autoHintOff =>
      """This item is only marked here when it runs low.""";

  /// ```dart
  /// "Link to an item …"
  /// ```
  String get linkToItem => """Link to an item …""";

  /// ```dart
  /// "Add to a shopping list …"
  /// ```
  String get addToList => """Add to a shopping list …""";

  /// ```dart
  /// "Add it to which list?"
  /// ```
  String get addToListTitle => """Add it to which list?""";

  /// ```dart
  /// "Could not add it to the list"
  /// ```
  String get addToListFailed => """Could not add it to the list""";

  /// ```dart
  /// "Link to a checklist item"
  /// ```
  String get pickerTitle => """Link to a checklist item""";

  /// ```dart
  /// "Checklist item"
  /// ```
  String get pickerField => """Checklist item""";

  /// ```dart
  /// "Search checklist items …"
  /// ```
  String get pickerSearch => """Search checklist items …""";

  /// ```dart
  /// "Searching …"
  /// ```
  String get pickerSearching => """Searching …""";

  /// ```dart
  /// "No checklist items found"
  /// ```
  String get pickerEmpty => """No checklist items found""";

  /// ```dart
  /// "$row — $list"
  /// ```
  String pickerRow(String row, String list) => """$row — $list""";

  /// ```dart
  /// "archived"
  /// ```
  String get pickerArchived => """archived""";

  /// ```dart
  /// "Could not load checklist items. Check your connection and try again."
  /// ```
  String get pickerFailed =>
      """Could not load checklist items. Check your connection and try again.""";

  /// ```dart
  /// "Cancel"
  /// ```
  String get cancel => """Cancel""";
}

class RestockStockMessages {
  final StockMessages _parent;
  const RestockStockMessages(this._parent);

  /// ```dart
  /// "Added $what to $list"
  /// ```
  String added(String what, String list) => """Added $what to $list""";

  /// ```dart
  /// "Back on $list: $row × $quantity"
  /// ```
  String revivedQuantity(String list, String row, String quantity) =>
      """Back on $list: $row × $quantity""";

  /// ```dart
  /// "Back on $list: $row"
  /// ```
  String revived(String list, String row) => """Back on $list: $row""";

  /// ```dart
  /// "$list: $row now × $quantity"
  /// ```
  String changed(String list, String row, String quantity) =>
      """$list: $row now × $quantity""";

  /// ```dart
  /// "$row on $list is pinned at × $quantity"
  /// ```
  String pinnedAt(String row, String list, String quantity) =>
      """$row on $list is pinned at × $quantity""";

  /// ```dart
  /// "$row on $list is pinned"
  /// ```
  String pinned(String row, String list) => """$row on $list is pinned""";

  /// ```dart
  /// "No longer needed: $row on $list"
  /// ```
  String recovered(String row, String list) =>
      """No longer needed: $row on $list""";

  /// ```dart
  /// "Linked $item to $row on $list"
  /// ```
  String linked(String item, String row, String list) =>
      """Linked $item to $row on $list""";

  /// ```dart
  /// "Unlinked $item from $row on $list. It will not be added to a shopping list."
  /// ```
  String unlinked(String item, String row, String list) =>
      """Unlinked $item from $row on $list. It will not be added to a shopping list.""";

  /// ```dart
  /// "${_plural(count, one: '$item matches 1 item on $list. Pick one to link.', many: '$item matches $count items on $list. Pick one to link.')}"
  /// ```
  String severalMatches(String item, int count, String list) =>
      """${_plural(count, one: '$item matches 1 item on $list. Pick one to link.', many: '$item matches $count items on $list. Pick one to link.')}""";

  /// ```dart
  /// "Restocked $parts"
  /// ```
  String restocked(String parts) => """Restocked $parts""";

  /// ```dart
  /// "Replaced $parts"
  /// ```
  String replaced(String parts) => """Replaced $parts""";

  /// ```dart
  /// "Restocked $restock, replaced $replace"
  /// ```
  String restockedReplaced(String restock, String replace) =>
      """Restocked $restock, replaced $replace""";

  /// ```dart
  /// "Undid: restocked $parts"
  /// ```
  String undidRestocked(String parts) => """Undid: restocked $parts""";

  /// ```dart
  /// "Undid: replaced $parts"
  /// ```
  String undidReplaced(String parts) => """Undid: replaced $parts""";

  /// ```dart
  /// "Undid: restocked $restock, replaced $replace"
  /// ```
  String undidRestockedReplaced(String restock, String replace) =>
      """Undid: restocked $restock, replaced $replace""";

  /// ```dart
  /// "$item ($inventory) +$amount"
  /// ```
  String partAdded(String item, String inventory, String amount) =>
      """$item ($inventory) +$amount""";

  /// ```dart
  /// "$item ($inventory) to Full"
  /// ```
  String partFull(String item, String inventory) =>
      """$item ($inventory) to Full""";

  /// ```dart
  /// "$item ($inventory) ×$amount"
  /// ```
  String partReplaced(String item, String inventory, String amount) =>
      """$item ($inventory) ×$amount""";

  /// ```dart
  /// "$item ($inventory), Full"
  /// ```
  String partReplacedFull(String item, String inventory) =>
      """$item ($inventory), Full""";

  /// ```dart
  /// "$restock · uncheck to undo"
  /// ```
  String uncheckToUndo(String restock) => """$restock · uncheck to undo""";

  /// ```dart
  /// "$item ($inventory)"
  /// ```
  String source(String item, String inventory) => """$item ($inventory)""";

  /// ```dart
  /// "Restocks $items"
  /// ```
  String restocks(String items) => """Restocks $items""";

  /// ```dart
  /// "× $quantity"
  /// ```
  String pinnedChip(String quantity) => """× $quantity""";

  /// ```dart
  /// "Pinned"
  /// ```
  String get pinnedChipBare => """Pinned""";

  /// ```dart
  /// "Pinned, so stock leaves it. Tap to unpin."
  /// ```
  String get pinnedChipTooltip =>
      """Pinned, so stock leaves it. Tap to unpin.""";

  /// ```dart
  /// "No longer needed"
  /// ```
  String get noLongerNeeded => """No longer needed""";
}

class NotesWallMessages {
  final Messages _parent;
  const NotesWallMessages(this._parent);

  /// ```dart
  /// "No notes yet."
  /// ```
  String get noNotes => """No notes yet.""";

  /// ```dart
  /// "Failed to load notes."
  /// ```
  String get failedToLoad => """Failed to load notes.""";

  /// ```dart
  /// "Failed to save note."
  /// ```
  String get saveFailed => """Failed to save note.""";

  /// ```dart
  /// "Failed to delete note."
  /// ```
  String get deleteFailed => """Failed to delete note.""";

  /// ```dart
  /// "Delete this note?"
  /// ```
  String get deleteConfirm => """Delete this note?""";

  /// ```dart
  /// "Delete ${_plural(count, one: 'this note', many: '$count notes')}?"
  /// ```
  String deleteSelectedConfirm(int count) =>
      """Delete ${_plural(count, one: 'this note', many: '$count notes')}?""";

  /// ```dart
  /// "${_plural(count, one: 'Note deleted', many: '$count notes deleted')}"
  /// ```
  String noteRemoved(int count) =>
      """${_plural(count, one: 'Note deleted', many: '$count notes deleted')}""";

  /// ```dart
  /// "Select notes"
  /// ```
  String get selectNotes => """Select notes""";

  /// ```dart
  /// "${_plural(count, one: '1 selected', many: '$count selected')}"
  /// ```
  String selected(int count) =>
      """${_plural(count, one: '1 selected', many: '$count selected')}""";

  /// ```dart
  /// "View trash"
  /// ```
  String get viewTrash => """View trash""";

  /// ```dart
  /// "Note settings"
  /// ```
  String get noteSettings => """Note settings""";

  /// ```dart
  /// "Exit trash"
  /// ```
  String get exitTrash => """Exit trash""";

  /// ```dart
  /// "Trash"
  /// ```
  String get trashTitle => """Trash""";

  /// ```dart
  /// "Trash is empty."
  /// ```
  String get trashEmpty => """Trash is empty.""";

  /// ```dart
  /// "Empty trash"
  /// ```
  String get emptyTrash => """Empty trash""";

  /// ```dart
  /// "Empty the trash?"
  /// ```
  String get emptyTrashConfirm => """Empty the trash?""";

  /// ```dart
  /// "All notes in the trash will be permanently deleted. This cannot be undone."
  /// ```
  String get emptyTrashConfirmBody =>
      """All notes in the trash will be permanently deleted. This cannot be undone.""";

  /// ```dart
  /// "Failed to empty trash."
  /// ```
  String get emptyTrashFailed => """Failed to empty trash.""";

  /// ```dart
  /// "Failed to load trash."
  /// ```
  String get failedToLoadTrash => """Failed to load trash.""";

  /// ```dart
  /// "Restore"
  /// ```
  String get restore => """Restore""";

  /// ```dart
  /// "Failed to restore note."
  /// ```
  String get restoreFailed => """Failed to restore note.""";

  /// ```dart
  /// "Delete forever"
  /// ```
  String get permanentlyDelete => """Delete forever""";

  /// ```dart
  /// "Permanently delete this note?"
  /// ```
  String get permanentlyDeleteConfirm => """Permanently delete this note?""";

  /// ```dart
  /// "This cannot be undone."
  /// ```
  String get permanentlyDeleteConfirmBody => """This cannot be undone.""";

  /// ```dart
  /// "New note"
  /// ```
  String get newNote => """New note""";

  /// ```dart
  /// "Edit note"
  /// ```
  String get editNote => """Edit note""";

  /// ```dart
  /// "Unsaved changes"
  /// ```
  String get unsavedChanges => """Unsaved changes""";

  /// ```dart
  /// "You have unsaved changes. Do you want to save them?"
  /// ```
  String get unsavedChangesBody =>
      """You have unsaved changes. Do you want to save them?""";

  /// ```dart
  /// "Discard"
  /// ```
  String get discard => """Discard""";

  /// ```dart
  /// "Keep editing"
  /// ```
  String get keepEditing => """Keep editing""";

  /// ```dart
  /// "Pin note"
  /// ```
  String get pinNote => """Pin note""";

  /// ```dart
  /// "Unpin note"
  /// ```
  String get unpinNote => """Unpin note""";

  /// ```dart
  /// "Import to list"
  /// ```
  String get importToList => """Import to list""";

  /// ```dart
  /// "No lists available to import into."
  /// ```
  String get importNoLists => """No lists available to import into.""";

  /// ```dart
  /// "Synced to ${path}"
  /// ```
  String syncedToFile(String path) => """Synced to ${path}""";

  /// ```dart
  /// "Synced file is missing"
  /// ```
  String get syncedFileMissing => """Synced file is missing""";

  /// ```dart
  /// "Synced ${when}"
  /// ```
  String syncedAt(String when) => """Synced ${when}""";

  /// ```dart
  /// "Sync with a file"
  /// ```
  String get startFileSync => """Sync with a file""";

  /// ```dart
  /// "Stop syncing with file"
  /// ```
  String get stopFileSync => """Stop syncing with file""";

  /// ```dart
  /// "Import from Nextcloud"
  /// ```
  String get importFromNextcloud => """Import from Nextcloud""";

  /// ```dart
  /// "Syncing with ${path}"
  /// ```
  String syncingWith(String path) => """Syncing with ${path}""";

  /// ```dart
  /// "Stopped syncing with the file"
  /// ```
  String get fileSyncStopped => """Stopped syncing with the file""";

  /// ```dart
  /// "Imported ${title}"
  /// ```
  String importedNote(String title) => """Imported ${title}""";

  /// ```dart
  /// "Could not start syncing with a file."
  /// ```
  String get startFileSyncFailed => """Could not start syncing with a file.""";

  /// ```dart
  /// "Could not stop syncing with the file."
  /// ```
  String get stopFileSyncFailed => """Could not stop syncing with the file.""";

  /// ```dart
  /// "Could not import the file."
  /// ```
  String get importFromFileFailed => """Could not import the file.""";

  /// ```dart
  /// "Stop syncing with the file?"
  /// ```
  String get stopFileSyncConfirm => """Stop syncing with the file?""";

  /// ```dart
  /// "The note and the file keep what they have now, but changes to one will no longer reach the other."
  /// ```
  String get stopFileSyncConfirmBody =>
      """The note and the file keep what they have now, but changes to one will no longer reach the other.""";
  FilePickerNotesWallMessages get filePicker =>
      FilePickerNotesWallMessages(this);

  /// ```dart
  /// "Title"
  /// ```
  String get title => """Title""";

  /// ```dart
  /// "Content"
  /// ```
  String get content => """Content""";

  /// ```dart
  /// "Color"
  /// ```
  String get color => """Color""";
  SortNotesWallMessages get sort => SortNotesWallMessages(this);
}

class FilePickerNotesWallMessages {
  final NotesWallMessages _parent;
  const FilePickerNotesWallMessages(this._parent);

  /// ```dart
  /// "Choose a folder"
  /// ```
  String get chooseFolder => """Choose a folder""";

  /// ```dart
  /// "Choose a file"
  /// ```
  String get chooseFile => """Choose a file""";

  /// ```dart
  /// "Choose this folder"
  /// ```
  String get chooseThisFolder => """Choose this folder""";

  /// ```dart
  /// "Files"
  /// ```
  String get root => """Files""";

  /// ```dart
  /// "This folder is empty."
  /// ```
  String get emptyFolder => """This folder is empty.""";

  /// ```dart
  /// "No text files in this folder."
  /// ```
  String get noTextFiles => """No text files in this folder.""";

  /// ```dart
  /// "Could not open this folder."
  /// ```
  String get failedToLoad => """Could not open this folder.""";

  /// ```dart
  /// "You can't add files to this folder."
  /// ```
  String get folderReadOnly => """You can't add files to this folder.""";

  /// ```dart
  /// "Choose an image"
  /// ```
  String get chooseImage => """Choose an image""";

  /// ```dart
  /// "No images in this folder."
  /// ```
  String get noImages => """No images in this folder.""";

  /// ```dart
  /// "Link to file"
  /// ```
  String get linkFile => """Link to file""";

  /// ```dart
  /// "Shows the file from your Nextcloud. It keeps working if you rename or move it."
  /// ```
  String get linkFileHint =>
      """Shows the file from your Nextcloud. It keeps working if you rename or move it.""";

  /// ```dart
  /// "Import a copy"
  /// ```
  String get importCopy => """Import a copy""";

  /// ```dart
  /// "Saves a separate copy in Pantry. Changes to the original won't affect it."
  /// ```
  String get importCopyHint =>
      """Saves a separate copy in Pantry. Changes to the original won't affect it.""";
}

class SortNotesWallMessages {
  final NotesWallMessages _parent;
  const SortNotesWallMessages(this._parent);

  /// ```dart
  /// "Newest first"
  /// ```
  String get newestFirst => """Newest first""";

  /// ```dart
  /// "Oldest first"
  /// ```
  String get oldestFirst => """Oldest first""";

  /// ```dart
  /// "Title A–Z"
  /// ```
  String get titleAZ => """Title A–Z""";

  /// ```dart
  /// "Title Z–A"
  /// ```
  String get titleZA => """Title Z–A""";

  /// ```dart
  /// "Custom"
  /// ```
  String get custom => """Custom""";
}

class PhotoBoardMessages {
  final Messages _parent;
  const PhotoBoardMessages(this._parent);

  /// ```dart
  /// "Search everywhere"
  /// ```
  String get searchEverywhere => """Search everywhere""";

  /// ```dart
  /// "No photos yet."
  /// ```
  String get noPhotos => """No photos yet.""";

  /// ```dart
  /// "Failed to load photos."
  /// ```
  String get failedToLoad => """Failed to load photos.""";

  /// ```dart
  /// "Failed to upload photo."
  /// ```
  String get uploadFailed => """Failed to upload photo.""";

  /// ```dart
  /// "${_plural(count, one: 'No connection — the photo will be uploaded once you are back online.', many: 'No connection — $count photos will be uploaded once you are back online.')}"
  /// ```
  String queuedOffline(int count) =>
      """${_plural(count, one: 'No connection — the photo will be uploaded once you are back online.', many: 'No connection — $count photos will be uploaded once you are back online.')}""";

  /// ```dart
  /// "Couldn't add that file."
  /// ```
  String get attachFromFilesFailed => """Couldn't add that file.""";

  /// ```dart
  /// "Waiting for a connection"
  /// ```
  String get waitingForConnection => """Waiting for a connection""";

  /// ```dart
  /// "Failed to delete photo."
  /// ```
  String get deleteFailed => """Failed to delete photo.""";

  /// ```dart
  /// "Delete this photo?"
  /// ```
  String get deleteConfirm => """Delete this photo?""";

  /// ```dart
  /// "Delete ${_plural(count, one: 'this photo', many: '$count photos')}?"
  /// ```
  String deleteSelectedConfirm(int count) =>
      """Delete ${_plural(count, one: 'this photo', many: '$count photos')}?""";

  /// ```dart
  /// "${_plural(count, one: 'Photo deleted', many: '$count photos deleted')}"
  /// ```
  String photoRemoved(int count) =>
      """${_plural(count, one: 'Photo deleted', many: '$count photos deleted')}""";

  /// ```dart
  /// "Select photos"
  /// ```
  String get selectPhotos => """Select photos""";

  /// ```dart
  /// "${_plural(count, one: '1 selected', many: '$count selected')}"
  /// ```
  String selected(int count) =>
      """${_plural(count, one: '1 selected', many: '$count selected')}""";

  /// ```dart
  /// "View trash"
  /// ```
  String get viewTrash => """View trash""";

  /// ```dart
  /// "Photo settings"
  /// ```
  String get photoSettings => """Photo settings""";

  /// ```dart
  /// "Exit trash"
  /// ```
  String get exitTrash => """Exit trash""";

  /// ```dart
  /// "Trash"
  /// ```
  String get trashTitle => """Trash""";

  /// ```dart
  /// "Trash is empty."
  /// ```
  String get trashEmpty => """Trash is empty.""";

  /// ```dart
  /// "Empty trash"
  /// ```
  String get emptyTrash => """Empty trash""";

  /// ```dart
  /// "Empty the trash?"
  /// ```
  String get emptyTrashConfirm => """Empty the trash?""";

  /// ```dart
  /// "All photos in the trash will be permanently deleted. This cannot be undone."
  /// ```
  String get emptyTrashConfirmBody =>
      """All photos in the trash will be permanently deleted. This cannot be undone.""";

  /// ```dart
  /// "Failed to empty trash."
  /// ```
  String get emptyTrashFailed => """Failed to empty trash.""";

  /// ```dart
  /// "Failed to load trash."
  /// ```
  String get failedToLoadTrash => """Failed to load trash.""";

  /// ```dart
  /// "Restore"
  /// ```
  String get restore => """Restore""";

  /// ```dart
  /// "Failed to restore photo."
  /// ```
  String get restoreFailed => """Failed to restore photo.""";

  /// ```dart
  /// "Delete forever"
  /// ```
  String get permanentlyDelete => """Delete forever""";

  /// ```dart
  /// "Permanently delete this photo?"
  /// ```
  String get permanentlyDeleteConfirm => """Permanently delete this photo?""";

  /// ```dart
  /// "This cannot be undone."
  /// ```
  String get permanentlyDeleteConfirmBody => """This cannot be undone.""";

  /// ```dart
  /// "Delete folder"
  /// ```
  String get deleteFolder => """Delete folder""";

  /// ```dart
  /// "Delete this folder?"
  /// ```
  String get deleteFolderConfirm => """Delete this folder?""";

  /// ```dart
  /// "Move photos to root"
  /// ```
  String get deleteFolderKeepPhotos => """Move photos to root""";

  /// ```dart
  /// "Delete folder and photos"
  /// ```
  String get deleteFolderDeleteAll => """Delete folder and photos""";

  /// ```dart
  /// "New folder"
  /// ```
  String get newFolder => """New folder""";

  /// ```dart
  /// "Folder name"
  /// ```
  String get folderName => """Folder name""";

  /// ```dart
  /// "Rename folder"
  /// ```
  String get renameFolder => """Rename folder""";

  /// ```dart
  /// "Caption"
  /// ```
  String get caption => """Caption""";

  /// ```dart
  /// "$count"
  /// ```
  String photoCount(int count) => """$count""";
  AddMenuPhotoBoardMessages get addMenu => AddMenuPhotoBoardMessages(this);
  SortPhotoBoardMessages get sort => SortPhotoBoardMessages(this);
}

class AddMenuPhotoBoardMessages {
  final PhotoBoardMessages _parent;
  const AddMenuPhotoBoardMessages(this._parent);

  /// ```dart
  /// "From device"
  /// ```
  String get fromDevice => """From device""";

  /// ```dart
  /// "From computer"
  /// ```
  String get fromComputer => """From computer""";

  /// ```dart
  /// "Take photo"
  /// ```
  String get camera => """Take photo""";

  /// ```dart
  /// "From Nextcloud files"
  /// ```
  String get fromFiles => """From Nextcloud files""";

  /// ```dart
  /// "New folder"
  /// ```
  String get newFolder => """New folder""";
}

class SortPhotoBoardMessages {
  final PhotoBoardMessages _parent;
  const SortPhotoBoardMessages(this._parent);

  /// ```dart
  /// "Folders first"
  /// ```
  String get foldersFirst => """Folders first""";

  /// ```dart
  /// "Newest first"
  /// ```
  String get newestFirst => """Newest first""";

  /// ```dart
  /// "Oldest first"
  /// ```
  String get oldestFirst => """Oldest first""";

  /// ```dart
  /// "Caption A–Z"
  /// ```
  String get captionAZ => """Caption A–Z""";

  /// ```dart
  /// "Caption Z–A"
  /// ```
  String get captionZA => """Caption Z–A""";

  /// ```dart
  /// "Custom"
  /// ```
  String get custom => """Custom""";
}

class ShoppingMessages {
  final Messages _parent;
  const ShoppingMessages(this._parent);

  /// ```dart
  /// "Start shopping"
  /// ```
  String get startShopping => """Start shopping""";

  /// ```dart
  /// "Resume shopping"
  /// ```
  String get resumeShopping => """Resume shopping""";

  /// ```dart
  /// "Shopping history"
  /// ```
  String get shoppingHistory => """Shopping history""";

  /// ```dart
  /// "Resume"
  /// ```
  String get resume => """Resume""";

  /// ```dart
  /// "Shopping at ${store}"
  /// ```
  String bannerShoppingAt(String store) => """Shopping at ${store}""";

  /// ```dart
  /// "Store $index/$total"
  /// ```
  String bannerStoreProgress(int index, int total) => """Store $index/$total""";

  /// ```dart
  /// "Shopping now"
  /// ```
  String get bannerShoppingNow => """Shopping now""";

  /// ```dart
  /// "Join"
  /// ```
  String get join => """Join""";

  /// ```dart
  /// "${name} is shopping"
  /// ```
  String bannerHousemateShopping(String name) => """${name} is shopping""";

  /// ```dart
  /// "${name} is shopping at ${store}"
  /// ```
  String bannerHousemateShoppingAt(String name, String store) =>
      """${name} is shopping at ${store}""";

  /// ```dart
  /// "${_plural(count, one: '$name and 1 other are shopping', many: '$name and $count others are shopping')}"
  /// ```
  String bannerHousematesShopping(String name, int count) =>
      """${_plural(count, one: '$name and 1 other are shopping', many: '$name and $count others are shopping')}""";

  /// ```dart
  /// "Join this shopping trip?"
  /// ```
  String get joinConfirmTitle => """Join this shopping trip?""";

  /// ```dart
  /// "Your current shopping trip will be ended and saved to your history, then you will join ${name}."
  /// ```
  String joinConfirmBody(String name) =>
      """Your current shopping trip will be ended and saved to your history, then you will join ${name}.""";

  /// ```dart
  /// "End mine and join"
  /// ```
  String get endMineAndJoin => """End mine and join""";

  /// ```dart
  /// "Couldn't join the shopping trip."
  /// ```
  String get joinFailed => """Couldn't join the shopping trip.""";

  /// ```dart
  /// "Leave trip"
  /// ```
  String get leaveTrip => """Leave trip""";

  /// ```dart
  /// "Couldn't leave the trip."
  /// ```
  String get leaveTripFailed => """Couldn't leave the trip.""";

  /// ```dart
  /// "Start shopping"
  /// ```
  String get startTitle => """Start shopping""";

  /// ```dart
  /// "Lists to shop"
  /// ```
  String get listsToShop => """Lists to shop""";

  /// ```dart
  /// "Select all"
  /// ```
  String get selectAll => """Select all""";

  /// ```dart
  /// "Select none"
  /// ```
  String get selectNone => """Select none""";

  /// ```dart
  /// "No lists to shop yet."
  /// ```
  String get noListsToShop => """No lists to shop yet.""";

  /// ```dart
  /// "Shop all at once"
  /// ```
  String get shopAllStores => """Shop all at once""";

  /// ```dart
  /// "Selecting this will unify all stores into a single tab to shop in one go"
  /// ```
  String get shopAllStoresHint =>
      """Selecting this will unify all stores into a single tab to shop in one go""";

  /// ```dart
  /// "Stores"
  /// ```
  String get storesTitle => """Stores""";

  /// ```dart
  /// "Turn the stores you'll visit on or off, and drag to set the order."
  /// ```
  String get storesHint =>
      """Turn the stores you'll visit on or off, and drag to set the order.""";

  /// ```dart
  /// "Turn the stores you are shopping for on or off."
  /// ```
  String get storesHintAll =>
      """Turn the stores you are shopping for on or off.""";

  /// ```dart
  /// "All items"
  /// ```
  String get allItems => """All items""";

  /// ```dart
  /// "None of the selected lists have items assigned to a store."
  /// ```
  String get noStoresWithItems =>
      """None of the selected lists have items assigned to a store.""";

  /// ```dart
  /// "Include items not assigned to any store"
  /// ```
  String get includeUnassigned => """Include items not assigned to any store""";

  /// ```dart
  /// "Items to shop"
  /// ```
  String get itemsToShop => """Items to shop""";

  /// ```dart
  /// "${_plural(count, one: 'All 1 item', many: 'All $count items')}"
  /// ```
  String allItemsPicked(int count) =>
      """${_plural(count, one: 'All 1 item', many: 'All $count items')}""";

  /// ```dart
  /// "$picked of $total items"
  /// ```
  String someItemsPicked(int picked, int total) =>
      """$picked of $total items""";

  /// ```dart
  /// "Invert"
  /// ```
  String get selectInvert => """Invert""";

  /// ```dart
  /// "The selected lists have nothing left to shop."
  /// ```
  String get noItemsToShop =>
      """The selected lists have nothing left to shop.""";

  /// ```dart
  /// "Pick at least one item to shop."
  /// ```
  String get pickAtLeastOneItem => """Pick at least one item to shop.""";

  /// ```dart
  /// "Start"
  /// ```
  String get start => """Start""";

  /// ```dart
  /// "Failed to start shopping."
  /// ```
  String get startFailed => """Failed to start shopping.""";

  /// ```dart
  /// "You already have a shopping trip in progress."
  /// ```
  String get tripInProgress =>
      """You already have a shopping trip in progress.""";

  /// ```dart
  /// "You have a shopping trip in progress in ${house}."
  /// ```
  String tripInProgressElsewhere(String house) =>
      """You have a shopping trip in progress in ${house}.""";

  /// ```dart
  /// "You are shopping a trip with a housemate."
  /// ```
  String get tripWithHousemate =>
      """You are shopping a trip with a housemate.""";

  /// ```dart
  /// "End previous trip"
  /// ```
  String get endPreviousTrip => """End previous trip""";

  /// ```dart
  /// "Failed to end the previous trip."
  /// ```
  String get endPreviousFailed => """Failed to end the previous trip.""";

  /// ```dart
  /// "$count in cart"
  /// ```
  String inCart(int count) => """$count in cart""";

  /// ```dart
  /// "Hide trip from housemates"
  /// ```
  String get makePrivate => """Hide trip from housemates""";

  /// ```dart
  /// "Show trip to housemates"
  /// ```
  String get makePublic => """Show trip to housemates""";

  /// ```dart
  /// "Private"
  /// ```
  String get privateBadge => """Private""";

  /// ```dart
  /// "Next store"
  /// ```
  String get nextStore => """Next store""";

  /// ```dart
  /// "Finish"
  /// ```
  String get finish => """Finish""";

  /// ```dart
  /// "Finish trip"
  /// ```
  String get finishTrip => """Finish trip""";

  /// ```dart
  /// "All checked off here"
  /// ```
  String get allCheckedHere => """All checked off here""";

  /// ```dart
  /// "Move on to the next store."
  /// ```
  String get moveOnToNext => """Move on to the next store.""";

  /// ```dart
  /// "All done"
  /// ```
  String get allDone => """All done""";

  /// ```dart
  /// "Everything's in the cart."
  /// ```
  String get everythingInCart => """Everything's in the cart.""";

  /// ```dart
  /// "Done ($count)"
  /// ```
  String doneToday(int count) => """Done ($count)""";

  /// ```dart
  /// "Nothing to buy here."
  /// ```
  String get nothingToBuyHere => """Nothing to buy here.""";

  /// ```dart
  /// "Couldn't update the item."
  /// ```
  String get checkFailed => """Couldn't update the item.""";

  /// ```dart
  /// "Decrease the amount bought"
  /// ```
  String get buyLess => """Decrease the amount bought""";

  /// ```dart
  /// "Increase the amount bought"
  /// ```
  String get buyMore => """Increase the amount bought""";

  /// ```dart
  /// "Could not change the amount bought."
  /// ```
  String get quantityFailed => """Could not change the amount bought.""";

  /// ```dart
  /// "Failed to load items."
  /// ```
  String get loadItemsFailed => """Failed to load items.""";

  /// ```dart
  /// "This shopping trip has ended."
  /// ```
  String get tripEndedByHousemate => """This shopping trip has ended.""";

  /// ```dart
  /// "Cancel trip"
  /// ```
  String get cancelTrip => """Cancel trip""";

  /// ```dart
  /// "Reorder aisles"
  /// ```
  String get reorderAisles => """Reorder aisles""";

  /// ```dart
  /// "Cancel this trip?"
  /// ```
  String get cancelTripTitle => """Cancel this trip?""";

  /// ```dart
  /// "The trip ends for everyone on it. Nothing checked off on this trip is checked off on your lists, and no stock is changed."
  /// ```
  String get cancelTripBody =>
      """The trip ends for everyone on it. Nothing checked off on this trip is checked off on your lists, and no stock is changed.""";

  /// ```dart
  /// "Keep shopping"
  /// ```
  String get keepShopping => """Keep shopping""";

  /// ```dart
  /// "Shopping trip cancelled"
  /// ```
  String get tripCancelled => """Shopping trip cancelled""";

  /// ```dart
  /// "This shopping trip had already ended."
  /// ```
  String get tripAlreadyEnded => """This shopping trip had already ended.""";

  /// ```dart
  /// "Couldn't cancel the trip."
  /// ```
  String get cancelTripFailed => """Couldn't cancel the trip.""";

  /// ```dart
  /// "${_plural(count, one: 'Shopping with 1 housemate', many: 'Shopping with $count housemates')}"
  /// ```
  String shoppingWith(int count) =>
      """${_plural(count, one: 'Shopping with 1 housemate', many: 'Shopping with $count housemates')}""";

  /// ```dart
  /// "Remove from trip"
  /// ```
  String get removeFromTrip => """Remove from trip""";

  /// ```dart
  /// "Removed from this trip"
  /// ```
  String get removedFromTrip => """Removed from this trip""";

  /// ```dart
  /// "Undo"
  /// ```
  String get undo => """Undo""";

  /// ```dart
  /// "Couldn't undo."
  /// ```
  String get undoRemoveFailed => """Couldn't undo.""";

  /// ```dart
  /// "Removed ($count)"
  /// ```
  String removedSection(int count) => """Removed ($count)""";

  /// ```dart
  /// "Restore"
  /// ```
  String get restore => """Restore""";

  /// ```dart
  /// "Couldn't restore the item."
  /// ```
  String get restoreFailed => """Couldn't restore the item.""";

  /// ```dart
  /// "Review"
  /// ```
  String get reviewTitle => """Review""";

  /// ```dart
  /// "Next store"
  /// ```
  String get advanceTitle => """Next store""";

  /// ```dart
  /// "Actual paid"
  /// ```
  String get actualPaid => """Actual paid""";

  /// ```dart
  /// "Grand total"
  /// ```
  String get grandTotal => """Grand total""";

  /// ```dart
  /// "${_plural(count, one: '1 item without a price', many: '$count items without a price')}"
  /// ```
  String itemsWithoutPrice(int count) =>
      """${_plural(count, one: '1 item without a price', many: '$count items without a price')}""";

  /// ```dart
  /// "${_plural(count, one: '1 item still unchecked', many: '$count items still unchecked')}"
  /// ```
  String itemsStillUnchecked(int count) =>
      """${_plural(count, one: '1 item still unchecked', many: '$count items still unchecked')}""";

  /// ```dart
  /// "Finishing the trip checks these items off on their lists."
  /// ```
  String get finishChecksOff =>
      """Finishing the trip checks these items off on their lists.""";

  /// ```dart
  /// "Any store"
  /// ```
  String get anyStore => """Any store""";

  /// ```dart
  /// "Edit trip totals"
  /// ```
  String get editTotalsTitle => """Edit trip totals""";

  /// ```dart
  /// "Edit totals"
  /// ```
  String get editTotals => """Edit totals""";

  /// ```dart
  /// "Done"
  /// ```
  String get doneEditing => """Done""";

  /// ```dart
  /// "Put away"
  /// ```
  String get putAwayTitle => """Put away""";

  /// ```dart
  /// "Fill"
  /// ```
  String get putAwayFill => """Fill""";

  /// ```dart
  /// "Fills the item up to its target. Tap to enter an amount instead."
  /// ```
  String get putAwayFillHint =>
      """Fills the item up to its target. Tap to enter an amount instead.""";

  /// ```dart
  /// "Move to"
  /// ```
  String get putAwayMoveTo => """Move to""";

  /// ```dart
  /// "Also put some in"
  /// ```
  String get putAwaySplitWith => """Also put some in""";

  /// ```dart
  /// "Put in"
  /// ```
  String get putAwayPutIn => """Put in""";

  /// ```dart
  /// "${_plural(count, one: '1 not put away', many: '$count not put away')}"
  /// ```
  String putAwayNotPutAwayCount(int count) =>
      """${_plural(count, one: '1 not put away', many: '$count not put away')}""";

  /// ```dart
  /// "Where $item goes"
  /// ```
  String putAwayItemActions(String item) => """Where $item goes""";

  /// ```dart
  /// "Put away $item"
  /// ```
  String putAwayPlace(String item) => """Put away $item""";

  /// ```dart
  /// "Remove from this storage"
  /// ```
  String get putAwayRemove => """Remove from this storage""";

  /// ```dart
  /// "Not put away"
  /// ```
  String get notPutAway => """Not put away""";

  /// ```dart
  /// "Unknown inventory"
  /// ```
  String get unknownInventory => """Unknown inventory""";

  /// ```dart
  /// "Amount of $item put away in $storage"
  /// ```
  String putAwayAmount(String item, String storage) =>
      """Amount of $item put away in $storage""";

  /// ```dart
  /// "Reminders"
  /// ```
  String get remindersTitle => """Reminders""";

  /// ```dart
  /// "Manage reminders"
  /// ```
  String get manageReminders => """Manage reminders""";

  /// ```dart
  /// "At start"
  /// ```
  String get reminderGroupStart => """At start""";

  /// ```dart
  /// "Between shops"
  /// ```
  String get reminderGroupAdvance => """Between shops""";

  /// ```dart
  /// "At end"
  /// ```
  String get reminderGroupEnd => """At end""";

  /// ```dart
  /// "No reminders here yet."
  /// ```
  String get noRemindersHere => """No reminders here yet.""";

  /// ```dart
  /// "No reminders for this step yet."
  /// ```
  String get noRemindersStep => """No reminders for this step yet.""";

  /// ```dart
  /// "Add reminders"
  /// ```
  String get addReminders => """Add reminders""";

  /// ```dart
  /// "Add a reminder"
  /// ```
  String get addReminderHint => """Add a reminder""";

  /// ```dart
  /// "When to show"
  /// ```
  String get reminderWhen => """When to show""";

  /// ```dart
  /// "At start"
  /// ```
  String get whenOnStart => """At start""";

  /// ```dart
  /// "Between shops"
  /// ```
  String get whenOnStoreAdvance => """Between shops""";

  /// ```dart
  /// "At end"
  /// ```
  String get whenOnClose => """At end""";

  /// ```dart
  /// "Add"
  /// ```
  String get add => """Add""";

  /// ```dart
  /// "Failed to save the reminder."
  /// ```
  String get reminderSaveFailed => """Failed to save the reminder.""";

  /// ```dart
  /// "Failed to delete the reminder."
  /// ```
  String get reminderDeleteFailed => """Failed to delete the reminder.""";

  /// ```dart
  /// "Shopping history"
  /// ```
  String get historyTitle => """Shopping history""";

  /// ```dart
  /// "Mine"
  /// ```
  String get scopeMine => """Mine""";

  /// ```dart
  /// "House"
  /// ```
  String get scopeHouse => """House""";

  /// ```dart
  /// "No store"
  /// ```
  String get noStorePath => """No store""";

  /// ```dart
  /// "${_plural(count, one: '1 item', many: '$count items')}"
  /// ```
  String itemsCount(int count) =>
      """${_plural(count, one: '1 item', many: '$count items')}""";

  /// ```dart
  /// "Load more"
  /// ```
  String get loadMore => """Load more""";

  /// ```dart
  /// "No shopping trips yet."
  /// ```
  String get noTripsYet => """No shopping trips yet.""";

  /// ```dart
  /// "No shopping trips in this house yet."
  /// ```
  String get noHouseTripsYet => """No shopping trips in this house yet.""";

  /// ```dart
  /// "Failed to load history."
  /// ```
  String get loadHistoryFailed => """Failed to load history.""";

  /// ```dart
  /// "Delete trip"
  /// ```
  String get deleteTrip => """Delete trip""";

  /// ```dart
  /// "Delete trip"
  /// ```
  String get deleteTripTitle => """Delete trip""";

  /// ```dart
  /// "This trip and its totals will be permanently removed from shopping history. This cannot be undone."
  /// ```
  String get deleteTripBody =>
      """This trip and its totals will be permanently removed from shopping history. This cannot be undone.""";

  /// ```dart
  /// "Trip deleted"
  /// ```
  String get tripDeleted => """Trip deleted""";

  /// ```dart
  /// "Could not delete the trip."
  /// ```
  String get deleteTripFailed => """Could not delete the trip.""";

  /// ```dart
  /// "Cancelled"
  /// ```
  String get cancelledBadge => """Cancelled""";

  /// ```dart
  /// "Undo trip"
  /// ```
  String get undoTrip => """Undo trip""";

  /// ```dart
  /// "Undo this trip?"
  /// ```
  String get undoTripTitle => """Undo this trip?""";

  /// ```dart
  /// "Everything checked off on this trip goes back on its list, and what it added to your inventories is taken back out. Items changed since the trip are left as they are."
  /// ```
  String get undoTripBody =>
      """Everything checked off on this trip goes back on its list, and what it added to your inventories is taken back out. Items changed since the trip are left as they are.""";

  /// ```dart
  /// "Shopping trip undone"
  /// ```
  String get undoTripDone => """Shopping trip undone""";

  /// ```dart
  /// "This trip can no longer be undone"
  /// ```
  String get undoTripConflict => """This trip can no longer be undone""";

  /// ```dart
  /// "Could not undo the trip."
  /// ```
  String get undoTripFailed => """Could not undo the trip.""";

  /// ```dart
  /// "Some items were left as they are"
  /// ```
  String get undoSkippedTitle => """Some items were left as they are""";

  /// ```dart
  /// "The trip was undone, but these items were not put back:"
  /// ```
  String get undoSkippedBody =>
      """The trip was undone, but these items were not put back:""";

  /// ```dart
  /// "An item"
  /// ```
  String get undoSkippedUnnamed => """An item""";

  /// ```dart
  /// "it changed after the trip"
  /// ```
  String get undoSkippedChanged => """it changed after the trip""";

  /// ```dart
  /// "it was deleted"
  /// ```
  String get undoSkippedGone => """it was deleted""";

  /// ```dart
  /// "Undone"
  /// ```
  String get undoneBadge => """Undone""";

  /// ```dart
  /// "Something went wrong. Please try again."
  /// ```
  String get loadFailed => """Something went wrong. Please try again.""";

  /// ```dart
  /// "Uncategorized"
  /// ```
  String get uncategorized => """Uncategorized""";
}

class ShareMessages {
  final Messages _parent;
  const ShareMessages(this._parent);

  /// ```dart
  /// "Share to Pantry"
  /// ```
  String get title => """Share to Pantry""";

  /// ```dart
  /// "Choose house"
  /// ```
  String get chooseHouse => """Choose house""";

  /// ```dart
  /// "Upload to"
  /// ```
  String get choosePhotoDestination => """Upload to""";

  /// ```dart
  /// "Photo Board"
  /// ```
  String get photoBoardRoot => """Photo Board""";

  /// ```dart
  /// "New folder"
  /// ```
  String get newFolder => """New folder""";

  /// ```dart
  /// "Folder name"
  /// ```
  String get newFolderName => """Folder name""";

  /// ```dart
  /// "Failed to create folder."
  /// ```
  String get failedToCreateFolder => """Failed to create folder.""";

  /// ```dart
  /// "Could not open the shared content."
  /// ```
  String get failedToOpenShare => """Could not open the shared content.""";

  /// ```dart
  /// "No houses available. Create a house first."
  /// ```
  String get noHouses => """No houses available. Create a house first.""";
}

class RecurrenceMessages {
  final Messages _parent;
  const RecurrenceMessages(this._parent);

  /// ```dart
  /// "Recurrence"
  /// ```
  String get title => """Recurrence""";

  /// ```dart
  /// "Presets"
  /// ```
  String get presets => """Presets""";

  /// ```dart
  /// "Daily"
  /// ```
  String get daily => """Daily""";

  /// ```dart
  /// "Weekly"
  /// ```
  String get weekly => """Weekly""";

  /// ```dart
  /// "Monthly"
  /// ```
  String get monthly => """Monthly""";

  /// ```dart
  /// "Every"
  /// ```
  String get everyLabel => """Every""";

  /// ```dart
  /// "Unit"
  /// ```
  String get unit => """Unit""";

  /// ```dart
  /// "days"
  /// ```
  String get unitDays => """days""";

  /// ```dart
  /// "weeks"
  /// ```
  String get unitWeeks => """weeks""";

  /// ```dart
  /// "months"
  /// ```
  String get unitMonths => """months""";

  /// ```dart
  /// "years"
  /// ```
  String get unitYears => """years""";

  /// ```dart
  /// "Repeat on"
  /// ```
  String get repeatOn => """Repeat on""";

  /// ```dart
  /// "Days of the month"
  /// ```
  String get monthlyModeDays => """Days of the month""";

  /// ```dart
  /// "A weekday of the month"
  /// ```
  String get monthlyModeWeekday => """A weekday of the month""";

  /// ```dart
  /// "Leave empty to repeat on the same day each month"
  /// ```
  String get monthDaysHint =>
      """Leave empty to repeat on the same day each month""";

  /// ```dart
  /// "Date"
  /// ```
  String get yearlyDate => """Date""";

  /// ```dart
  /// "Leave empty to repeat on the same date each year"
  /// ```
  String get yearlyDateHint =>
      """Leave empty to repeat on the same date each year""";

  /// ```dart
  /// "Pick a date"
  /// ```
  String get pickDate => """Pick a date""";

  /// ```dart
  /// "Ends"
  /// ```
  String get ends => """Ends""";

  /// ```dart
  /// "Never"
  /// ```
  String get never => """Never""";

  /// ```dart
  /// "After"
  /// ```
  String get after => """After""";

  /// ```dart
  /// "occurrences"
  /// ```
  String get occurrences => """occurrences""";

  /// ```dart
  /// "On date"
  /// ```
  String get onDate => """On date""";

  /// ```dart
  /// "Count interval from when the item is ticked off"
  /// ```
  String get countFromCompletion =>
      """Count interval from when the item is ticked off""";

  /// ```dart
  /// "The schedule is fixed: the item reappears on its next scheduled occurrence, regardless of when you tick it off."
  /// ```
  String get countFromCompletionHintOff =>
      """The schedule is fixed: the item reappears on its next scheduled occurrence, regardless of when you tick it off.""";

  /// ```dart
  /// "The next occurrence is counted from the moment you tick the item off, so it always comes back a full interval after it was completed."
  /// ```
  String get countFromCompletionHintOn =>
      """The next occurrence is counted from the moment you tick the item off, so it always comes back a full interval after it was completed.""";

  /// ```dart
  /// "Summary"
  /// ```
  String get summary => """Summary""";

  /// ```dart
  /// "not set"
  /// ```
  String get notSet => """not set""";

  /// ```dart
  /// "set"
  /// ```
  String get set => """set""";

  /// ```dart
  /// "Every $unit"
  /// ```
  String every(String unit) => """Every $unit""";

  /// ```dart
  /// "Every $unit"
  /// ```
  String everyButton(String unit) => """Every $unit""";

  /// ```dart
  /// "on $days"
  /// ```
  String onDays(String days) => """on $days""";

  /// ```dart
  /// "on the $days"
  /// ```
  String onTheDays(String days) => """on the $days""";

  /// ```dart
  /// "${_plural(count, one: 'on day $days', many: 'on days $days')}"
  /// ```
  String onMonthDays(int count, String days) =>
      """${_plural(count, one: 'on day $days', many: 'on days $days')}""";

  /// ```dart
  /// "on $date"
  /// ```
  String onYearlyDate(String date) => """on $date""";

  /// ```dart
  /// "$ordinal $day"
  /// ```
  String ordinalDay(String ordinal, String day) => """$ordinal $day""";

  /// ```dart
  /// "${_plural(count, one: 'day', many: '$count days')}"
  /// ```
  String day(int count) =>
      """${_plural(count, one: 'day', many: '$count days')}""";

  /// ```dart
  /// "${_plural(count, one: 'week', many: '$count weeks')}"
  /// ```
  String week(int count) =>
      """${_plural(count, one: 'week', many: '$count weeks')}""";

  /// ```dart
  /// "${_plural(count, one: 'month', many: '$count months')}"
  /// ```
  String month(int count) =>
      """${_plural(count, one: 'month', many: '$count months')}""";

  /// ```dart
  /// "${_plural(count, one: 'year', many: '$count years')}"
  /// ```
  String year(int count) =>
      """${_plural(count, one: 'year', many: '$count years')}""";
  DayNamesRecurrenceMessages get dayNames => DayNamesRecurrenceMessages(this);
  DayAbbrRecurrenceMessages get dayAbbr => DayAbbrRecurrenceMessages(this);
  OrdinalRecurrenceMessages get ordinal => OrdinalRecurrenceMessages(this);
  OrdinalInlineRecurrenceMessages get ordinalInline =>
      OrdinalInlineRecurrenceMessages(this);
}

class DayNamesRecurrenceMessages {
  final RecurrenceMessages _parent;
  const DayNamesRecurrenceMessages(this._parent);

  /// ```dart
  /// "Monday"
  /// ```
  String get monday => """Monday""";

  /// ```dart
  /// "Tuesday"
  /// ```
  String get tuesday => """Tuesday""";

  /// ```dart
  /// "Wednesday"
  /// ```
  String get wednesday => """Wednesday""";

  /// ```dart
  /// "Thursday"
  /// ```
  String get thursday => """Thursday""";

  /// ```dart
  /// "Friday"
  /// ```
  String get friday => """Friday""";

  /// ```dart
  /// "Saturday"
  /// ```
  String get saturday => """Saturday""";

  /// ```dart
  /// "Sunday"
  /// ```
  String get sunday => """Sunday""";
}

class DayAbbrRecurrenceMessages {
  final RecurrenceMessages _parent;
  const DayAbbrRecurrenceMessages(this._parent);

  /// ```dart
  /// "Mo"
  /// ```
  String get mo => """Mo""";

  /// ```dart
  /// "Tu"
  /// ```
  String get tu => """Tu""";

  /// ```dart
  /// "We"
  /// ```
  String get we => """We""";

  /// ```dart
  /// "Th"
  /// ```
  String get th => """Th""";

  /// ```dart
  /// "Fr"
  /// ```
  String get fr => """Fr""";

  /// ```dart
  /// "Sa"
  /// ```
  String get sa => """Sa""";

  /// ```dart
  /// "Su"
  /// ```
  String get su => """Su""";
}

class OrdinalRecurrenceMessages {
  final RecurrenceMessages _parent;
  const OrdinalRecurrenceMessages(this._parent);

  /// ```dart
  /// "First"
  /// ```
  String get first => """First""";

  /// ```dart
  /// "Second"
  /// ```
  String get second => """Second""";

  /// ```dart
  /// "Third"
  /// ```
  String get third => """Third""";

  /// ```dart
  /// "Fourth"
  /// ```
  String get fourth => """Fourth""";

  /// ```dart
  /// "Last"
  /// ```
  String get last => """Last""";
}

class OrdinalInlineRecurrenceMessages {
  final RecurrenceMessages _parent;
  const OrdinalInlineRecurrenceMessages(this._parent);

  /// ```dart
  /// "first"
  /// ```
  String get first => """first""";

  /// ```dart
  /// "second"
  /// ```
  String get second => """second""";

  /// ```dart
  /// "third"
  /// ```
  String get third => """third""";

  /// ```dart
  /// "fourth"
  /// ```
  String get fourth => """fourth""";

  /// ```dart
  /// "last"
  /// ```
  String get last => """last""";
}

class SyncMessages {
  final Messages _parent;
  const SyncMessages(this._parent);

  /// ```dart
  /// "Offline"
  /// ```
  String get offline => """Offline""";

  /// ```dart
  /// "Syncing changes…"
  /// ```
  String get syncing => """Syncing changes…""";

  /// ```dart
  /// "All changes saved"
  /// ```
  String get synced => """All changes saved""";

  /// ```dart
  /// "${_plural(count, one: '1 change waiting to sync', many: '${count} changes waiting to sync')}"
  /// ```
  String pendingChanges(int count) =>
      """${_plural(count, one: '1 change waiting to sync', many: '${count} changes waiting to sync')}""";

  /// ```dart
  /// "Couldn't sync changes"
  /// ```
  String get syncError => """Couldn't sync changes""";

  /// ```dart
  /// "Couldn't save “${name}”: the server refused the change (${status})."
  /// ```
  String refusedNamed(String name, int status) =>
      """Couldn't save “${name}”: the server refused the change (${status}).""";

  /// ```dart
  /// "Couldn't save a change: the server refused it (${status})."
  /// ```
  String refusedOne(int status) =>
      """Couldn't save a change: the server refused it (${status}).""";

  /// ```dart
  /// "Couldn't save ${count} changes: the server refused them (${status})."
  /// ```
  String refusedMany(int count, int status) =>
      """Couldn't save ${count} changes: the server refused them (${status}).""";

  /// ```dart
  /// "Couldn't save “${name}”. The server said: ${reason}"
  /// ```
  String refusedNamedSaying(String name, String reason) =>
      """Couldn't save “${name}”. The server said: ${reason}""";

  /// ```dart
  /// "Couldn't save a change. The server said: ${reason}"
  /// ```
  String refusedOneSaying(String reason) =>
      """Couldn't save a change. The server said: ${reason}""";

  /// ```dart
  /// "Couldn't save ${count} changes. The server said: ${reason}"
  /// ```
  String refusedManySaying(int count, String reason) =>
      """Couldn't save ${count} changes. The server said: ${reason}""";

  /// ```dart
  /// "Couldn't save “${name}”: the server kept failing."
  /// ```
  String failedNamed(String name) =>
      """Couldn't save “${name}”: the server kept failing.""";

  /// ```dart
  /// "Couldn't save a change: the server kept failing."
  /// ```
  String get failedOne =>
      """Couldn't save a change: the server kept failing.""";

  /// ```dart
  /// "Couldn't save ${count} changes: the server kept failing."
  /// ```
  String failedMany(int count) =>
      """Couldn't save ${count} changes: the server kept failing.""";

  /// ```dart
  /// "Retry now"
  /// ```
  String get retry => """Retry now""";
}

class MarkdownEditorMessages {
  final Messages _parent;
  const MarkdownEditorMessages(this._parent);

  /// ```dart
  /// "Markdown"
  /// ```
  String get editSource => """Markdown""";

  /// ```dart
  /// "Rich text"
  /// ```
  String get editRich => """Rich text""";

  /// ```dart
  /// "Insert table"
  /// ```
  String get insertTable => """Insert table""";

  /// ```dart
  /// "Columns"
  /// ```
  String get tableColumns => """Columns""";

  /// ```dart
  /// "Rows"
  /// ```
  String get tableRows => """Rows""";

  /// ```dart
  /// "Column $n"
  /// ```
  String tableColumnHeader(int n) => """Column $n""";

  /// ```dart
  /// "Insert"
  /// ```
  String get insert => """Insert""";

  /// ```dart
  /// "Add row"
  /// ```
  String get addTableRow => """Add row""";

  /// ```dart
  /// "Add column"
  /// ```
  String get addTableColumn => """Add column""";

  /// ```dart
  /// "Remove row"
  /// ```
  String get removeTableRow => """Remove row""";

  /// ```dart
  /// "Remove column"
  /// ```
  String get removeTableColumn => """Remove column""";

  /// ```dart
  /// "Delete table"
  /// ```
  String get deleteTable => """Delete table""";

  /// ```dart
  /// "Edit table"
  /// ```
  String get editTable => """Edit table""";

  /// ```dart
  /// "Done"
  /// ```
  String get doneEditingTable => """Done""";
}

class WearMessages {
  final Messages _parent;
  const WearMessages(this._parent);

  /// ```dart
  /// "Signed in as ${name}"
  /// ```
  String signedInAs(String name) => """Signed in as ${name}""";

  /// ```dart
  /// "Sign in on your phone"
  /// ```
  String get notSignedIn => """Sign in on your phone""";

  /// ```dart
  /// "Change list"
  /// ```
  String get changeList => """Change list""";

  /// ```dart
  /// "Progression"
  /// ```
  String get progression => """Progression""";

  /// ```dart
  /// "Done"
  /// ```
  String get done => """Done""";

  /// ```dart
  /// "Removed"
  /// ```
  String get skipped => """Removed""";

  /// ```dart
  /// "Account"
  /// ```
  String get account => """Account""";

  /// ```dart
  /// "Mark done"
  /// ```
  String get markDone => """Mark done""";

  /// ```dart
  /// "Mark undone"
  /// ```
  String get markUndone => """Mark undone""";

  /// ```dart
  /// "Recurrence"
  /// ```
  String get repeats => """Recurrence""";

  /// ```dart
  /// "Open on phone"
  /// ```
  String get openOnPhone => """Open on phone""";

  /// ```dart
  /// "Check your phone"
  /// ```
  String get openedOnPhone => """Check your phone""";

  /// ```dart
  /// "Couldn't reach your phone"
  /// ```
  String get openOnPhoneFailed => """Couldn't reach your phone""";

  /// ```dart
  /// "Added by"
  /// ```
  String get addedBy => """Added by""";

  /// ```dart
  /// "Added"
  /// ```
  String get added => """Added""";

  /// ```dart
  /// "Updated"
  /// ```
  String get updated => """Updated""";

  /// ```dart
  /// "Tasks"
  /// ```
  String get tasks => """Tasks""";

  /// ```dart
  /// "$count waiting"
  /// ```
  String queued(int count) => """$count waiting""";

  /// ```dart
  /// "Nothing to check off"
  /// ```
  String get nothingToCheckOff => """Nothing to check off""";

  /// ```dart
  /// "Nothing removed"
  /// ```
  String get nothingRemoved => """Nothing removed""";

  /// ```dart
  /// "$count left"
  /// ```
  String tasksLeft(int count) => """$count left""";

  /// ```dart
  /// "All done"
  /// ```
  String get allTasksDone => """All done""";

  /// ```dart
  /// "Nothing in this note"
  /// ```
  String get emptyNote => """Nothing in this note""";

  /// ```dart
  /// "No lists here yet"
  /// ```
  String get noLists => """No lists here yet""";

  /// ```dart
  /// "Set up Pantry"
  /// ```
  String get setupTitle => """Set up Pantry""";

  /// ```dart
  /// "Sign in from your phone — nothing to type here."
  /// ```
  String get setupBody => """Sign in from your phone — nothing to type here.""";

  /// ```dart
  /// "No phone link"
  /// ```
  String get setupNoLink => """No phone link""";

  /// ```dart
  /// "This watch can't reach a phone. Pantry needs one to sign in."
  /// ```
  String get setupNoLinkBody =>
      """This watch can't reach a phone. Pantry needs one to sign in.""";

  /// ```dart
  /// "Connect your phone"
  /// ```
  String get setupNoPhone => """Connect your phone""";

  /// ```dart
  /// "Bring your phone closer and keep this screen open."
  /// ```
  String get setupNoPhoneBody =>
      """Bring your phone closer and keep this screen open.""";

  /// ```dart
  /// "Sign in on your phone first"
  /// ```
  String get setupPhoneSignedOut => """Sign in on your phone first""";

  /// ```dart
  /// "Your phone isn't signed in to Pantry yet."
  /// ```
  String get setupPhoneSignedOutBody =>
      """Your phone isn't signed in to Pantry yet.""";

  /// ```dart
  /// "Getting your lists"
  /// ```
  String get setupSyncing => """Getting your lists""";

  /// ```dart
  /// "Almost there."
  /// ```
  String get setupSyncingBody => """Almost there.""";

  /// ```dart
  /// "$count not sent yet"
  /// ```
  String signOutPending(int count) => """$count not sent yet""";

  /// ```dart
  /// "Send first"
  /// ```
  String get signOutWait => """Send first""";

  /// ```dart
  /// "Sending…"
  /// ```
  String get signOutSending => """Sending…""";

  /// ```dart
  /// "Sign out anyway"
  /// ```
  String get signOutAnyway => """Sign out anyway""";

  /// ```dart
  /// "Sign out?"
  /// ```
  String get signOutTitle => """Sign out?""";

  /// ```dart
  /// "This watch forgets your house. Your phone stays signed in."
  /// ```
  String get signOutBody =>
      """This watch forgets your house. Your phone stays signed in.""";

  /// ```dart
  /// "House"
  /// ```
  String get house => """House""";

  /// ```dart
  /// "No houses yet"
  /// ```
  String get noHouses => """No houses yet""";

  /// ```dart
  /// "Now showing ${name}"
  /// ```
  String nowShowing(String name) => """Now showing ${name}""";

  /// ```dart
  /// "Settings"
  /// ```
  String get settings => """Settings""";

  /// ```dart
  /// "Refresh"
  /// ```
  String get refreshInterval => """Refresh""";

  /// ```dart
  /// "Off"
  /// ```
  String get refreshOff => """Off""";

  /// ```dart
  /// "$count seconds"
  /// ```
  String refreshSeconds(int count) => """$count seconds""";

  /// ```dart
  /// "$count minutes"
  /// ```
  String refreshMinutes(int count) => """$count minutes""";

  /// ```dart
  /// "All saved"
  /// ```
  String get allSaved => """All saved""";

  /// ```dart
  /// "synced ${when}"
  /// ```
  String syncedAgo(String when) => """synced ${when}""";

  /// ```dart
  /// "just now"
  /// ```
  String get agoJustNow => """just now""";

  /// ```dart
  /// "${count}m ago"
  /// ```
  String agoMinutes(int count) => """${count}m ago""";

  /// ```dart
  /// "${count}h ago"
  /// ```
  String agoHours(int count) => """${count}h ago""";

  /// ```dart
  /// "${count}d ago"
  /// ```
  String agoDays(int count) => """${count}d ago""";

  /// ```dart
  /// "Set up again"
  /// ```
  String get setUpAgain => """Set up again""";

  /// ```dart
  /// "Your phone needs to sign this watch in again."
  /// ```
  String get sessionExpiredShort =>
      """Your phone needs to sign this watch in again.""";

  /// ```dart
  /// "Private trip"
  /// ```
  String get privateTrip => """Private trip""";

  /// ```dart
  /// "Needs a connection"
  /// ```
  String get needsConnection => """Needs a connection""";

  /// ```dart
  /// "Server needs Wi-Fi"
  /// ```
  String get needsWifi => """Server needs Wi-Fi""";

  /// ```dart
  /// "Pick a list first"
  /// ```
  String get pickAList => """Pick a list first""";

  /// ```dart
  /// "$count selected"
  /// ```
  String nSelected(int count) => """$count selected""";

  /// ```dart
  /// "Chips on this watch"
  /// ```
  String get chipsTitle => """Chips on this watch""";

  /// ```dart
  /// "No stores here yet"
  /// ```
  String get noStoresHere => """No stores here yet""";

  /// ```dart
  /// "Here now"
  /// ```
  String get hereNow => """Here now""";

  /// ```dart
  /// "Next: ${store}"
  /// ```
  String nextIs(String store) => """Next: ${store}""";

  /// ```dart
  /// "Couldn't move on"
  /// ```
  String get advanceFailed => """Couldn't move on""";

  /// ```dart
  /// "Couldn't finish the trip"
  /// ```
  String get finishFailed => """Couldn't finish the trip""";

  /// ```dart
  /// "Start my own"
  /// ```
  String get startMyOwn => """Start my own""";

  /// ```dart
  /// "$name +$count"
  /// ```
  String plusOthers(String name, int count) => """$name +$count""";

  /// ```dart
  /// "Couldn't join"
  /// ```
  String get joinFailed => """Couldn't join""";

  /// ```dart
  /// "Shared trip"
  /// ```
  String get sharedTrip => """Shared trip""";

  /// ```dart
  /// "The trip keeps going for everyone else."
  /// ```
  String get leaveTripBody => """The trip keeps going for everyone else.""";

  /// ```dart
  /// "Couldn't leave"
  /// ```
  String get leaveFailed => """Couldn't leave""";

  /// ```dart
  /// "Ends it for everyone. Nothing checked off reaches your lists."
  /// ```
  String get cancelTripBody =>
      """Ends it for everyone. Nothing checked off reaches your lists.""";

  /// ```dart
  /// "Couldn't cancel"
  /// ```
  String get cancelFailed => """Couldn't cancel""";

  /// ```dart
  /// "${_plural(count, one: '1 bought', many: '$count bought')}"
  /// ```
  String boughtTally(int count) =>
      """${_plural(count, one: '1 bought', many: '$count bought')}""";

  /// ```dart
  /// "${_plural(count, one: '1 shop', many: '$count shops')}"
  /// ```
  String storeTally(int count) =>
      """${_plural(count, one: '1 shop', many: '$count shops')}""";

  /// ```dart
  /// "Not set"
  /// ```
  String get notBilled => """Not set""";

  /// ```dart
  /// "Currency"
  /// ```
  String get currency => """Currency""";

  /// ```dart
  /// "Numbers only"
  /// ```
  String get notANumber => """Numbers only""";

  /// ```dart
  /// "Crown"
  /// ```
  String get crown => """Crown""";

  /// ```dart
  /// "Scroll the list"
  /// ```
  String get crownScrollsList => """Scroll the list""";

  /// ```dart
  /// "Turn pages"
  /// ```
  String get crownTurnsPages => """Turn pages""";

  /// ```dart
  /// "Undo"
  /// ```
  String get undoWindow => """Undo""";

  /// ```dart
  /// "Off"
  /// ```
  String get undoOff => """Off""";

  /// ```dart
  /// "${_plural(count, one: '1 second', many: '$count seconds')}"
  /// ```
  String undoSeconds(int count) =>
      """${_plural(count, one: '1 second', many: '$count seconds')}""";

  /// ```dart
  /// "Sign in with QR"
  /// ```
  String get qrSignIn => """Sign in with QR""";

  /// ```dart
  /// "Your server"
  /// ```
  String get qrServer => """Your server""";

  /// ```dart
  /// "cloud.example.com"
  /// ```
  String get qrServerHint => """cloud.example.com""";

  /// ```dart
  /// "Show code"
  /// ```
  String get qrShowCode => """Show code""";

  /// ```dart
  /// "Couldn't reach that server"
  /// ```
  String get qrUnreachable => """Couldn't reach that server""";

  /// ```dart
  /// "The code expired"
  /// ```
  String get qrExpired => """The code expired""";

  /// ```dart
  /// "Couldn't save the sign-in on this watch"
  /// ```
  String get qrNotSaved => """Couldn't save the sign-in on this watch""";

  /// ```dart
  /// "Start over"
  /// ```
  String get qrStartOver => """Start over""";

  /// ```dart
  /// "${host} sent a certificate this watch can't verify. Trust it only if the fingerprint is the one you expect."
  /// ```
  String certUntrustedBody(String host) =>
      """${host} sent a certificate this watch can't verify. Trust it only if the fingerprint is the one you expect.""";

  /// ```dart
  /// "Server not verified"
  /// ```
  String get certUntrustedShort => """Server not verified""";

  /// ```dart
  /// "Server address moved"
  /// ```
  String get serverMovedShort => """Server address moved""";

  /// ```dart
  /// "Trust certificate"
  /// ```
  String get trustCertificate => """Trust certificate""";

  /// ```dart
  /// "Trust"
  /// ```
  String get certTrust => """Trust""";

  /// ```dart
  /// "Couldn't read that server's certificate"
  /// ```
  String get certUnreadable => """Couldn't read that server's certificate""";

  /// ```dart
  /// "Notifications"
  /// ```
  String get notifications => """Notifications""";

  /// ```dart
  /// "Allowed"
  /// ```
  String get notificationsAllowed => """Allowed""";

  /// ```dart
  /// "Blocked"
  /// ```
  String get notificationsBlocked => """Blocked""";

  /// ```dart
  /// "Shopping trip"
  /// ```
  String get shoppingTripChip => """Shopping trip""";

  /// ```dart
  /// "Follow phone"
  /// ```
  String get followPhone => """Follow phone""";

  /// ```dart
  /// "Accent"
  /// ```
  String get accent => """Accent""";

  /// ```dart
  /// "Your Nextcloud color"
  /// ```
  String get accentServer => """Your Nextcloud color""";

  /// ```dart
  /// "Pantry color"
  /// ```
  String get accentApp => """Pantry color""";

  /// ```dart
  /// "+$amount"
  /// ```
  String stockRaised(String amount) => """+$amount""";

  /// ```dart
  /// "−$amount"
  /// ```
  String stockLowered(String amount) => """−$amount""";

  /// ```dart
  /// "Done adjusting"
  /// ```
  String get stockClose => """Done adjusting""";

  /// ```dart
  /// "Nothing needs restock"
  /// ```
  String get nothingNeedsRestock => """Nothing needs restock""";
}

class WatchMessages {
  final Messages _parent;
  const WatchMessages(this._parent);

  /// ```dart
  /// "Watch"
  /// ```
  String get title => """Watch""";

  /// ```dart
  /// "${name} wants to sign in"
  /// ```
  String requestTitle(String name) => """${name} wants to sign in""";

  /// ```dart
  /// "It will use your account ${account} on ${server}."
  /// ```
  String requestBody(String account, String server) =>
      """It will use your account ${account} on ${server}.""";

  /// ```dart
  /// "Only allow this if the watch is yours. It gets the same access to your household as this phone."
  /// ```
  String get requestWarning =>
      """Only allow this if the watch is yours. It gets the same access to your household as this phone.""";

  /// ```dart
  /// "Allow"
  /// ```
  String get allow => """Allow""";

  /// ```dart
  /// "Deny"
  /// ```
  String get deny => """Deny""";

  /// ```dart
  /// "Signing in your watch"
  /// ```
  String get transferring => """Signing in your watch""";

  /// ```dart
  /// "Keep this screen open until it finishes."
  /// ```
  String get transferringBody => """Keep this screen open until it finishes.""";

  /// ```dart
  /// "Your watch is signed in"
  /// ```
  String get pairedSnack => """Your watch is signed in""";

  /// ```dart
  /// "Couldn't reach your watch"
  /// ```
  String get pairFailedSnack => """Couldn't reach your watch""";

  /// ```dart
  /// "Open Pantry on your watch and tap Open on phone. The request shows up here."
  /// ```
  String get waitingBody =>
      """Open Pantry on your watch and tap Open on phone. The request shows up here.""";

  /// ```dart
  /// "Your watch is signed in and keeps in step with this phone."
  /// ```
  String get pairedBody =>
      """Your watch is signed in and keeps in step with this phone.""";

  /// ```dart
  /// "Signed in"
  /// ```
  String get pairedStatus => """Signed in""";

  /// ```dart
  /// "Your watch"
  /// ```
  String get unnamedWatch => """Your watch""";

  /// ```dart
  /// "Unpair watch"
  /// ```
  String get unpair => """Unpair watch""";

  /// ```dart
  /// "Sign this watch out and stop syncing to it"
  /// ```
  String get unpairSubtitle => """Sign this watch out and stop syncing to it""";

  /// ```dart
  /// "Unpair this watch?"
  /// ```
  String get unpairTitle => """Unpair this watch?""";

  /// ```dart
  /// "The watch signs out and forgets your household. You can set it up again any time."
  /// ```
  String get unpairBody =>
      """The watch signs out and forgets your household. You can set it up again any time.""";

  /// ```dart
  /// "Item details on the watch"
  /// ```
  String get chipsTitle => """Item details on the watch""";

  /// ```dart
  /// "The watch picks its own item details, under Chips on this watch in its settings. Changing them on this phone leaves the watch as it is."
  /// ```
  String get chipsBody =>
      """The watch picks its own item details, under Chips on this watch in its settings. Changing them on this phone leaves the watch as it is.""";
}

class WatchTipsMessages {
  final Messages _parent;
  const WatchTipsMessages(this._parent);

  /// ```dart
  /// "Tips"
  /// ```
  String get section => """Tips""";

  /// ```dart
  /// "Short walkthroughs of how the watch app works on your wrist."
  /// ```
  String get sectionBody =>
      """Short walkthroughs of how the watch app works on your wrist.""";

  /// ```dart
  /// "Step by step"
  /// ```
  String get stepsLabel => """Step by step""";

  /// ```dart
  /// "Set up your watch"
  /// ```
  String get pairTitle => """Set up your watch""";

  /// ```dart
  /// "Sign the watch in from this phone"
  /// ```
  String get pairSubtitle => """Sign the watch in from this phone""";

  /// ```dart
  /// "A watch is a poor place to type a password, so it borrows the sign-in from this phone instead. Nothing is typed on your wrist."
  /// ```
  String get pairBody =>
      """A watch is a poor place to type a password, so it borrows the sign-in from this phone instead. Nothing is typed on your wrist.""";

  /// ```dart
  /// "Open Pantry on your watch. It shows a setup screen."
  /// ```
  String get pairStep1 =>
      """Open Pantry on your watch. It shows a setup screen.""";

  /// ```dart
  /// "Tap Open on phone. The watch asks this phone to take over."
  /// ```
  String get pairStep2 =>
      """Tap Open on phone. The watch asks this phone to take over.""";

  /// ```dart
  /// "Unlock this phone and tap Allow on the request that appears here."
  /// ```
  String get pairStep3 =>
      """Unlock this phone and tap Allow on the request that appears here.""";

  /// ```dart
  /// "Keep this screen open until it says the watch is signed in."
  /// ```
  String get pairStep4 =>
      """Keep this screen open until it says the watch is signed in.""";

  /// ```dart
  /// "No phone to hand? The watch can show a QR code instead. Scan it with any camera and finish signing in through the browser that opens."
  /// ```
  String get pairNote =>
      """No phone to hand? The watch can show a QR code instead. Scan it with any camera and finish signing in through the browser that opens.""";

  /// ```dart
  /// "Tick items off"
  /// ```
  String get itemsTitle => """Tick items off""";

  /// ```dart
  /// "Tap to check, hold for the details"
  /// ```
  String get itemsSubtitle => """Tap to check, hold for the details""";

  /// ```dart
  /// "The row in the middle of the screen is the one your tap acts on. Everything you can do to an item hangs off that row."
  /// ```
  String get itemsBody =>
      """The row in the middle of the screen is the one your tap acts on. Everything you can do to an item hangs off that row.""";

  /// ```dart
  /// "Tap the middle row to check it off. Tap it again to bring it back."
  /// ```
  String get itemsStep1 =>
      """Tap the middle row to check it off. Tap it again to bring it back.""";

  /// ```dart
  /// "A ring drains around the row while the change is still yours to take back. Tap again inside that window and nothing is written at all."
  /// ```
  String get itemsStep2 =>
      """A ring drains around the row while the change is still yours to take back. Tap again inside that window and nothing is written at all.""";

  /// ```dart
  /// "Press and hold a row to open it. Quantity, price, category and notes are there, along with a button that opens the item on this phone."
  /// ```
  String get itemsStep3 =>
      """Press and hold a row to open it. Quantity, price, category and notes are there, along with a button that opens the item on this phone.""";

  /// ```dart
  /// "Tapping a row that is not in the middle simply brings it there. The tap after that is the one that acts, so a mis-aim costs a scroll and nothing else."
  /// ```
  String get itemsNote =>
      """Tapping a row that is not in the middle simply brings it there. The tap after that is the one that acts, so a mis-aim costs a scroll and nothing else.""";

  /// ```dart
  /// "Find your way around"
  /// ```
  String get pagesTitle => """Find your way around""";

  /// ```dart
  /// "Swipe between pages, swipe back out"
  /// ```
  String get pagesSubtitle => """Swipe between pages, swipe back out""";

  /// ```dart
  /// "The watch app is a row of full-screen pages under one title bar. There is no menu to open."
  /// ```
  String get pagesBody =>
      """The watch app is a row of full-screen pages under one title bar. There is no menu to open.""";

  /// ```dart
  /// "Swipe sideways to move between your list, the photo board, the notes wall and the account page."
  /// ```
  String get pagesStep1 =>
      """Swipe sideways to move between your list, the photo board, the notes wall and the account page.""";

  /// ```dart
  /// "The bars under the title say how many pages there are and which one you are on."
  /// ```
  String get pagesStep2 =>
      """The bars under the title say how many pages there are and which one you are on.""";

  /// ```dart
  /// "Swipe in from the edge of the screen to back out of anything you opened."
  /// ```
  String get pagesStep3 =>
      """Swipe in from the edge of the screen to back out of anything you opened.""";

  /// ```dart
  /// "The title always names the page you are on, and the line under it names the group the middle row belongs to."
  /// ```
  String get pagesNote =>
      """The title always names the page you are on, and the line under it names the group the middle row belongs to.""";

  /// ```dart
  /// "Switch lists"
  /// ```
  String get listsTitle => """Switch lists""";

  /// ```dart
  /// "Tap the title at the top"
  /// ```
  String get listsSubtitle => """Tap the title at the top""";

  /// ```dart
  /// "The name at the top of the screen is a button. Tapping it opens the two things you would leave a list for."
  /// ```
  String get listsBody =>
      """The name at the top of the screen is a button. Tapping it opens the two things you would leave a list for.""";

  /// ```dart
  /// "Tap the list name at the top of the screen."
  /// ```
  String get listsStep1 => """Tap the list name at the top of the screen.""";

  /// ```dart
  /// "Two buttons drop down under it, Start shopping and Change list."
  /// ```
  String get listsStep2 =>
      """Two buttons drop down under it, Start shopping and Change list.""";

  /// ```dart
  /// "Tap Change list and pick another one, or All lists to see everything at once."
  /// ```
  String get listsStep3 =>
      """Tap Change list and pick another one, or All lists to see everything at once.""";

  /// ```dart
  /// "The buttons fold away on their own after a few seconds, so tapping the title by accident costs nothing."
  /// ```
  String get listsNote =>
      """The buttons fold away on their own after a few seconds, so tapping the title by accident costs nothing.""";

  /// ```dart
  /// "Shop a trip"
  /// ```
  String get shoppingTitle => """Shop a trip""";

  /// ```dart
  /// "Walk the shops with your phone in your pocket"
  /// ```
  String get shoppingSubtitle =>
      """Walk the shops with your phone in your pocket""";

  /// ```dart
  /// "A trip turns the watch into a shopping companion. The pages become the ones you want in an aisle, and the household can follow along."
  /// ```
  String get shoppingBody =>
      """A trip turns the watch into a shopping companion. The pages become the ones you want in an aisle, and the household can follow along.""";

  /// ```dart
  /// "Tap the title, then Start shopping. Pick the lists to shop, the shops to walk, and whether housemates see the trip."
  /// ```
  String get shoppingStep1 =>
      """Tap the title, then Start shopping. Pick the lists to shop, the shops to walk, and whether housemates see the trip.""";

  /// ```dart
  /// "The pages become the trip itself, one each for where it has got to, the list, what you bought and what you skipped."
  /// ```
  String get shoppingStep2 =>
      """The pages become the trip itself, one each for where it has got to, the list, what you bought and what you skipped.""";

  /// ```dart
  /// "Tick items as you go. Skipped ones land on their own page and go back on the list with a tap."
  /// ```
  String get shoppingStep3 =>
      """Tick items as you go. Skipped ones land on their own page and go back on the list with a tap.""";

  /// ```dart
  /// "As you leave a shop, the watch asks what the till charged and moves you on to the next one."
  /// ```
  String get shoppingStep4 =>
      """As you leave a shop, the watch asks what the till charged and moves you on to the next one.""";

  /// ```dart
  /// "After the last shop, Finish trip shows the tally before anything is closed."
  /// ```
  String get shoppingStep5 =>
      """After the last shop, Finish trip shows the tally before anything is closed.""";

  /// ```dart
  /// "Tapping a shop on the progression page moves the trip straight to it, backwards as well as forwards, so a wrong turn is a correction rather than a restart."
  /// ```
  String get shoppingNote =>
      """Tapping a shop on the progression page moves the trip straight to it, backwards as well as forwards, so a wrong turn is a correction rather than a restart.""";

  /// ```dart
  /// "Turn the crown"
  /// ```
  String get crownTitle => """Turn the crown""";

  /// ```dart
  /// "Scroll the list, or turn the pages"
  /// ```
  String get crownSubtitle => """Scroll the list, or turn the pages""";

  /// ```dart
  /// "Turning the crown or the rotating bezel scrolls whatever list is in front of you, which keeps your finger off the thing you are reading."
  /// ```
  String get crownBody =>
      """Turning the crown or the rotating bezel scrolls whatever list is in front of you, which keeps your finger off the thing you are reading.""";

  /// ```dart
  /// "Turn the crown to walk the list a row at a time. The row it lands on is the row a tap acts on."
  /// ```
  String get crownStep1 =>
      """Turn the crown to walk the list a row at a time. The row it lands on is the row a tap acts on.""";

  /// ```dart
  /// "To make a turn change pages instead, open Account, then Settings, then Crown on the watch."
  /// ```
  String get crownStep2 =>
      """To make a turn change pages instead, open Account, then Settings, then Crown on the watch.""";

  /// ```dart
  /// "A turn does one thing at a time. Handing the crown to the pages means lists are scrolled by finger alone."
  /// ```
  String get crownNote =>
      """A turn does one thing at a time. Handing the crown to the pages means lists are scrolled by finger alone.""";

  /// ```dart
  /// "It works without a signal"
  /// ```
  String get offlineTitle => """It works without a signal""";

  /// ```dart
  /// "Keep ticking in the cold aisle"
  /// ```
  String get offlineSubtitle => """Keep ticking in the cold aisle""";

  /// ```dart
  /// "The watch keeps its own copy of your household, so it opens and works with nothing in range. No phone, no Wi-Fi, no watch data plan."
  /// ```
  String get offlineBody =>
      """The watch keeps its own copy of your household, so it opens and works with nothing in range. No phone, no Wi-Fi, no watch data plan.""";

  /// ```dart
  /// "A small dot at the top of the screen means everything you have done is saved."
  /// ```
  String get offlineStep1 =>
      """A small dot at the top of the screen means everything you have done is saved.""";

  /// ```dart
  /// "A cloud with a number beside it means that many changes are waiting for a connection."
  /// ```
  String get offlineStep2 =>
      """A cloud with a number beside it means that many changes are waiting for a connection.""";

  /// ```dart
  /// "They go out on their own the moment the watch is back in range. There is nothing to press."
  /// ```
  String get offlineStep3 =>
      """They go out on their own the moment the watch is back in range. There is nothing to press.""";

  /// ```dart
  /// "Keep a list one swipe away"
  /// ```
  String get tileTitle => """Keep a list one swipe away""";

  /// ```dart
  /// "Add the Pantry tile"
  /// ```
  String get tileSubtitle => """Add the Pantry tile""";

  /// ```dart
  /// "Tiles are the screens beside your watch face. Pantry publishes one that names your lists, so a list is a swipe away rather than an app launch."
  /// ```
  String get tileBody =>
      """Tiles are the screens beside your watch face. Pantry publishes one that names your lists, so a list is a swipe away rather than an app launch.""";

  /// ```dart
  /// "From the watch face, swipe sideways until you reach the tiles."
  /// ```
  String get tileStep1 =>
      """From the watch face, swipe sideways until you reach the tiles.""";

  /// ```dart
  /// "Press and hold, tap the plus, and pick Pantry from the list."
  /// ```
  String get tileStep2 =>
      """Press and hold, tap the plus, and pick Pantry from the list.""";

  /// ```dart
  /// "Tap a list on the tile to open the app straight on it."
  /// ```
  String get tileStep3 =>
      """Tap a list on the tile to open the app straight on it.""";
}

class TourMessages {
  final Messages _parent;
  const TourMessages(this._parent);

  /// ```dart
  /// "Switch lists here"
  /// ```
  String get switcherTitle => """Switch lists here""";

  /// ```dart
  /// "Tap the list's name to move to another list, or to make a new one."
  /// ```
  String get switcherBody =>
      """Tap the list's name to move to another list, or to make a new one.""";

  /// ```dart
  /// "Add an item"
  /// ```
  String get composeTitle => """Add an item""";

  /// ```dart
  /// "Type something you need here and add it. The chips above it set a category, an amount and more."
  /// ```
  String get composeBody =>
      """Type something you need here and add it. The chips above it set a category, an amount and more.""";

  /// ```dart
  /// "Everything in one menu"
  /// ```
  String get menuTitle => """Everything in one menu""";

  /// ```dart
  /// "Long-press the item to see everything you can do with it."
  /// ```
  String get menuBodyTouch =>
      """Long-press the item to see everything you can do with it.""";

  /// ```dart
  /// "Right-click the item to see everything you can do with it."
  /// ```
  String get menuBodyPointer =>
      """Right-click the item to see everything you can do with it.""";

  /// ```dart
  /// "Swipe for quick actions"
  /// ```
  String get swipeTitle => """Swipe for quick actions""";

  /// ```dart
  /// "Swipe the item right to check it off, or left to remove or archive it. Swipe all the way to do it at once."
  /// ```
  String get swipeBody =>
      """Swipe the item right to check it off, or left to remove or archive it. Swipe all the way to do it at once.""";

  /// ```dart
  /// "Quick actions on hover"
  /// ```
  String get hoverTitle => """Quick actions on hover""";

  /// ```dart
  /// "Point at the item and its quick actions appear on its corner."
  /// ```
  String get hoverBody =>
      """Point at the item and its quick actions appear on its corner.""";

  /// ```dart
  /// "Your list's own menu"
  /// ```
  String get listMenuTitle => """Your list's own menu""";

  /// ```dart
  /// "Tap ⋮ for sorting and views, selecting items, the list's settings, and its categories, stores and labels."
  /// ```
  String get listMenuBody =>
      """Tap ⋮ for sorting and views, selecting items, the list's settings, and its categories, stores and labels.""";

  /// ```dart
  /// "Count what you have"
  /// ```
  String get stockStepperTitle => """Count what you have""";

  /// ```dart
  /// "Tap − or + to count one at a time. Hold − when it's all gone, or hold + to fill it back up to max."
  /// ```
  String get stockStepperBody =>
      """Tap − or + to count one at a time. Hold − when it's all gone, or hold + to fill it back up to max.""";

  /// ```dart
  /// "Type an amount"
  /// ```
  String get stockAmountTitle => """Type an amount""";

  /// ```dart
  /// "Hold the amount to type it manually."
  /// ```
  String get stockAmountBody => """Hold the amount to type it manually.""";

  /// ```dart
  /// "In the cart?"
  /// ```
  String get tripCheckTitle => """In the cart?""";

  /// ```dart
  /// "Swipe the item right to check it off."
  /// ```
  String get tripCheckBodyTouch => """Swipe the item right to check it off.""";

  /// ```dart
  /// "Drag the item right to check it off."
  /// ```
  String get tripCheckBodyPointer => """Drag the item right to check it off.""";

  /// ```dart
  /// "Not this time?"
  /// ```
  String get tripDropTitle => """Not this time?""";

  /// ```dart
  /// "Swipe the item left to drop it from this trip. It stays on your list."
  /// ```
  String get tripDropBodyTouch =>
      """Swipe the item left to drop it from this trip. It stays on your list.""";

  /// ```dart
  /// "Drag the item left to drop it from this trip. It stays on your list."
  /// ```
  String get tripDropBodyPointer =>
      """Drag the item left to drop it from this trip. It stays on your list.""";

  /// ```dart
  /// "Got it"
  /// ```
  String get gotIt => """Got it""";

  /// ```dart
  /// "Need more than a name?"
  /// ```
  String get expandTitle => """Need more than a name?""";

  /// ```dart
  /// "Expand the add bar into the full form for the amount, category, notes and more."
  /// ```
  String get expandBody =>
      """Expand the add bar into the full form for the amount, category, notes and more.""";

  /// ```dart
  /// "Everything for this list"
  /// ```
  String get gridMenuTitle => """Everything for this list""";

  /// ```dart
  /// "Each tile is a group. Tap one to see what's in it, or to do it right away."
  /// ```
  String get gridMenuBody =>
      """Each tile is a group. Tap one to see what's in it, or to do it right away.""";

  /// ```dart
  /// "Selecting"
  /// ```
  String get selectionTitle => """Selecting""";

  /// ```dart
  /// "Tap items to select or unselect them. The bar at the bottom acts on everything selected."
  /// ```
  String get selectionBodyTouch =>
      """Tap items to select or unselect them. The bar at the bottom acts on everything selected.""";

  /// ```dart
  /// "Click items to select or unselect them. The buttons up here act on everything selected."
  /// ```
  String get selectionBodyPointer =>
      """Click items to select or unselect them. The buttons up here act on everything selected.""";

  /// ```dart
  /// "Search is down here"
  /// ```
  String get navSearchTitle => """Search is down here""";

  /// ```dart
  /// "Search sits at the bottom, within thumb reach. Tap it to search this list. You can choose what these buttons hold in Settings."
  /// ```
  String get navSearchBody =>
      """Search sits at the bottom, within thumb reach. Tap it to search this list. You can choose what these buttons hold in Settings.""";

  /// ```dart
  /// "Search and filter"
  /// ```
  String get searchFieldTitle => """Search and filter""";

  /// ```dart
  /// "Type words in any order, with or without accents. Type a filter like label:urgent or store:costco and press space to turn it into a filter."
  /// ```
  String get searchFieldBody =>
      """Type words in any order, with or without accents. Type a filter like label:urgent or store:costco and press space to turn it into a filter.""";
}

class ImageActionsMessages {
  final Messages _parent;
  const ImageActionsMessages(this._parent);

  /// ```dart
  /// "Download"
  /// ```
  String get download => """Download""";

  /// ```dart
  /// "Share"
  /// ```
  String get share => """Share""";

  /// ```dart
  /// "Getting the image…"
  /// ```
  String get preparing => """Getting the image…""";

  /// ```dart
  /// "Image saved"
  /// ```
  String get saved => """Image saved""";

  /// ```dart
  /// "Couldn't save the image"
  /// ```
  String get saveFailed => """Couldn't save the image""";

  /// ```dart
  /// "Couldn't share the image"
  /// ```
  String get shareFailed => """Couldn't share the image""";
}

class SharingMessages {
  final Messages _parent;
  const SharingMessages(this._parent);

  /// ```dart
  /// "Share with people"
  /// ```
  String get action => """Share with people""";

  /// ```dart
  /// "Shared with"
  /// ```
  String get title => """Shared with""";

  /// ```dart
  /// "People you share with can see this even when they couldn't otherwise. Only people in this house can be added."
  /// ```
  String get hint =>
      """People you share with can see this even when they couldn't otherwise. Only people in this house can be added.""";

  /// ```dart
  /// "Choose who in the house can see this list, and whether they can edit it"
  /// ```
  String get listHint =>
      """Choose who in the house can see this list, and whether they can edit it""";

  /// ```dart
  /// "Not shared with anyone"
  /// ```
  String get empty => """Not shared with anyone""";

  /// ```dart
  /// "Add a person"
  /// ```
  String get add => """Add a person""";

  /// ```dart
  /// "Share with"
  /// ```
  String get addTitle => """Share with""";

  /// ```dart
  /// "No one else in the house to share with"
  /// ```
  String get noOneToAdd => """No one else in the house to share with""";

  /// ```dart
  /// "Can view"
  /// ```
  String get canView => """Can view""";

  /// ```dart
  /// "Can edit"
  /// ```
  String get canEdit => """Can edit""";

  /// ```dart
  /// "Stop sharing with ${name}"
  /// ```
  String remove(String name) => """Stop sharing with ${name}""";

  /// ```dart
  /// "Sharing updated"
  /// ```
  String get saved => """Sharing updated""";

  /// ```dart
  /// "Couldn't load who this is shared with"
  /// ```
  String get loadFailed => """Couldn't load who this is shared with""";

  /// ```dart
  /// "Couldn't change who this is shared with"
  /// ```
  String get saveFailed => """Couldn't change who this is shared with""";

  /// ```dart
  /// "You can't change who this is shared with"
  /// ```
  String get notAllowed => """You can't change who this is shared with""";

  /// ```dart
  /// "You can only share with people in this house"
  /// ```
  String get notMember => """You can only share with people in this house""";
}

Map<String, String> get messagesMap => {
  """common.scopeFilter""": """Show""",
  """common.scopeEverything""": """Everything""",
  """common.scopeGlobalOnly""": """Global only""",
  """common.appTitle""": """Pantry""",
  """common.add""": """Add""",
  """common.cancel""": """Cancel""",
  """common.delete""": """Delete""",
  """common.save""": """Save""",
  """common.retry""": """Retry""",
  """common.refresh""": """Refresh""",
  """common.logout""": """Logout""",
  """common.loading""": """Loading...""",
  """common.error""": """Error""",
  """common.copy""": """Copy""",
  """common.copied""": """Copied""",
  """common.closeDialog""": """Done""",
  """common.dismiss""": """Dismiss""",
  """common.remove""": """Remove""",
  """common.noSearchResults""": """Nothing matches your search.""",
  """common.selectAll""": """Select all""",
  """common.clearSelection""": """Clear selection""",
  """common.select""": """Select""",
  """common.search""": """Search""",
  """common.clear""": """Clear""",
  """common.more""": """More""",
  """common.sort""": """Sort""",
  """common.permissionDenied""": """You don't have permission to do that""",
  """common.noAccessTitle""": """No access""",
  """common.noAccessBody""":
      """You don't have access to anything in this house yet. An admin can grant you permissions in the Pantry web app.""",
  """common.sessionExpiredTitle""": """Sign-in expired""",
  """common.sessionExpiredBody""":
      """The server is no longer accepting your sign-in. Your data is still here, and any changes you make wait until you sign in again.""",
  """common.signInAgain""": """Sign in again""",
  """common.serverMovedTitle""": """Server address has moved""",
  """common.serverMovedUnknownBody""":
      """Your server is sending changes to another address, so they can't be saved. They wait here until you sign in again with the server's current address.""",
  """common.useNewAddress""": """Use new address""",
  """login.connectToNextcloud""": """Connect to your Nextcloud instance""",
  """login.serverUrl""": """Server URL""",
  """login.serverUrlHint""": """cloud.example.com""",
  """login.connect""": """Connect""",
  """login.waitingForAuth""": """Waiting for authentication...
Please complete login in your browser.""",
  """login.couldNotConnect""":
      """Could not connect to server. Please check the URL.""",
  """login.loginFailed""": """Login failed. Please try again.""",
  """login.seeDetails""": """See details""",
  """login.errorDetailsTitle""": """Error details""",
  """login.untrustedCertTitle""": """Untrusted certificate""",
  """login.untrustedCertWarning""":
      """Only trust this certificate if you recognize the fingerprint. Trusting a certificate from someone you don't expect can let an attacker read your traffic.""",
  """login.trustCertificate""": """Trust certificate""",
  """login.certFingerprint""": """SHA-256 fingerprint""",
  """login.certSubject""": """Subject""",
  """login.certIssuer""": """Issuer""",
  """login.certValidity""": """Valid""",
  """login.useAppPassword""": """Sign in with an app password instead""",
  """login.useBrowserLogin""": """Sign in with your browser instead""",
  """login.username""": """Username""",
  """login.appPassword""": """App password""",
  """login.appPasswordHelp""":
      """Create an app password in Nextcloud under Settings → Security → Devices & sessions. Use this if the browser login won't open or your server uses a self-signed certificate.""",
  """login.appPasswordMissing""":
      """Please enter your username and app password.""",
  """login.signIn""": """Sign in""",
  """login.couldNotReachServer""":
      """Couldn't reach the server. Check the address, and your network or VPN connection.""",
  """login.connectionTimeout""":
      """The server took too long to respond. Check your network or VPN connection and try again.""",
  """login.couldNotSaveSignIn""":
      """Signed in, but this device couldn't save your sign-in. Clear Pantry's storage in your device settings, then sign in again.""",
  """login.certProbeFailed""":
      """Couldn't read the server's certificate to verify it. The connection may be unstable, or the server may be unreachable.""",
  """home.noHouses""": """No houses yet.""",
  """home.noHousesBody""":
      """Houses are shared spaces for your household. Create your first house to start adding lists, photos and notes.""",
  """home.createHouse""": """Create house""",
  """home.houseName""": """House name""",
  """home.houseDescription""": """Description (optional)""",
  """home.createHouseFailed""": """Failed to create house.""",
  """home.failedToLoadHouses""": """Failed to load houses.""",
  """home.serverAppMissingTitle""": """Pantry is not installed""",
  """home.serverAppMissingBody""":
      """This app is a client for the Pantry app on Nextcloud. It looks like Pantry isn't installed on your server yet. Ask your administrator to install it from the Nextcloud app store, or install it yourself if you have admin access.""",
  """home.openAppStore""": """Open Nextcloud apps""",
  """home.learnMore""": """Learn more""",
  """nav.checklists""": """Checklists""",
  """nav.checklist""": """Checklist""",
  """nav.lists""": """Lists""",
  """nav.list""": """List""",
  """nav.photoBoard""": """Photo Board""",
  """nav.notesWall""": """Notes Wall""",
  """widget.chooseListsTitle""": """Choose lists""",
  """widget.chooseListsSubtitle""": """Pick which lists this widget shows.""",
  """widget.chooseListTitle""": """Choose a list""",
  """widget.chooseListSubtitle""": """Pick the list this widget shows.""",
  """widget.noLists""": """No lists available.""",
  """widget.hideCheckbox""": """Hide checkboxes""",
  """widget.hideCheckboxBody""":
      """Tap an item to check it off. Tap where the checkbox was to open the item.""",
  """onboarding.next""": """Next""",
  """onboarding.back""": """Back""",
  """onboarding.skip""": """Skip""",
  """onboarding.done""": """Get started""",
  """onboarding.welcomeUpdateTitle""": """What's new""",
  """onboarding.checklistsRedesignTitle""": """Checklists got a fresh look""",
  """onboarding.checklistsRedesignBody""":
      """The checklist page has been rebuilt from the ground up — a cleaner layout, faster way to add items, and quick actions on every row. The next few pages walk through what's new.""",
  """onboarding.checklistSelectorTitle""": """Switch lists from the top""",
  """onboarding.checklistSelectorBody""":
      """Tap the list name or its icon at the top of the screen to switch between lists or create a new one.""",
  """onboarding.checklistSelectorHint""": """Tap to switch lists""",
  """onboarding.mockListGroceries""": """Groceries""",
  """onboarding.mockListHardware""": """Hardware store""",
  """onboarding.mockListWeekend""": """Weekend trip""",
  """onboarding.newListLabel""": """New list""",
  """onboarding.swipeActionsTitle""": """Swipe for quick actions""",
  """onboarding.swipeActionsBody""":
      """Swipe an item right to check it off, or left to remove or archive it. Swipe all the way across to do it in one go, with Undo right there if you didn't mean it.""",
  """onboarding.swipeActionsHint""": """Swipe left""",
  """onboarding.swipeActionsHintBack""": """Swipe right""",
  """onboarding.swipeActionsHintFull""": """Swipe all the way""",
  """onboarding.contextMenuTitle""": """Everything in one menu""",
  """onboarding.contextMenuBody""":
      """Long-press an item, list, note or photo to see everything you can do with it. With a mouse, right-click it instead.""",
  """onboarding.contextMenuHintTouch""": """Long-press""",
  """onboarding.addItemsTitle""": """A faster way to add items""",
  """onboarding.addItemsBody""":
      """Tap the field at the bottom to type a new item, then tag it with a category, quantity, recurrence, or photo using the chips above.""",
  """onboarding.mockComposeListName""": """Groceries""",
  """onboarding.progressHeroTitle""": """Hide the progress card""",
  """onboarding.progressHeroBody""":
      """Don't need the progress ring at the top? Swipe it away.""",
  """onboarding.progressHeroHint""": """Swipe to dismiss""",
  """onboarding.progressHeroDismissTitle""": """Hide the progress card""",
  """onboarding.progressHeroDismissBody""":
      """Don't need the progress ring at the top? Click the X on the card to hide it.""",
  """onboarding.widgetListsTitle""": """Choose lists for your widget""",
  """onboarding.widgetListsBody""":
      """Add the Pantry widget to your home screen to see how many items are left on each list at a glance — no need to open the app.""",
  """onboarding.widgetListsActionLabel""": """Choose lists""",
  """onboarding.widgetListsWidgetTitle""": """Pantry""",
  """onboarding.widgetListsWidgetEmpty""": """All done""",
  """onboarding.pinnedNotesTitle""": """Keep important notes on top""",
  """onboarding.pinnedNotesBody""":
      """Pin a note from its menu — long-press or right-click it — to lock it to the top of your Notes Wall, so it stays visible above newer notes.""",
  """onboarding.mockPinnedNoteTitle""": """Wi-Fi password""",
  """onboarding.mockPinnedNoteContent""": """Network: Home
Password: pantry-rocks""",
  """onboarding.mockItemName""": """Tomatoes""",
  """onboarding.mockItemQuantity""": """x2""",
  """onboarding.mockItemCategory""": """Produce""",
  """onboarding.mockHardwareItemName""": """Light bulbs""",
  """onboarding.mockBulkItemThird""": """Milk""",
  """onboarding.mockBulkItemFourth""": """Bread""",
  """onboarding.allListsTitle""": """Everything in one view""",
  """onboarding.allListsBody""":
      """Open the All lists view from the list switcher to see items from every list together. When you add an item from here, the form asks which list to put it in — pick it from the List chip.""",
  """onboarding.bulkAddTitle""": """Add many items at once""",
  """onboarding.bulkAddBody""":
      """Flip on the Multiple toggle and the input grows into a multi-line box — every line becomes its own item. Handy when you're pasting a list or jotting down a whole grocery run.""",
  """onboarding.bulkSelectTitle""": """Act on many items at once""",
  """onboarding.bulkSelectBody""":
      """Pick Select from an item's menu — or Select items in the list menu — to start selecting, then move, copy, set a category, or delete everything you picked in one go.""",
  """onboarding.barcodeScanTitle""": """Scan a barcode to add items""",
  """onboarding.barcodeScanBody""":
      """Tap the scan button in the add bar and point your camera at a product's barcode. Pantry looks up the name, category and photo and fills them in for you — or type the number by hand. The first scan of a product does the lookup; after that it's instant for everyone in your house.""",
  """onboarding.barcodeScanMockName""": """Coca-Cola Zero""",
  """onboarding.barcodeScanMockCategory""": """Beverages""",
  """onboarding.priceTitle""": """Add prices to your items""",
  """onboarding.priceBody""":
      """Give any item a price — a single amount or a range — in your currency of choice. It shows as a chip on the item, and you can filter your list by price to keep a shop on budget.""",
  """onboarding.priceMockName""": """Olive oil""",
  """onboarding.shoppingIntroTitle""": """Shop store by store""",
  """onboarding.shoppingIntroBody""":
      """Start a shopping trip over your lists, walk each store in order, and check items off as you go — with a running price total.""",
  """onboarding.shoppingMockStoreActive""": """Supermarket""",
  """onboarding.shoppingMockStoreNext""": """Pharmacy""",
  """onboarding.categoryScopeTitle""": """Categories, per list""",
  """onboarding.categoryScopeBody""":
      """Keep a category on a single list, or make it global so it shows up on every list. New categories stay global unless you pick a list.""",
  """onboarding.categoryScopeGlobalCaption""": """Shows on every list""",
  """onboarding.categoryScopeScopedCaption""": """Shows on this list only""",
  """onboarding.customFieldsTitle""": """Fields of your own""",
  """onboarding.customFieldsBody""":
      """Track the details that matter to you — an expiry date, an aisle, a size. Set a field up once for the whole house or for a single list, and it shows on every item.""",
  """onboarding.customFieldsMockExpiry""": """Expiry""",
  """onboarding.customFieldsMockExpiryValue""": """12 Sep""",
  """onboarding.customFieldsMockAisle""": """Aisle""",
  """onboarding.customFieldsMockAisleValue""": """Dairy""",
  """onboarding.customFieldsTypesCaption""":
      """Pick the type that fits what you're tracking.""",
  """onboarding.watchTitle""": """Pantry on your wrist""",
  """onboarding.watchBody""":
      """There's a Wear OS app. Your lists, notes and photo board on the watch, working with no signal at all — and shopping trips you can walk with the phone in your pocket.""",
  """onboarding.joinTripTitle""": """Shop a trip together""",
  """onboarding.joinTripBody""":
      """When someone in your house is out shopping, a banner offers you their trip instead of a second one of your own. You walk it together — whatever one of you ticks off is gone for the other.""",
  """onboarding.joinTripMockHousemate""": """Dana""",
  """onboarding.joinTripHow""":
      """Already shopping? Joining saves your own trip to your history first. Step out of a trip you joined and it keeps running for everyone still in it.""",
  """onboarding.inventoryTitle""": """Know what's in the cupboard""",
  """onboarding.inventoryBody""":
      """Inventories track how much of each thing you have and when it goes off. Step amounts down as you use them, and Pantry flags what runs low or is about to expire.""",
  """onboarding.inventoryHow""":
      """Give an inventory a restock checklist in its settings, and anything low or expiring is put on it for you. Tick it off at the shop and the inventory fills back up.""",
  """onboarding.inventoryMockEggs""": """Eggs""",
  """onboarding.inventoryMockMilk""": """Milk""",
  """onboarding.inventoryMockFlour""": """Flour""",
  """onboarding.templateTitle""": """Templates for what you always buy""",
  """onboarding.templateBody""":
      """Keep the items you add again and again in a template. Attach it to a list, and typing there suggests its items, details and all.""",
  """onboarding.templateMockName""": """Weekly shop""",
  """onboarding.templateMockTyped""": """Mi""",
  """onboarding.templateMockFirst""": """Milk""",
  """onboarding.templateMockSecond""": """Mince""",
  """onboarding.smartInputTitle""": """Type it the way you'd say it""",
  """onboarding.smartInputBody""":
      """Write "2 L milk" and Pantry fills in the amount, then suggests a category from what your household picked for that item before. Anything you type or pick yourself always wins.""",
  """onboarding.smartInputMockTyped""": """2 L milk""",
  """onboarding.smartInputMockName""": """milk""",
  """onboarding.smartInputMockAmount""": """2 L""",
  """onboarding.smartInputMockCategory""": """Dairy""",
  """onboarding.dev.showOnboarding""": """Show onboarding""",
  """onboarding.dev.pickLastSeenTitle""": """Preview what's new""",
  """onboarding.dev.pickLastSeenBody""":
      """Pick a platform and the version to preview: you get the What's new and tours someone updating to it gets there.""",
  """onboarding.dev.neverSeen""": """Never seen (new user)""",
  """onboarding.dev.platformAndroid""": """Android""",
  """onboarding.dev.platformIphone""": """iPhone""",
  """onboarding.dev.platformDesktop""": """Desktop""",
  """onboarding.dev.previewNewUser""": """The full tour""",
  """onboarding.dev.previewNoPages""": """No pages""",
  """onboarding.dev.forceAllFeatures""": """Force-enable all features""",
  """onboarding.dev.sendTestNotification""": """Send test notification""",
  """onboarding.dev.pretendTouch""": """Pretend to use touch""",
  """notificationsIntro.title""": """Stay in the loop""",
  """notificationsIntro.body""":
      """Pantry can notify you when household members add items to lists, upload photos, or leave notes. Notifications are fetched from your own Nextcloud server — nothing goes through Google or third parties.""",
  """notificationsIntro.bullet1""": """Household activity alerts""",
  """notificationsIntro.bullet2""": """Fetched directly from your server""",
  """notificationsIntro.bullet3""": """Works even when the app is closed""",
  """notificationsIntro.enableButton""": """Enable notifications""",
  """notificationsIntro.skipButton""": """Not now""",
  """notificationsIntro.permissionDeniedTitle""": """Permission denied""",
  """notificationsIntro.permissionDeniedBody""":
      """You can enable notifications later in App Settings. If your device blocks them, you'll need to allow them in system settings first.""",
  """notificationsIntro.ok""": """OK""",
  """about.title""": """About""",
  """about.developer""": """Developer""",
  """about.documentation""": """Documentation""",
  """about.tour""": """Take the tour""",
  """about.tourConfirmBody""":
      """This takes you back to your lists and starts the tour there. The other tips, such as those for inventories and shopping trips, show again as you come across them.""",
  """about.tourConfirmStart""": """Start the tour""",
  """about.whatsNew""": """What's new""",
  """about.repository""": """Source code""",
  """about.nextcloudApp""": """Nextcloud app""",
  """about.privacyPolicy""": """Privacy policy""",
  """about.feedback""": """Feedback & issues""",
  """about.serverVersion""": """Nextcloud server""",
  """about.pantryServerVersion""": """Pantry on server""",
  """about.versionUnknown""": """Unknown""",
  """about.buyMeACoffee""": """Buy me a Coffee""",
  """settings.title""": """App Settings""",
  """settings.searchHint""": """Search settings""",
  """settings.searchEmpty""": """No settings match your search.""",
  """settings.generalSection""": """General""",
  """settings.generalSectionBody""": """Language, theme and colors""",
  """settings.interfaceSection""": """Interface""",
  """settings.interfaceSectionBody""":
      """Navigation, lists, notes and photos""",
  """settings.houseSection""": """House""",
  """settings.houseSectionBody""":
      """Name, times, trash, categories, stores and more""",
  """settings.houseCategories""": """Categories""",
  """settings.houseCategoriesBody""":
      """Group items and set the order you shop them in""",
  """settings.houseLabels""": """Labels""",
  """settings.houseLabelsBody""": """Tag items across your lists""",
  """settings.houseCustomFields""": """Custom fields""",
  """settings.houseCustomFieldsBody""": """Extra details to keep on items""",
  """settings.houseStores""": """Stores""",
  """settings.houseStoresBody""": """Where you shop and what you buy there""",
  """settings.houseReminders""": """Shopping reminders""",
  """settings.houseRemindersBody""": """What to remember when a trip starts""",
  """settings.houseGeneral""": """General""",
  """settings.houseAdminOnly""":
      """Only the house's admins can change these.""",
  """settings.houseDescriptionTitle""": """Description""",
  """settings.houseNoDescription""": """No description""",
  """settings.houseTimes""": """Times""",
  """settings.houseTimezone""": """Timezone""",
  """settings.houseTimezoneBody""":
      """The reopen and reminder times, and when each day starts, follow this timezone.""",
  """settings.houseTimezoneSearch""": """Search timezones""",
  """settings.houseRecurrenceTime""": """Repeating items reopen""",
  """settings.houseRecurrenceTimeBody""":
      """Repeating items become due again around this time, in the house timezone.""",
  """settings.houseRecurrenceTimeBodyServer""":
      """Repeating items become due again around this time, in the server's timezone.""",
  """settings.houseFieldReminderTime""": """Date reminders""",
  """settings.houseFieldReminderTimeBody""":
      """Reminders for date fields are sent around this time, in the house timezone.""",
  """settings.houseFieldReminderTimeBodyServer""":
      """Reminders for date fields are sent around this time, in the server's timezone.""",
  """settings.houseTrash""": """Trash""",
  """settings.houseTrashRetention""": """Keep in the trash""",
  """settings.houseTrashRetentionBody""":
      """How long deleted lists, items, notes and photos stay in the trash before they're gone for good.""",
  """settings.houseTrashRetentionForever""": """Until removed""",
  """settings.houseTrashRetentionLabel""": """Days""",
  """settings.houseTrashRetentionHint""":
      """0 keeps them until you remove them.""",
  """settings.houseTrashRetentionInvalid""":
      """Enter a whole number from 0 to 3650.""",
  """settings.houseSaveFailed""": """Couldn't save the house settings.""",
  """settings.interfaceNavigationSection""": """Navigation""",
  """settings.interfaceListsSection""": """Lists""",
  """settings.interfaceItemActionsSection""": """Item actions""",
  """settings.interfaceAddingSection""": """Adding items""",
  """settings.interfaceNotesSection""": """Notes""",
  """settings.interfacePhotosSection""": """Photos""",
  """settings.interfaceNavigationPage""": """Navigation & menus""",
  """settings.interfaceNavigationPageBody""":
      """Tab order, bottom buttons and menu style""",
  """settings.interfaceListsPageBody""":
      """Item rows, tapping, swiping and adding items""",
  """settings.interfaceNotesPageBody""": """Order, tapping and long-pressing""",
  """settings.interfacePhotosPageBody""": """Tapping and long-pressing""",
  """settings.interfaceDevicePage""": """Device""",
  """settings.interfaceDevicePageBody""": """Keeping the screen on""",
  """settings.interfaceDisplaySection""": """Display""",
  """settings.noteTapAction""": """Tapping a note""",
  """settings.noteTapActionBody""": """What happens when you tap a note.""",
  """settings.noteLongPressAction""": """Long-pressing a note""",
  """settings.noteLongPressActionBody""":
      """What happens when you long-press a note without dragging it.""",
  """settings.photoTapAction""": """Tapping a photo""",
  """settings.photoTapActionBody""": """What happens when you tap a photo.""",
  """settings.photoLongPressAction""": """Long-pressing a photo""",
  """settings.photoLongPressActionBody""":
      """What happens when you long-press a photo without dragging it.""",
  """settings.gestureActionNames.open""": """Open""",
  """settings.gestureActionNames.edit""": """Edit""",
  """settings.gestureActionNames.menu""": """Show actions""",
  """settings.gestureActionNames.select""": """Select""",
  """settings.gestureActionNames.none""": """Nothing""",
  """settings.mainButton""": """Main button""",
  """settings.mainButtonBody""":
      """The big button at the bottom of the screen.""",
  """settings.sideButton""": """Side button""",
  """settings.sideButtonBody""":
      """The small button above it, within thumb reach.""",
  """settings.navButtonNames.search""": """Search""",
  """settings.navButtonNames.none""": """Nothing""",
  """settings.navButtonNames.addNote""": """New note""",
  """settings.navButtonNames.addPhoto""": """Add photo""",
  """settings.interfaceBarcodeSection""": """Barcode scanning""",
  """settings.interfaceFiltersSection""": """Filters""",
  """settings.listFilters""": """Remember filters""",
  """settings.listFiltersBody""":
      """Whether checklists and inventories keep their own filters.""",
  """settings.listFiltersSeparate""":
      """Separate for checklists and inventories""",
  """settings.listFiltersSeparateHint""":
      """Each kind of list keeps the filters you pick on it.""",
  """settings.listFiltersShared""": """Shared by all lists""",
  """settings.listFiltersSharedHint""":
      """A filter you pick applies to every list.""",
  """settings.defaultItemTapAction""": """Default item tap action""",
  """settings.defaultItemTapActionBody""":
      """What happens when you tap an item row.""",
  """settings.itemTapActionNames.done""": """Mark as done""",
  """settings.itemTapActionNames.view""": """View""",
  """settings.itemTapActionNames.edit""": """Edit""",
  """settings.itemTapActionNames.none""": """None""",
  """settings.defaultItemLongPressAction""":
      """Default item long-press action""",
  """settings.defaultItemLongPressActionBody""":
      """What happens when you long-press an item row.""",
  """settings.itemLongPressActionHints.menu""":
      """Opens the item's actions. Hold and drag to reorder.""",
  """settings.itemLongPressActionHints.multiselect""":
      """Starts selecting items. Hold and drag to reorder.""",
  """settings.itemLongPressActionNames.menu""": """Show actions/Reorder""",
  """settings.itemLongPressActionNames.multiselect""":
      """Multi-select/Reorder""",
  """settings.itemLongPressActionNames.done""": """Mark as done""",
  """settings.itemLongPressActionNames.view""": """View""",
  """settings.itemLongPressActionNames.edit""": """Edit""",
  """settings.itemLongPressActionNames.none""": """None""",
  """settings.checkboxPosition""": """Checkbox position""",
  """settings.checkboxPositionBody""":
      """Which side of the row the checkbox appears on.""",
  """settings.checkboxPositionNames.start""": """Start""",
  """settings.checkboxPositionNames.end""": """End""",
  """settings.composeBarPosition""": """Add item bar position""",
  """settings.composeBarPositionBody""":
      """Which edge of the checklist the bar for adding items sits against.""",
  """settings.composeBarPositionNames.bottom""": """Bottom""",
  """settings.composeBarPositionNames.top""": """Top""",
  """settings.itemView""": """Item view""",
  """settings.itemViewBody""":
      """Show list items as rows, or as a grid of cards.""",
  """settings.itemViewNames.list""": """List""",
  """settings.itemViewNames.cards""": """Cards""",
  """settings.density""": """List density""",
  """settings.densityBody""":
      """How much space each item takes up in your lists.""",
  """settings.densityHints.normal""": """Roomy rows that are easy to tap.""",
  """settings.densityHints.dense""": """Tighter rows, so more fit on screen.""",
  """settings.densityHints.compact""":
      """The most rows on screen, with smaller tap targets.""",
  """settings.densityNames.normal""": """Normal""",
  """settings.densityNames.dense""": """Dense""",
  """settings.densityNames.compact""": """Extra dense""",
  """settings.swipeActions""": """Swipe actions""",
  """settings.swipeActionsBody""":
      """Swipe items either way to reveal quick actions. When off, actions move to a menu button on each item.""",
  """settings.swipeChecklistRight""": """Swipe right on a checklist item""",
  """settings.swipeChecklistLeft""": """Swipe left on a checklist item""",
  """settings.swipeInventoryRight""": """Swipe right on an inventory item""",
  """settings.swipeInventoryLeft""": """Swipe left on an inventory item""",
  """settings.swipeShoppingRight""": """Swipe right while shopping""",
  """settings.swipeSideBody""": """A full swipe runs it right away.""",
  """settings.swipeActionNames.done""": """Check""",
  """settings.swipeActionNames.renew""": """Renew""",
  """settings.swipeActionNames.view""": """View""",
  """settings.swipeActionNames.edit""": """Edit""",
  """settings.swipeActionNames.move""": """Move""",
  """settings.swipeActionNames.copy""": """Copy""",
  """settings.swipeActionNames.archive""": """Archive""",
  """settings.swipeActionNames.delete""": """Remove""",
  """settings.swipeActionNames.none""": """Nothing""",
  """settings.itemActions""": """Item actions""",
  """settings.itemActionsBody""":
      """Show quick actions when you point at an item. When off, actions move to a menu button on each item.""",
  """settings.listMenuStyle""": """List menu style""",
  """settings.listMenuStyleBody""":
      """How the list menu presents its actions: cards grouped by category, or one list with every action.""",
  """settings.listMenuStyleHints.grid""":
      """Actions grouped into cards by what they're for.""",
  """settings.listMenuStyleHints.list""":
      """Every action in one scrolling list.""",
  """settings.listMenuStyleNames.grid""": """Cards""",
  """settings.listMenuStyleNames.list""": """List""",
  """settings.truncateItemNames""": """Truncate long item names""",
  """settings.truncateItemNamesBody""":
      """Keep each item name on a single line, ending with an ellipsis. When off, long names wrap onto multiple lines.""",
  """settings.notesCheckedToBottom""": """Move checked items to the bottom""",
  """settings.notesCheckedToBottomBody""":
      """When you check an item in a note's checklist, move it below the unchecked items. Unchecking moves it back up.""",
  """settings.keepScreenOnWhileShopping""": """Keep screen on while shopping""",
  """settings.keepScreenOnWhileShoppingBody""":
      """Stop the screen from turning off by itself during a shopping trip. The power button still turns it off.""",
  """settings.itemDescription""": """Description on items""",
  """settings.itemDescriptionBody""":
      """Where an item's description is shown on its row. A description too long to fit ends with an ellipsis either way.""",
  """settings.itemDescriptionHints.off""":
      """A small icon shows an item has a description. Open the item to read it.""",
  """settings.itemDescriptionHints.line""":
      """The description shows under the item's name.""",
  """settings.itemDescriptionHints.chip""":
      """The description shows inside the note chip, among the item's details.""",
  """settings.itemDescriptionNames.off""": """Note icon only""",
  """settings.itemDescriptionNames.line""": """On its own line""",
  """settings.itemDescriptionNames.chip""": """In the note chip""",
  """settings.reuseExistingItems""": """Reuse existing items when adding""",
  """settings.reuseExistingItemsBody""":
      """When you try to add an item that already exists in the list, reuse that item.""",
  """settings.reuseExistingItemsHints.ask""":
      """Asks whether to reuse the item or add a new one.""",
  """settings.reuseExistingItemsHints.reuse""":
      """Reuses the item already in the list without asking.""",
  """settings.reuseExistingItemsHints.never""": """Always adds a new item.""",
  """settings.reuseExistingItemsNames.ask""": """Always ask""",
  """settings.reuseExistingItemsNames.reuse""": """Always reuse""",
  """settings.reuseExistingItemsNames.never""": """Never reuse""",
  """settings.suggestArchivedItems""": """Suggest archived items""",
  """settings.suggestArchivedItemsBody""":
      """When adding an item, also search archived items for reuse suggestions. Reusing an archived item unarchives it.""",
  """settings.smartItemInput""": """Smart input""",
  """settings.smartItemInputBody""":
      """Read amounts like "2 L milk" as you type, and suggest the category and amount used before.""",
  """settings.barcodeFillName""": """Fill in the name""",
  """settings.barcodeFillNameBody""":
      """Use the product name from a scanned barcode as the item name.""",
  """settings.barcodeFillCategory""": """Fill in the category""",
  """settings.barcodeFillCategoryBody""":
      """Pick the closest matching category for a scanned product.""",
  """settings.barcodeFillImage""": """Fill in the image""",
  """settings.barcodeFillImageBody""":
      """Attach the product photo from a scanned barcode to the item.""",
  """settings.navOrderTitle""": """Navigation order""",
  """settings.navOrderSubtitle""":
      """Reorder the bottom navigation tabs. The first item is opened on app start.""",
  """settings.navOrderBody""":
      """Drag to reorder the tabs. The first visible section opens when the app starts. Turn off any section you don't use to hide its tab — at least one must stay on.""",
  """settings.navOrderDefaultHint""": """Opens on app start""",
  """settings.navOrderReset""": """Reset""",
  """settings.visibleChipsTitle""": """Item details""",
  """settings.visibleChipsSubtitle""":
      """Choose which details show on each item.""",
  """settings.visibleChipsBody""":
      """Turn off any detail you don't want shown as a chip on item rows.""",
  """settings.visibleChipsReset""": """Reset""",
  """settings.chipNames.category""": """Category""",
  """settings.chipNames.store""": """Store""",
  """settings.chipNames.label""": """Label""",
  """settings.chipNames.quantity""": """Quantity""",
  """settings.chipNames.price""": """Price""",
  """settings.chipNames.note""": """Description""",
  """settings.chipNames.oneTime""": """One-time""",
  """settings.chipNames.recurring""": """Recurring""",
  """settings.chipNames.list""": """List""",
  """settings.language""": """Language""",
  """settings.systemLanguage""": """System default""",
  """settings.theme""": """Theme""",
  """settings.themeNames.system""": """System default""",
  """settings.themeNames.light""": """Light""",
  """settings.themeNames.dark""": """Dark""",
  """settings.useServerThemeColor""": """Use Nextcloud theme color""",
  """settings.useServerThemeColorBody""":
      """Tint the app with your Nextcloud user's theme color. Turn off to use the app's own colors.""",
  """settings.syncLastHouse""": """Sync open house""",
  """settings.syncLastHouseBody""":
      """Open the house you last used on any device, and let the web app and your other devices follow this one. Turn off to keep a house of your own here.""",
  """settings.notificationsSection""": """Notifications""",
  """settings.notificationsSectionBody""":
      """Alerts and how often to check for activity""",
  """settings.enableNotifications""": """Enable notifications""",
  """settings.enableNotificationsBody""":
      """Show alerts when household members add or update content.""",
  """settings.pollInterval""": """Check for new activity""",
  """settings.pollInterval15m""": """Every 15 minutes""",
  """settings.pollInterval30m""": """Every 30 minutes""",
  """settings.pollInterval1h""": """Every hour""",
  """settings.pollInterval2h""": """Every 2 hours""",
  """settings.pollInterval6h""": """Every 6 hours""",
  """settings.permissionDenied""":
      """Notification permission was denied. Enable it in system settings.""",
  """settings.delivery""": """Delivery""",
  """settings.deliveryPolling""": """Scheduled checks""",
  """settings.deliveryUnifiedPush""": """UnifiedPush""",
  """settings.deliveryPollingBody""":
      """Pantry checks your server for new activity on a schedule.""",
  """settings.deliveryNoDistributor""":
      """No UnifiedPush distributor is available. Pantry checks on a schedule until one is set up.""",
  """settings.deliveryServerUnsupported""":
      """Your server doesn't accept web push. Pantry checks on a schedule instead.""",
  """settings.deliveryFailed""":
      """Couldn't subscribe to push notifications. Pantry checks on a schedule instead.""",
  """settings.noDistributorTitle""": """Install a distributor""",
  """settings.noDistributorBody""":
      """UnifiedPush delivers notifications through a separate distributor app, such as ntfy, NextPush or Sunup. Install one, then choose UnifiedPush again.""",
  """settings.chooseDistributor""": """Choose a distributor""",
  """settings.learnMore""": """Learn more""",
  """settings.serverNoWebPush""":
      """Your server doesn't accept web push. It needs Nextcloud 34 or later, with web push allowed under Administration settings → Notifications.""",
  """settings.deliveryEnabled""": """Instant notifications are on.""",
  """settings.pushSetup""": """Setting up UnifiedPush""",
  """settings.pushSetupSubtitle""": """What instant notifications need""",
  """settings.pushSetupStep1""":
      """Install a UnifiedPush distributor app, such as ntfy, NextPush or Sunup.""",
  """settings.pushSetupStep2""":
      """Your server needs Nextcloud 34 or later, with web push allowed by an administrator under Administration settings → Notifications.""",
  """settings.pushSetupStep3""":
      """Choose UnifiedPush under Delivery, then pick your distributor.""",
  """settings.pushSetupNote""":
      """Pantry keeps checking on a schedule until your server confirms the subscription.""",
  """settings.refreshSection""": """Auto-refresh""",
  """settings.refreshSectionBody""":
      """How often each screen checks the server for changes while you're viewing it. You can always pull down to refresh manually.""",
  """settings.refreshSectionSubtitle""":
      """How often each screen checks for changes""",
  """settings.checklistRefresh""": """Checklists""",
  """settings.notesRefresh""": """Notes""",
  """settings.photosRefresh""": """Photos""",
  """settings.shoppingRefresh""": """Shopping mode""",
  """settings.refreshOff""": """Off""",
  """settings.refreshInherit""": """Same as checklists""",
  """settings.refresh15s""": """Every 15 seconds""",
  """settings.refresh30s""": """Every 30 seconds""",
  """settings.refresh1m""": """Every minute""",
  """settings.refresh2m""": """Every 2 minutes""",
  """settings.refresh5m""": """Every 5 minutes""",
  """settings.watchSection""": """Watch""",
  """settings.watchSubtitle""": """Pair a Wear OS watch and sign it in""",
  """settings.diagnostics.title""": """Diagnostic logs""",
  """settings.diagnostics.subtitle""":
      """View and share an anonymized log for bug reports""",
  """settings.diagnostics.body""":
      """Pantry keeps a short log of its requests, syncing and errors on this device. Server addresses, usernames, passwords and tokens are masked, and what's in your lists, items and notes is never recorded. Share it when you report a problem.""",
  """settings.diagnostics.thisDevice""": """This device""",
  """settings.diagnostics.watch""": """Watch""",
  """settings.diagnostics.problemsOnly""": """Problems only""",
  """settings.diagnostics.empty""": """Nothing logged yet""",
  """settings.diagnostics.copied""": """Log copied""",
  """settings.diagnostics.share""": """Share""",
  """settings.diagnostics.shareFailed""": """Couldn't share the log""",
  """settings.diagnostics.clearTitle""": """Clear the log?""",
  """settings.diagnostics.clearBody""":
      """This deletes everything logged on this device so far.""",
  """settings.diagnostics.watchLoading""": """Asking your watch…""",
  """settings.diagnostics.watchUnavailable""":
      """Couldn't reach your watch. Open Pantry on the watch and try again.""",
  """notifications.title""": """Notifications""",
  """notifications.empty""": """No new notifications.""",
  """notifications.failedToLoad""": """Failed to load notifications.""",
  """notifications.dismissAll""": """Dismiss all""",
  """notifications.justNow""": """just now""",
  """notifications.dismissed""": """Notification dismissed""",
  """categories.manageTitle""": """Manage categories""",
  """categories.noCategories""": """No categories yet.""",
  """categories.editTitle""": """Edit category""",
  """categories.addTitle""": """New category""",
  """categories.name""": """Name""",
  """categories.icon""": """Icon""",
  """categories.color""": """Color""",
  """categories.saveFailed""": """Failed to save category.""",
  """categories.deleteFailed""": """Failed to delete category.""",
  """categories.deleteConfirm""": """Delete this category?""",
  """categories.deleteConfirmBody""":
      """Items currently in this category will be uncategorized. This cannot be undone.""",
  """categories.list""": """List""",
  """categories.globalList""": """All lists (global)""",
  """categories.nameTaken""": """A category with this name already exists""",
  """categories.sort.nameAZ""": """Name A–Z""",
  """categories.sort.nameZA""": """Name Z–A""",
  """categories.sort.custom""": """Custom""",
  """categories.storeOrder.title""": """Aisle order""",
  """categories.storeOrder.hint""":
      """Arrange the categories in the order you walk this store. Shopping mode follows this order while you're there.""",
  """categories.storeOrder.store""": """Store""",
  """categories.storeOrder.noStores""":
      """No stores yet. Add a store to give it an order of its own.""",
  """categories.storeOrder.dragHandle""": """Drag to reorder""",
  """categories.storeOrder.useSharedOrder""": """Use the shared order""",
  """categories.storeOrder.loadFailed""":
      """Couldn't load the order for this store.""",
  """customFields.manageTitle""": """Custom fields""",
  """customFields.empty""":
      """No custom fields yet. Add one to attach extra info to items.""",
  """customFields.addField""": """Add field""",
  """customFields.addTitle""": """New field""",
  """customFields.editTitle""": """Edit field""",
  """customFields.allLists""": """All lists""",
  """customFields.deleteTitle""": """Delete field""",
  """customFields.deleteConfirm""":
      """Delete this field? Values already set on items are kept but hidden.""",
  """customFields.optionDeleteFailed""": """Failed to remove option.""",
  """customFields.types.text""": """Text""",
  """customFields.types.number""": """Number""",
  """customFields.types.checkbox""": """Checkbox""",
  """customFields.types.date""": """Date""",
  """customFields.types.select""": """Select""",
  """customFields.name""": """Name""",
  """customFields.namePlaceholder""": """e.g. Expiry, Aisle""",
  """customFields.type""": """Type""",
  """customFields.typeLocked""":
      """The type can't be changed after the field is created.""",
  """customFields.scope""": """Scope""",
  """customFields.hint""": """Hint text""",
  """customFields.hintPlaceholder""": """Shown as the value's placeholder""",
  """customFields.multiline""": """Multi-line text area""",
  """customFields.options""": """Options""",
  """customFields.optionPlaceholder""": """Option label""",
  """customFields.addOption""": """Add option""",
  """customFields.removeOption""": """Remove option""",
  """customFields.entryMode""": """Date entry""",
  """customFields.dateAbsolute""": """Absolute""",
  """customFields.dateRelative""": """Relative""",
  """customFields.defaultOffset""": """Default offset (days)""",
  """customFields.defaultOffsetPlaceholder""": """e.g. 7""",
  """customFields.notifyDefault""": """Remind by default""",
  """customFields.leadTime""": """Remind""",
  """customFields.leadOnDay""": """On the day""",
  """customFields.leadDay1""": """1 day before""",
  """customFields.leadDay2""": """2 days before""",
  """customFields.leadDay3""": """3 days before""",
  """customFields.leadWeek1""": """1 week before""",
  """customFields.overridePolicy""": """Reminder override""",
  """customFields.overrideFieldOnly""": """Same reminder for every item""",
  """customFields.overrideItem""": """Each item sets its own reminder""",
  """customFields.stopWhenDone""": """Stop reminding once the item is done""",
  """customFields.defaultValue""": """Default value""",
  """customFields.defaultChecked""": """On by default""",
  """customFields.noDefault""": """No default""",
  """customFields.noValue""": """No value""",
  """customFields.daysFromToday""": """Days from today""",
  """customFields.reanchor""": """Re-anchor date""",
  """customFields.remindMe""": """Remind me""",
  """customFields.customReminder""": """Custom reminder for this item""",
  """customFields.useFieldDefault""": """Use field default""",
  """customFields.done""": """Done""",
  """customFields.remapTitle""": """Option in use""",
  """customFields.remapClear""": """Clear it from those items""",
  """stores.manageTitle""": """Manage stores""",
  """stores.noStores""": """No stores yet.""",
  """stores.itemStoresTitle""": """Stores""",
  """stores.editTitle""": """Edit store""",
  """stores.addTitle""": """New store""",
  """stores.name""": """Name""",
  """stores.icon""": """Icon""",
  """stores.color""": """Color""",
  """stores.saveFailed""": """Failed to save store.""",
  """stores.deleteFailed""": """Failed to delete store.""",
  """stores.deleteConfirm""": """Delete this store?""",
  """stores.deleteConfirmBody""":
      """This store will be removed from all items. This cannot be undone.""",
  """stores.brand""": """Brand/chain""",
  """stores.brandHint""": """e.g. Walmart, IKEA""",
  """stores.location""": """Location""",
  """stores.locationHint""": """e.g. 12 Main Street""",
  """stores.openingHours""": """Opening hours""",
  """stores.aisleOrder""": """Aisle order""",
  """stores.aisleOrderBody""": """The order you walk this store's aisles in""",
  """stores.addOpeningHours""": """Add opening hours""",
  """stores.openingHoursStart""": """Start""",
  """stores.openingHoursEnd""": """End""",
  """stores.openingHoursAdd""": """Add""",
  """stores.contact""": """Contact""",
  """stores.contactHint""": """e.g. phone, website, social media""",
  """stores.responsible""": """Responsible""",
  """stores.responsibleHint""": """e.g. store manager""",
  """stores.notes""": """Notes""",
  """stores.notesHint""": """Anything else worth remembering""",
  """stores.noDetails""": """No details added yet.""",
  """stores.editAction""": """Edit""",
  """stores.sort.nameAZ""": """Name A–Z""",
  """stores.sort.nameZA""": """Name Z–A""",
  """stores.sort.custom""": """Custom""",
  """labels.manageTitle""": """Manage labels""",
  """labels.noLabels""": """No labels yet.""",
  """labels.editTitle""": """Edit label""",
  """labels.addTitle""": """New label""",
  """labels.name""": """Name""",
  """labels.icon""": """Icon""",
  """labels.color""": """Color""",
  """labels.saveFailed""": """Failed to save label.""",
  """labels.deleteFailed""": """Failed to delete label.""",
  """labels.deleteConfirm""": """Delete this label?""",
  """labels.deleteConfirmBody""":
      """This label will be removed from all items. This cannot be undone.""",
  """labels.list""": """List""",
  """labels.globalList""": """All lists (global)""",
  """labels.sort.nameAZ""": """Name A–Z""",
  """labels.sort.nameZA""": """Name Z–A""",
  """labels.sort.custom""": """Custom""",
  """checklists.categories""": """Categories""",
  """checklists.noChecklists""": """No checklists yet.""",
  """checklists.noItems""": """No items in this list.""",
  """checklists.noSearchResults""": """No items match your search.""",
  """checklists.searchHint""": """Type to filter...""",
  """checklists.search.clear""": """Clear search""",
  """checklists.search.options""": """Search options""",
  """checklists.search.includeArchived""": """Include archived""",
  """checklists.search.allLists""": """Search all lists""",
  """checklists.search.allInventories""": """Search all inventories""",
  """checklists.search.archived""": """Archived""",
  """checklists.search.operators.category""": """cat""",
  """checklists.search.operators.label""": """label""",
  """checklists.search.operators.store""": """store""",
  """checklists.search.operators.list""": """list""",
  """checklists.search.operators.isKeyword""": """is""",
  """checklists.search.operators.archived""": """archived""",
  """checklists.search.operators.yes""": """yes""",
  """checklists.search.operators.no""": """no""",
  """checklists.barcode.scan""": """Scan barcode""",
  """checklists.barcode.scanTitle""": """Scan barcode""",
  """checklists.barcode.scanInstructions""":
      """Point your camera at a product barcode""",
  """checklists.barcode.torch""": """Toggle flash""",
  """checklists.barcode.enterManually""": """Enter manually""",
  """checklists.barcode.manualTitle""": """Enter barcode""",
  """checklists.barcode.manualHint""": """Barcode number""",
  """checklists.barcode.invalidBarcode""":
      """That doesn't look like a valid barcode""",
  """checklists.barcode.notFound""":
      """Couldn't find product info for that barcode""",
  """checklists.allCategories""": """All""",
  """checklists.allListsChip""": """All""",
  """checklists.filterByList""": """Filter by list""",
  """checklists.filterByCategory""": """Filter by category""",
  """checklists.filters.clear""": """Clear filters""",
  """checklists.filters.lists""": """Lists""",
  """checklists.filters.categories""": """Categories""",
  """checklists.filters.stores""": """Stores""",
  """checklists.filters.labels""": """Labels""",
  """checklists.filters.allLists""": """All lists""",
  """checklists.filters.allCategories""": """All categories""",
  """checklists.filters.allStores""": """All stores""",
  """checklists.filters.allLabels""": """All labels""",
  """checklists.filters.noCategory""": """No category""",
  """checklists.filters.noStores""": """No stores""",
  """checklists.filters.noLabels""": """No label""",
  """checklists.filters.price""": """Price""",
  """checklists.filters.anyCurrency""": """Any currency""",
  """checklists.failedToLoad""": """Failed to load checklists.""",
  """checklists.failedToLoadItems""": """Failed to load items.""",
  """checklists.editItem""": """Edit item""",
  """checklists.removeItem""": """Remove item""",
  """checklists.moveItem""": """Move to list""",
  """checklists.moveFailed""": """Failed to move item.""",
  """checklists.copyItem""": """Copy to list""",
  """checklists.copyFailed""": """Failed to copy item.""",
  """checklists.itemCopied""": """Item copied""",
  """checklists.itemMarkedDone""": """Item marked as done""",
  """checklists.itemRemoved""": """Item removed""",
  """checklists.undo""": """Undo""",
  """checklists.selectItems""": """Select items""",
  """checklists.tasksSync.menuAction""": """Sync with Tasks …""",
  """checklists.tasksSync.title""": """Sync with Tasks""",
  """checklists.tasksSync.hint""":
      """Items on this list show up in Nextcloud Tasks and any to-do app connected to your account. Only you see them; other members can turn this on for themselves.""",
  """checklists.tasksSync.taskListGone""":
      """The task list this list synced into is gone or can no longer be changed. Pick another one.""",
  """checklists.tasksSync.taskList""": """Task list""",
  """checklists.tasksSync.newTaskList""": """New task list""",
  """checklists.tasksSync.newName""": """Name of the new task list""",
  """checklists.tasksSync.scope""": """Items to sync""",
  """checklists.tasksSync.scopeAll""": """All items""",
  """checklists.tasksSync.scopeScheduled""": """Only scheduled items""",
  """checklists.tasksSync.turnOn""": """Turn on""",
  """checklists.tasksSync.save""": """Save""",
  """checklists.tasksSync.cancel""": """Cancel""",
  """checklists.tasksSync.turnOff""": """Turn off""",
  """checklists.tasksSync.back""": """Back""",
  """checklists.tasksSync.offQuestion""":
      """What should happen to the synced tasks?""",
  """checklists.tasksSync.removeTasks""": """Remove the synced tasks""",
  """checklists.tasksSync.keepTasks""": """Keep them as normal tasks""",
  """checklists.tasksSync.removeTasksHint""":
      """The tasks are removed from Tasks. A task list Pantry created is removed too once it is empty.""",
  """checklists.tasksSync.keepTasksHint""":
      """The tasks stay in Tasks as your own. Changes in Pantry no longer reach them, and changes to them no longer reach Pantry.""",
  """checklists.tasksSync.turnedOn""": """Tasks sync is on""",
  """checklists.tasksSync.turnedOff""": """Tasks sync is off""",
  """checklists.tasksSync.loadFailed""": """Couldn't load your task lists.""",
  """checklists.tasksSync.saveFailed""": """Couldn't update Tasks sync.""",
  """checklists.tasksSync.syncToTasks""": """Sync to Tasks""",
  """checklists.tasksSync.swipeSyncToTasks""": """To Tasks""",
  """checklists.tasksSync.relinkFailed""":
      """Couldn't sync the item to Tasks.""",
  """checklists.menu.sortAndView""": """Sort & view""",
  """checklists.menu.moreDisplaySettings""": """More display settings…""",
  """checklists.menu.manage""": """Manage""",
  """checklists.menu.list""": """List""",
  """checklists.menu.shopping""": """Shopping""",
  """checklists.menu.developer""": """Developer""",
  """checklists.batch.moveTitle""": """Move items to""",
  """checklists.batch.copyTitle""": """Copy items to""",
  """checklists.batch.categoryTitle""": """Set category""",
  """checklists.batch.storesTitle""": """Set stores""",
  """checklists.batch.labelsTitle""": """Set labels""",
  """checklists.batch.clearCategory""": """No category""",
  """checklists.batch.noSharedCategories""":
      """The selected items are on different lists, which share no categories.""",
  """checklists.batch.noSharedLabels""":
      """The selected items are on different lists, which share no labels.""",
  """checklists.batch.move""": """Move""",
  """checklists.batch.copy""": """Copy""",
  """checklists.batch.category""": """Category""",
  """checklists.batch.stores""": """Stores""",
  """checklists.batch.labels""": """Labels""",
  """checklists.batch.delete""": """Delete""",
  """checklists.batch.archive""": """Archive""",
  """checklists.batch.unarchive""": """Unarchive""",
  """checklists.batch.deleteConfirmTitle""": """Delete items?""",
  """checklists.batch.failed""": """Something went wrong. Please try again.""",
  """checklists.viewTrash""": """View trash""",
  """checklists.exitTrash""": """Exit trash""",
  """checklists.showAddedBy""": """Show who added each item""",
  """checklists.showProgressHero""": """Show progress card on this list""",
  """checklists.trashTitle""": """Trash""",
  """checklists.noTrashedItems""": """Trash is empty.""",
  """checklists.emptyTrash""": """Empty trash""",
  """checklists.emptyTrashConfirm""": """Empty the trash?""",
  """checklists.emptyTrashConfirmBody""":
      """All items in the trash will be permanently deleted. This cannot be undone.""",
  """checklists.emptyTrashFailed""": """Failed to empty trash.""",
  """checklists.restoreItem""": """Restore""",
  """checklists.permanentlyDeleteItem""": """Delete""",
  """checklists.permanentlyDeleteConfirm""":
      """Permanently delete this item?""",
  """checklists.permanentlyDeleteConfirmBody""": """This cannot be undone.""",
  """checklists.restoreFailed""": """Failed to restore item.""",
  """checklists.permanentlyDeleteFailed""": """Failed to delete item.""",
  """checklists.itemRestored""": """Item restored""",
  """checklists.viewArchive""": """View archive""",
  """checklists.exitArchive""": """Exit archive""",
  """checklists.archiveTitle""": """Archive""",
  """checklists.noCategory""": """No category""",
  """checklists.noStore""": """No store""",
  """checklists.noArchivedItems""": """Archive is empty.""",
  """checklists.archiveItem""": """Archive""",
  """checklists.unarchiveItem""": """Unarchive""",
  """checklists.archiveFailed""": """Failed to archive item.""",
  """checklists.unarchiveFailed""": """Failed to unarchive item.""",
  """checklists.itemArchived""": """Item archived""",
  """checklists.itemUnarchived""": """Item unarchived""",
  """checklists.failedToLoadArchive""": """Failed to load archive.""",
  """checklists.viewListsTrash""": """Deleted lists""",
  """checklists.listsTrashTitle""": """Deleted lists""",
  """checklists.failedToLoadTrash""": """Failed to load trash.""",
  """checklists.listTrashEmpty""": """No deleted lists.""",
  """checklists.copyLink""": """Copy link""",
  """checklists.addToHomeScreen""": """Add to Home screen""",
  """checklists.addToHomeScreenFailed""": """Couldn't add the shortcut.""",
  """checklists.removeList""": """Remove list""",
  """checklists.editList""": """Edit list""",
  """checklists.editListTitle""": """Edit list""",
  """checklists.saveListButton""": """Save changes""",
  """checklists.updateListFailed""": """Failed to update list.""",
  """checklists.removeListConfirm""": """Remove list?""",
  """checklists.removeListFailed""": """Failed to remove list.""",
  """checklists.restoreList""": """Restore list""",
  """checklists.permanentlyDeleteList""": """Delete forever""",
  """checklists.listRemoved""": """List removed""",
  """checklists.archivedLists""": """Archived checklists""",
  """checklists.archivedListsTitle""": """Archived checklists""",
  """checklists.archivedListsEmpty""":
      """Archived checklists will appear here.""",
  """checklists.failedToLoadArchivedLists""":
      """Failed to load archived checklists.""",
  """checklists.archiveList""": """Archive""",
  """checklists.unarchiveList""": """Unarchive""",
  """checklists.listArchived""": """Checklist archived""",
  """checklists.archiveListFailed""": """Failed to archive checklist.""",
  """checklists.unarchiveListFailed""": """Failed to unarchive checklist.""",
  """checklists.duplicateList""": """Duplicate""",
  """checklists.duplicateListTitle""": """Duplicate list""",
  """checklists.duplicateListResetDone""": """Set all items to undone""",
  """checklists.duplicateListFailed""": """Failed to duplicate checklist.""",
  """checklists.createList""": """New list""",
  """checklists.listName""": """List name""",
  """checklists.listDescription""": """Description (optional)""",
  """checklists.listIcon""": """Icon""",
  """checklists.createListFailed""": """Failed to create list.""",
  """checklists.viewItem.quantity""": """Quantity:""",
  """checklists.viewItem.category""": """Category:""",
  """checklists.viewItem.recurrence""": """Recurrence:""",
  """checklists.viewItem.nextDue""": """Next due:""",
  """checklists.viewItem.nextDueFromCompletion""":
      """Next due (from completion):""",
  """checklists.viewItem.overdue""": """Overdue""",
  """checklists.viewItem.quantityLabel""": """Quantity""",
  """checklists.viewItem.typeLabel""": """Recurrence""",
  """checklists.viewItem.priceLabel""": """Price""",
  """checklists.viewItem.barcodeLabel""": """Barcode""",
  """checklists.viewItem.descriptionLabel""": """Description""",
  """checklists.viewItem.noDescription""": """No description added.""",
  """checklists.viewItem.relJustNow""": """just now""",
  """checklists.viewItem.relToday""": """today""",
  """checklists.viewItem.relYesterday""": """yesterday""",
  """checklists.itemForm.addTitle""": """Add item""",
  """checklists.itemForm.addDetails""": """Add details""",
  """checklists.itemForm.editTitle""": """Edit item""",
  """checklists.itemForm.name""": """Item name""",
  """checklists.itemForm.description""": """Description""",
  """checklists.itemForm.quantity""": """Quantity""",
  """checklists.itemForm.category""": """Category""",
  """checklists.itemForm.noCategory""": """None""",
  """checklists.itemForm.noCategories""": """No categories available.""",
  """checklists.itemForm.createCategory""": """New category""",
  """checklists.itemForm.categoryName""": """Name""",
  """checklists.itemForm.categoryIcon""": """Icon""",
  """checklists.itemForm.categoryColor""": """Color""",
  """checklists.itemForm.categoryCreated""": """Category created.""",
  """checklists.itemForm.categoryCreateFailed""":
      """Failed to create category.""",
  """checklists.itemForm.stores""": """Stores""",
  """checklists.itemForm.noStores""": """None""",
  """checklists.itemForm.createStore""": """New store""",
  """checklists.itemForm.storesChange""": """Change""",
  """checklists.itemForm.storesPick""": """Pick some""",
  """checklists.itemForm.labels""": """Labels""",
  """checklists.itemForm.noLabels""": """None""",
  """checklists.itemForm.createLabel""": """New label""",
  """checklists.itemForm.labelsChange""": """Change""",
  """checklists.itemForm.labelsPick""": """Pick some""",
  """checklists.itemForm.repeat""": """Repeat""",
  """checklists.itemForm.once""": """Once""",
  """checklists.itemForm.onceDescription""":
      """Delete this item once it is marked as done.""",
  """checklists.itemForm.image""": """Image""",
  """checklists.itemForm.barcode""": """Barcode""",
  """checklists.itemForm.barcodeHint""": """e.g. 0062338016108""",
  """checklists.itemForm.addImage""": """Add image""",
  """checklists.itemForm.takePhoto""": """Take photo""",
  """checklists.itemForm.fromDevice""": """From device""",
  """checklists.itemForm.fromComputer""": """From computer""",
  """checklists.itemForm.fromNextcloud""": """From Nextcloud""",
  """checklists.itemForm.replaceImage""": """Replace""",
  """checklists.itemForm.removeImage""": """Remove""",
  """checklists.itemForm.imageQueuedOffline""":
      """No connection — the image will be attached once you are back online.""",
  """checklists.itemForm.saveFailed""": """Failed to save item.""",
  """checklists.itemForm.deleteFailed""": """Failed to delete item.""",
  """checklists.itemForm.deleteConfirm""": """Delete this item?""",
  """checklists.itemForm.save""": """Save changes""",
  """checklists.itemForm.descHint""": """Add a description (optional)""",
  """checklists.itemForm.categoryChange""": """Change""",
  """checklists.itemForm.categoryPick""": """Pick one""",
  """checklists.itemForm.untitledItem""": """Untitled item""",
  """checklists.itemForm.typeStaple""": """Staple item""",
  """checklists.itemForm.typeOnce""": """One-time item""",
  """checklists.itemForm.typeRecurring""": """Recurring""",
  """checklists.sort.newestFirst""": """Newest first""",
  """checklists.sort.oldestFirst""": """Oldest first""",
  """checklists.sort.nameAZ""": """Name A–Z""",
  """checklists.sort.nameZA""": """Name Z–A""",
  """checklists.sort.category""": """By category""",
  """checklists.sort.store""": """By store""",
  """checklists.sort.custom""": """Custom""",
  """checklists.allDone""": """All done 🎉""",
  """checklists.hideProgressHero""": """Hide progress card""",
  """checklists.sortTooltip""": """Sort""",
  """checklists.estimatedTotal""": """Estimated total:""",
  """checklists.uncheckAll""": """Uncheck all""",
  """checklists.uncheckAllConfirm""": """Uncheck all items?""",
  """checklists.uncheckAllConfirmBody""":
      """Every checked item in this list will be returned to the active list.""",
  """checklists.removeAll""": """Remove all""",
  """checklists.removeAllConfirm""": """Remove all done items?""",
  """checklists.removeAllConfirmBody""":
      """Every checked item in this list will be moved to the trash. You can restore them afterwards.""",
  """checklists.archiveAll""": """Archive all""",
  """checklists.archiveAllConfirm""": """Archive all done items?""",
  """checklists.archiveAllConfirmBody""":
      """Every checked item in this list will be moved to the archive. You can unarchive them afterwards.""",
  """checklists.resetOrder.menuLabel""": """Reset custom order…""",
  """checklists.resetOrder.pickTitle""": """Reset custom order to…""",
  """checklists.resetOrder.confirmTitle""": """Reset custom order?""",
  """checklists.resetOrder.confirmBody""":
      """This overwrites the current custom order for this list. You can rearrange items afterwards.""",
  """checklists.resetOrder.action""": """Reset order""",
  """checklists.resetOrder.success""": """Custom order reset""",
  """checklists.resetOrder.basisDateAdded""": """Date added""",
  """checklists.resetOrder.basisNameAsc""": """Name A–Z""",
  """checklists.resetOrder.basisNameDesc""": """Name Z–A""",
  """checklists.addFirstItem""": """Add your first item…""",
  """checklists.noItemsTitle""": """Nothing on this list yet""",
  """checklists.noItemsBody""":
      """Add your first item with the bar below — set a category, quantity or schedule with the chips.""",
  """checklists.noListsTitle""": """No checklists yet""",
  """checklists.noListsBody""":
      """Create your first list to start tracking groceries, errands, tasks, or anything your household needs to keep on top of.""",
  """checklists.createFirstList""": """Create your first list""",
  """checklists.yourChecklists""": """Your checklists""",
  """checklists.allDoneSummary""": """All done · 0 left""",
  """checklists.newChecklist""": """New checklist""",
  """checklists.createListButton""": """Create list""",
  """checklists.view""": """View""",
  """checklists.swipeView""": """View""",
  """checklists.swipeEdit""": """Edit""",
  """checklists.swipeMove""": """Move""",
  """checklists.swipeCopy""": """Copy""",
  """checklists.swipeDelete""": """Remove""",
  """checklists.swipeArchive""": """Archive""",
  """checklists.swipeCheck""": """Check""",
  """checklists.swipeUncheck""": """Uncheck""",
  """checklists.progressHeroHidden""": """Progress card hidden""",
  """checklists.moreActions""": """More actions""",
  """checklists.listColor""": """Color""",
  """checklists.listRecurrence.label""": """Default recurrence""",
  """checklists.listRecurrence.remember""": """Remember last""",
  """checklists.listRecurrence.rememberHint""":
      """New items start with the same recurrence as the last item added to this list.""",
  """checklists.listRecurrence.none""": """None""",
  """checklists.listRecurrence.noneHint""":
      """New items stay on the list after they are marked done.""",
  """checklists.listRecurrence.once""": """One-time""",
  """checklists.listRecurrence.onceHint""":
      """New items are removed from the list once marked done.""",
  """checklists.listRecurrence.recurring""": """Recurring""",
  """checklists.listRecurrence.recurringHint""":
      """New items come back on the schedule below.""",
  """checklists.listSettingsTitle""": """List settings""",
  """checklists.listSettingsBody""":
      """This list's own settings and the values new items start with""",
  """checklists.privacy.label""": """Private""",
  """checklists.privacy.hint""":
      """Only you and the people you share it with can see it. House admins can't see it either.""",
  """checklists.privacy.takeoverHint""":
      """The list becomes yours. Everyone else loses access unless you share it with them.""",
  """checklists.privacy.badge""":
      """Private: only its owner and the people they share it with can see it""",
  """checklists.privacy.giveTo""": """Give to""",
  """checklists.privacy.giveToPlaceholder""": """Choose a member""",
  """checklists.privacy.giveToPrivateHint""":
      """They become the owner. You lose access unless they share it with you.""",
  """checklists.privacy.giveToHouseHint""":
      """The list becomes private to them. Everyone else, you included, loses access unless they share it.""",
  """checklists.privacy.keepOwner""": """Don't give it away""",
  """checklists.privacy.changeFailed""":
      """Couldn't change who can see this list""",
  """checklists.privacy.giveFailed""": """Couldn't give this list away""",
  """checklists.itemDefaults.title""": """Item defaults""",
  """checklists.itemDefaults.intro""":
      """New items on this list start with these values.""",
  """checklists.itemDefaults.readOnly""":
      """Only people who can edit this list can change its item defaults.""",
  """checklists.itemDefaults.edit""": """Edit item defaults""",
  """checklists.itemDefaults.modeNone""": """Not set""",
  """checklists.itemDefaults.modeFixed""": """Fixed""",
  """checklists.itemDefaults.modeRemember""": """Remember last""",
  """checklists.itemDefaults.modeFieldDefault""": """Field default""",
  """checklists.itemDefaults.noneHint""":
      """New items start without a value.""",
  """checklists.itemDefaults.fixedHint""":
      """New items always start with the value below.""",
  """checklists.itemDefaults.rememberHint""":
      """New items start with the value of the last item added to this list.""",
  """checklists.itemDefaults.inheritEmpty""":
      """Uses the field default, which is empty.""",
  """checklists.itemDefaults.checked""": """Checked""",
  """checklists.itemTypes.label""": """Recurrence""",
  """checklists.itemTypes.staple""": """Staple""",
  """checklists.itemTypes.stapleBody""":
      """Stays on the list after you complete it""",
  """checklists.itemTypes.onceTime""": """One-time""",
  """checklists.itemTypes.onceTimeBody""": """Removed once you complete it""",
  """checklists.itemTypes.recurring""": """Recurring""",
  """checklists.itemTypes.recurringBody""": """Comes back on a schedule""",
  """checklists.itemTypes.weekly""": """Weekly""",
  """checklists.compose.expand""": """Open the full form""",
  """checklists.compose.chipCategory""": """Category""",
  """checklists.compose.chipStore""": """Stores""",
  """checklists.compose.chipLabel""": """Labels""",
  """checklists.compose.chipQuantity""": """Quantity""",
  """checklists.compose.chipType""": """Recurrence""",
  """checklists.compose.chipImage""": """Image""",
  """checklists.compose.chipDescription""": """Description""",
  """checklists.compose.descHint""": """Notes, instructions, links…""",
  """checklists.compose.qtyHint""": """e.g. 2 L, 500 g""",
  """checklists.compose.qtyStepperHelp""":
      """＋ / − change the number and keep the unit.""",
  """checklists.compose.none""": """None""",
  """checklists.compose.every""": """Every""",
  """checklists.compose.week""": """week""",
  """checklists.compose.weeks""": """weeks""",
  """checklists.compose.chipTargetList""": """List""",
  """checklists.compose.pickTargetList""": """Pick a list""",
  """checklists.compose.multiple""": """Multiple""",
  """checklists.compose.multipleHint""": """Separate items by new lines""",
  """checklists.compose.suggested""": """Suggested""",
  """checklists.compose.dropSuggestion""": """Remove suggestion""",
  """checklists.price.label""": """Price""",
  """checklists.price.set""": """Set""",
  """checklists.price.range""": """Range""",
  """checklists.price.amount""": """Amount""",
  """checklists.price.min""": """Min""",
  """checklists.price.max""": """Max""",
  """checklists.price.currency""": """Currency""",
  """checklists.price.clear""": """Clear price""",
  """checklists.price.anyStore""": """Any store""",
  """checklists.price.store""": """Store""",
  """checklists.price.addPrice""": """Add price""",
  """checklists.price.removePrice""": """Remove price""",
  """checklists.reuse.dialogTitle""": """Item already exists""",
  """checklists.reuse.reuseExisting""": """Reuse existing""",
  """checklists.reuse.addAnyway""": """Add anyway""",
  """checklists.reuse.suggestionsHeader""": """Already on this list""",
  """checklists.reuse.archivedBadge""": """Archived""",
  """checklists.allLists""": """All lists""",
  """checklists.allListsSubtitle""": """Items from every list""",
  """checklists.addToAnyList""": """Add an item…""",
  """checklists.pickListTitle""": """Add to which list?""",
  """checklists.markdown.uncategorized""": """Uncategorized""",
  """checklists.markdown.exportTitle""": """Export to Markdown""",
  """checklists.markdown.importTitle""": """Import from Markdown""",
  """checklists.markdown.importToLabel""": """Import to""",
  """checklists.markdown.includeCompleted""": """Include completed items""",
  """checklists.markdown.editHint""":
      """Edit the text below to modify the exported list""",
  """checklists.markdown.copy""": """Copy""",
  """checklists.markdown.download""": """Download .md""",
  """checklists.markdown.copied""": """Copied to clipboard""",
  """checklists.markdown.copyFailed""": """Could not copy to clipboard""",
  """checklists.markdown.close""": """Close""",
  """checklists.markdown.shareFailed""": """Could not export the file""",
  """checklists.markdown.uploadFile""": """Upload .md file""",
  """checklists.markdown.pasteLabel""": """Paste Markdown""",
  """checklists.markdown.pastePlaceholder""": """Paste a Markdown list here…""",
  """checklists.markdown.noneFound""": """No list items found in the text.""",
  """checklists.markdown.selectAll""": """Select all""",
  """checklists.markdown.deselectAll""": """Deselect all""",
  """checklists.markdown.reuseExisting""":
      """Reuse existing items instead of adding duplicates""",
  """checklists.markdown.defaultFields""":
      """Defaults applied to every imported item""",
  """listKinds.duplicateAs""": """Duplicate as:""",
  """listKinds.checklist.title""": """Checklists""",
  """listKinds.checklist.name""": """Checklist""",
  """listKinds.checklist.newList""": """New checklist""",
  """listKinds.checklist.createTitle""": """Create a checklist""",
  """listKinds.checklist.editTitle""": """Edit checklist""",
  """listKinds.checklist.duplicateTitle""": """Duplicate checklist""",
  """listKinds.checklist.duplicateFailed""":
      """Could not duplicate the checklist""",
  """listKinds.checklist.listMenu""": """Checklist actions""",
  """listKinds.checklist.deleteDialogTitle""": """Remove checklist""",
  """listKinds.checklist.emptyTitle""": """No checklists yet""",
  """listKinds.checklist.emptyBody""":
      """Create your first checklist to start adding items.""",
  """listKinds.checklist.trashTitle""": """Checklists trash""",
  """listKinds.checklist.trashEmptyBody""":
      """Deleted checklists will appear here.""",
  """listKinds.checklist.archiveTitle""": """Archived checklists""",
  """listKinds.checklist.archiveEmptyTitle""": """No archived checklists""",
  """listKinds.checklist.archiveEmptyBody""":
      """Archived checklists will appear here.""",
  """listKinds.checklist.emptyTrashBody""":
      """This will permanently delete every checklist in the trash, along with all of their items. This cannot be undone.""",
  """listKinds.checklist.listRestored""": """Checklist restored""",
  """listKinds.checklist.listMovedToTrash""": """Checklist moved to trash""",
  """listKinds.checklist.listArchived""": """Checklist archived""",
  """listKinds.checklist.listUnarchived""": """Checklist unarchived""",
  """listKinds.inventory.title""": """Inventories""",
  """listKinds.inventory.name""": """Inventory""",
  """listKinds.inventory.newList""": """New inventory""",
  """listKinds.inventory.createTitle""": """Create an inventory""",
  """listKinds.inventory.editTitle""": """Edit inventory""",
  """listKinds.inventory.duplicateTitle""": """Duplicate inventory""",
  """listKinds.inventory.duplicateFailed""":
      """Could not duplicate the inventory""",
  """listKinds.inventory.listMenu""": """Inventory actions""",
  """listKinds.inventory.deleteDialogTitle""": """Remove inventory""",
  """listKinds.inventory.emptyTitle""": """No inventories yet""",
  """listKinds.inventory.emptyBody""":
      """Create your first inventory to start adding items.""",
  """listKinds.inventory.trashTitle""": """Inventories trash""",
  """listKinds.inventory.trashEmptyBody""":
      """Deleted inventories will appear here.""",
  """listKinds.inventory.archiveTitle""": """Archived inventories""",
  """listKinds.inventory.archiveEmptyTitle""": """No archived inventories""",
  """listKinds.inventory.archiveEmptyBody""":
      """Archived inventories will appear here.""",
  """listKinds.inventory.emptyTrashBody""":
      """This will permanently delete every inventory in the trash, along with all of their items. This cannot be undone.""",
  """listKinds.inventory.listRestored""": """Inventory restored""",
  """listKinds.inventory.listMovedToTrash""": """Inventory moved to trash""",
  """listKinds.inventory.listArchived""": """Inventory archived""",
  """listKinds.inventory.listUnarchived""": """Inventory unarchived""",
  """listKinds.inventory.allTitle""": """All inventories""",
  """listKinds.inventory.allSubtitle""": """Items from every inventory""",
  """listKinds.template.title""": """Templates""",
  """listKinds.template.name""": """Template""",
  """listKinds.template.newList""": """New template""",
  """listKinds.template.createTitle""": """Create a template""",
  """listKinds.template.editTitle""": """Edit template""",
  """listKinds.template.duplicateTitle""": """Duplicate template""",
  """listKinds.template.duplicateFailed""":
      """Could not duplicate the template""",
  """listKinds.template.listMenu""": """Template actions""",
  """listKinds.template.deleteDialogTitle""": """Remove template""",
  """listKinds.template.emptyTitle""": """No templates yet""",
  """listKinds.template.emptyBody""":
      """Create your first template to start adding items.""",
  """listKinds.template.trashTitle""": """Templates trash""",
  """listKinds.template.trashEmptyBody""":
      """Deleted templates will appear here.""",
  """listKinds.template.archiveTitle""": """Archived templates""",
  """listKinds.template.archiveEmptyTitle""": """No archived templates""",
  """listKinds.template.archiveEmptyBody""":
      """Archived templates will appear here.""",
  """listKinds.template.emptyTrashBody""":
      """This will permanently delete every template in the trash, along with all of their items. This cannot be undone.""",
  """listKinds.template.listRestored""": """Template restored""",
  """listKinds.template.listMovedToTrash""": """Template moved to trash""",
  """listKinds.template.listArchived""": """Template archived""",
  """listKinds.template.listUnarchived""": """Template unarchived""",
  """templates.suggestionsHeader""": """Suggestions""",
  """templates.drawFailed""": """Could not add the item from the template""",
  """templates.attachedLabel""": """Templates:""",
  """templates.attachedPlaceholder""": """No templates""",
  """templates.attachedHint""":
      """Typing a new item suggests matching items from these templates.""",
  """templates.suggestInLabel""": """Suggest in:""",
  """templates.everyList""": """Every list""",
  """templates.suggestInPlaceholder""": """No lists""",
  """templates.suggestInHint""":
      """Typing a new item on these lists suggests matching items from this template. Selecting "Every list" includes lists made later.""",
  """templates.learnItems""":
      """Automatically add new items from attached lists""",
  """templates.learnItemsHint""":
      """An item added on these lists is copied into this template, unless a template attached to that list already has an item with the same name.""",
  """templates.learnLabel""": """Learn from lists:""",
  """templates.learnOff""": """Don't add items from attached lists""",
  """templates.updateItems""": """Add new items and keep them up to date""",
  """templates.updateItemsHint""":
      """An item added on these lists is copied into this template, and changing it there changes this template's item of the same name. Each list keeps its own remembered amounts, and an inventory's amount on hand is never copied. Cleared details never reach the template, and an image is only added when the template's item has none. Only people who can edit this template change it this way.""",
  """templates.updateFieldsLabel""": """Details to keep up to date""",
  """templates.updateFieldsAll""": """All details""",
  """templates.updateFields.quantity""": """Quantity""",
  """templates.updateFields.category""": """Category""",
  """templates.updateFields.description""": """Description""",
  """templates.updateFields.stores""": """Stores""",
  """templates.updateFields.prices""": """Prices""",
  """templates.updateFields.labels""": """Labels""",
  """templates.updateFields.barcode""": """Barcode""",
  """templates.updateFields.image""": """Image""",
  """templates.updateFields.customFields""": """Custom fields""",
  """templates.updateFields.recurrence""": """Repeat""",
  """templates.updateFields.stock""": """Stock settings""",
  """templates.updateTemplate""": """Update template""",
  """templates.updateNothing""": """Nothing to change""",
  """templates.updateEmpty""": """None""",
  """templates.updateHasImage""": """Has an image""",
  """templates.updateFailed""": """Could not update the template""",
  """templates.attachFailed""": """Could not save the attached templates""",
  """templates.fillLabel""": """Fill template items from these defaults""",
  """templates.fillHint""":
      """When an item is added from a template, the details it leaves empty start with the values above. Each person can override this in their personal settings.""",
  """templates.fillPrefLabel""": """Fill template items from item defaults""",
  """templates.fillPrefHint""":
      """When you add an item from a template, fill the details it leaves empty from the list's item defaults. Each list can switch this off in its item defaults.""",
  """templates.fillPrefNames.list""": """Follow each list""",
  """templates.fillPrefNames.always""": """Always fill""",
  """templates.fillPrefNames.never""": """Never fill""",
  """templates.fillPrefFailed""": """Could not save the setting""",
  """templates.applyToList""": """Apply to list""",
  """templates.applyTemplate""": """Apply template""",
  """templates.attachedTemplates""": """Attached to this list""",
  """templates.otherTemplates""": """Other templates""",
  """templates.noTargets""":
      """There are no checklists or inventories to apply this template to.""",
  """templates.noItems""": """This template has no items.""",
  """templates.alreadyOnList""": """Already on list""",
  """templates.applyFailed""": """Could not apply the template""",
  """templates.loadFailed""": """Could not load the templates""",
  """templates.back""": """Back""",
  """stock.inStock""": """In stock""",
  """stock.full""": """Full""",
  """stock.low""": """Low""",
  """stock.out""": """Out""",
  """stock.noTarget""": """No target""",
  """stock.noAmount""": """No amount""",
  """stock.expiresToday""": """Expires today""",
  """stock.expiresTomorrow""": """Expires tomorrow""",
  """stock.decrease""": """Decrease the amount on hand""",
  """stock.increase""": """Increase the amount on hand""",
  """stock.onHandEdit""": """Amount on hand""",
  """stock.filter""": """Stock""",
  """stock.filterAll""": """All items""",
  """stock.filterNeedsRestock""": """Needs restock""",
  """stock.filterInStock""": """In stock""",
  """stock.writeRefused""":
      """Could not save the stock change. The inventory now shows what the server has.""",
  """stock.settings.action""": """Inventory settings""",
  """stock.settings.summary""": """Expiry warnings and the restock checklist""",
  """stock.settings.title""": """Inventory settings""",
  """stock.settings.name""": """Name""",
  """stock.settings.nameHint""":
      """Icon, colour and sharing work as they do on checklists.""",
  """stock.settings.expiryWarning""": """Expiry warning""",
  """stock.settings.daysBefore""": """Days before expiry""",
  """stock.settings.warnHint""": """Set 0 to warn on the expiry date itself.""",
  """stock.settings.restockChecklist""": """Restock checklist""",
  """stock.settings.restockNone""": """None""",
  """stock.settings.restockSetHint""":
      """Items that run low or start expiring are added to this checklist.""",
  """stock.settings.restockUnsetHint""":
      """Without one, low and expiring items are only marked here.""",
  """stock.settings.notifications""": """Notifications""",
  """stock.settings.stockSummary""": """Daily stock summary""",
  """stock.settings.stockSummaryHint""":
      """Once a day, tell members what newly ran low or started expiring here. Each member can also turn it off in their personal settings.""",
  """stock.settings.cancel""": """Cancel""",
  """stock.settings.save""": """Save""",
  """stock.card.title""": """Stock""",
  """stock.card.mode""": """Stock mode""",
  """stock.card.count""": """Count""",
  """stock.card.level""": """Level""",
  """stock.card.countHint""": """Track how many you have, e.g. 4 of 12 eggs.""",
  """stock.card.levelHint""":
      """Track it as Full, Low or Out, e.g. flour or spices.""",
  """stock.card.onHand""": """On hand""",
  """stock.card.onHandPlaceholder""": """e.g. 4""",
  """stock.card.target""": """Target""",
  """stock.card.targetPlaceholder""": """e.g. 12 eggs""",
  """stock.card.reorderPoint""": """Reorder point""",
  """stock.card.reorderPlaceholder""": """e.g. 4""",
  """stock.card.stockLevel""": """Stock level""",
  """stock.card.restockAmount""": """Restock amount""",
  """stock.card.restockPlaceholder""": """e.g. 1 kg bag""",
  """stock.card.convertedBlank""":
      """Converted to a count. Enter the amount on hand and a target.""",
  """stock.card.statusExpired""": """Expired.""",
  """stock.card.statusExpiring""": """Expiring soon.""",
  """stock.card.statusLow""": """Low.""",
  """stock.card.statusOut""": """Out.""",
  """stock.card.noTargetHint""":
      """No target: set how many you want to have, so Pantry can tell when it runs low.""",
  """stock.card.noAmountHint""":
      """No amount: enter how many you have, so Pantry can tell when it runs low.""",
  """stock.card.statusInStock""": """In stock.""",
  """stock.card.templateDefaultMode""":
      """With no stock mode picked, it uses the inventory's default.""",
  """stock.card.templateStartsLevel""":
      """Drawn into an inventory, it starts Full.""",
  """stock.card.templateUncounted""":
      """Drawn into an inventory without a target, it is not counted.""",
  """stock.expiry.title""": """Expiry""",
  """stock.expiry.mode""": """How the item expires""",
  """stock.expiry.none""": """None""",
  """stock.expiry.date""": """Date""",
  """stock.expiry.keeps""": """Keeps N days""",
  """stock.expiry.expiryDate""": """Expiry date""",
  """stock.expiry.daysItKeeps""": """Days it keeps""",
  """stock.expiry.chip""": """Expiry""",
  """stock.compose.chip""": """Stock""",
  """stock.compose.count""": """Count""",
  """stock.compose.level""": """Level""",
  """stock.compose.fullWhenEmpty""": """Full when empty""",
  """stock.noRestockChecklist""":
      """This inventory has no restock checklist, so these items are only marked here. Pick one in the inventory settings.""",
  """stock.renewAction""": """Renew expiry""",
  """stock.summaryPref""": """Daily stock summary""",
  """stock.summaryPrefHint""":
      """Once a day, what newly ran low or started expiring in this house's inventories.""",
  """stock.summaryPrefFailed""":
      """Could not save the stock summary setting.""",
  """stock.links.caption""": """Shopping list""",
  """stock.links.tooltipAutoOn""":
      """Not linked yet: added to the shopping list when low""",
  """stock.links.tooltipAutoOff""":
      """Not linked: never added to a shopping list""",
  """stock.links.stateOpen""": """open""",
  """stock.links.stateChecked""": """checked""",
  """stock.links.stateArchived""": """archived""",
  """stock.links.stateTrashed""": """in the trash""",
  """stock.links.unlink""": """Unlink""",
  """stock.links.whichOne""": """Which one is it?""",
  """stock.links.autoLink""": """Add to shopping list when low""",
  """stock.links.linkByHand""": """Link by hand""",
  """stock.links.chipNotAdded""": """Not added to a shopping list""",
  """stock.links.linkDifferent""": """Link to a different item …""",
  """stock.links.linkedHint""":
      """When it runs low or starts expiring, this item is put back on that list.""",
  """stock.links.link""": """Link""",
  """stock.links.autoHintNoChecklist""":
      """Pick a restock checklist in the inventory settings to find or add this item there.""",
  """stock.links.autoHintOff""":
      """This item is only marked here when it runs low.""",
  """stock.links.linkToItem""": """Link to an item …""",
  """stock.links.addToList""": """Add to a shopping list …""",
  """stock.links.addToListTitle""": """Add it to which list?""",
  """stock.links.addToListFailed""": """Could not add it to the list""",
  """stock.links.pickerTitle""": """Link to a checklist item""",
  """stock.links.pickerField""": """Checklist item""",
  """stock.links.pickerSearch""": """Search checklist items …""",
  """stock.links.pickerSearching""": """Searching …""",
  """stock.links.pickerEmpty""": """No checklist items found""",
  """stock.links.pickerArchived""": """archived""",
  """stock.links.pickerFailed""":
      """Could not load checklist items. Check your connection and try again.""",
  """stock.links.cancel""": """Cancel""",
  """stock.restock.pinnedChipBare""": """Pinned""",
  """stock.restock.pinnedChipTooltip""":
      """Pinned, so stock leaves it. Tap to unpin.""",
  """stock.restock.noLongerNeeded""": """No longer needed""",
  """notesWall.noNotes""": """No notes yet.""",
  """notesWall.failedToLoad""": """Failed to load notes.""",
  """notesWall.saveFailed""": """Failed to save note.""",
  """notesWall.deleteFailed""": """Failed to delete note.""",
  """notesWall.deleteConfirm""": """Delete this note?""",
  """notesWall.selectNotes""": """Select notes""",
  """notesWall.viewTrash""": """View trash""",
  """notesWall.noteSettings""": """Note settings""",
  """notesWall.exitTrash""": """Exit trash""",
  """notesWall.trashTitle""": """Trash""",
  """notesWall.trashEmpty""": """Trash is empty.""",
  """notesWall.emptyTrash""": """Empty trash""",
  """notesWall.emptyTrashConfirm""": """Empty the trash?""",
  """notesWall.emptyTrashConfirmBody""":
      """All notes in the trash will be permanently deleted. This cannot be undone.""",
  """notesWall.emptyTrashFailed""": """Failed to empty trash.""",
  """notesWall.failedToLoadTrash""": """Failed to load trash.""",
  """notesWall.restore""": """Restore""",
  """notesWall.restoreFailed""": """Failed to restore note.""",
  """notesWall.permanentlyDelete""": """Delete forever""",
  """notesWall.permanentlyDeleteConfirm""": """Permanently delete this note?""",
  """notesWall.permanentlyDeleteConfirmBody""": """This cannot be undone.""",
  """notesWall.newNote""": """New note""",
  """notesWall.editNote""": """Edit note""",
  """notesWall.unsavedChanges""": """Unsaved changes""",
  """notesWall.unsavedChangesBody""":
      """You have unsaved changes. Do you want to save them?""",
  """notesWall.discard""": """Discard""",
  """notesWall.keepEditing""": """Keep editing""",
  """notesWall.pinNote""": """Pin note""",
  """notesWall.unpinNote""": """Unpin note""",
  """notesWall.importToList""": """Import to list""",
  """notesWall.importNoLists""": """No lists available to import into.""",
  """notesWall.syncedFileMissing""": """Synced file is missing""",
  """notesWall.startFileSync""": """Sync with a file""",
  """notesWall.stopFileSync""": """Stop syncing with file""",
  """notesWall.importFromNextcloud""": """Import from Nextcloud""",
  """notesWall.fileSyncStopped""": """Stopped syncing with the file""",
  """notesWall.startFileSyncFailed""":
      """Could not start syncing with a file.""",
  """notesWall.stopFileSyncFailed""":
      """Could not stop syncing with the file.""",
  """notesWall.importFromFileFailed""": """Could not import the file.""",
  """notesWall.stopFileSyncConfirm""": """Stop syncing with the file?""",
  """notesWall.stopFileSyncConfirmBody""":
      """The note and the file keep what they have now, but changes to one will no longer reach the other.""",
  """notesWall.filePicker.chooseFolder""": """Choose a folder""",
  """notesWall.filePicker.chooseFile""": """Choose a file""",
  """notesWall.filePicker.chooseThisFolder""": """Choose this folder""",
  """notesWall.filePicker.root""": """Files""",
  """notesWall.filePicker.emptyFolder""": """This folder is empty.""",
  """notesWall.filePicker.noTextFiles""": """No text files in this folder.""",
  """notesWall.filePicker.failedToLoad""": """Could not open this folder.""",
  """notesWall.filePicker.folderReadOnly""":
      """You can't add files to this folder.""",
  """notesWall.filePicker.chooseImage""": """Choose an image""",
  """notesWall.filePicker.noImages""": """No images in this folder.""",
  """notesWall.filePicker.linkFile""": """Link to file""",
  """notesWall.filePicker.linkFileHint""":
      """Shows the file from your Nextcloud. It keeps working if you rename or move it.""",
  """notesWall.filePicker.importCopy""": """Import a copy""",
  """notesWall.filePicker.importCopyHint""":
      """Saves a separate copy in Pantry. Changes to the original won't affect it.""",
  """notesWall.title""": """Title""",
  """notesWall.content""": """Content""",
  """notesWall.color""": """Color""",
  """notesWall.sort.newestFirst""": """Newest first""",
  """notesWall.sort.oldestFirst""": """Oldest first""",
  """notesWall.sort.titleAZ""": """Title A–Z""",
  """notesWall.sort.titleZA""": """Title Z–A""",
  """notesWall.sort.custom""": """Custom""",
  """photoBoard.searchEverywhere""": """Search everywhere""",
  """photoBoard.noPhotos""": """No photos yet.""",
  """photoBoard.failedToLoad""": """Failed to load photos.""",
  """photoBoard.uploadFailed""": """Failed to upload photo.""",
  """photoBoard.attachFromFilesFailed""": """Couldn't add that file.""",
  """photoBoard.waitingForConnection""": """Waiting for a connection""",
  """photoBoard.deleteFailed""": """Failed to delete photo.""",
  """photoBoard.deleteConfirm""": """Delete this photo?""",
  """photoBoard.selectPhotos""": """Select photos""",
  """photoBoard.viewTrash""": """View trash""",
  """photoBoard.photoSettings""": """Photo settings""",
  """photoBoard.exitTrash""": """Exit trash""",
  """photoBoard.trashTitle""": """Trash""",
  """photoBoard.trashEmpty""": """Trash is empty.""",
  """photoBoard.emptyTrash""": """Empty trash""",
  """photoBoard.emptyTrashConfirm""": """Empty the trash?""",
  """photoBoard.emptyTrashConfirmBody""":
      """All photos in the trash will be permanently deleted. This cannot be undone.""",
  """photoBoard.emptyTrashFailed""": """Failed to empty trash.""",
  """photoBoard.failedToLoadTrash""": """Failed to load trash.""",
  """photoBoard.restore""": """Restore""",
  """photoBoard.restoreFailed""": """Failed to restore photo.""",
  """photoBoard.permanentlyDelete""": """Delete forever""",
  """photoBoard.permanentlyDeleteConfirm""":
      """Permanently delete this photo?""",
  """photoBoard.permanentlyDeleteConfirmBody""": """This cannot be undone.""",
  """photoBoard.deleteFolder""": """Delete folder""",
  """photoBoard.deleteFolderConfirm""": """Delete this folder?""",
  """photoBoard.deleteFolderKeepPhotos""": """Move photos to root""",
  """photoBoard.deleteFolderDeleteAll""": """Delete folder and photos""",
  """photoBoard.newFolder""": """New folder""",
  """photoBoard.folderName""": """Folder name""",
  """photoBoard.renameFolder""": """Rename folder""",
  """photoBoard.caption""": """Caption""",
  """photoBoard.addMenu.fromDevice""": """From device""",
  """photoBoard.addMenu.fromComputer""": """From computer""",
  """photoBoard.addMenu.camera""": """Take photo""",
  """photoBoard.addMenu.fromFiles""": """From Nextcloud files""",
  """photoBoard.addMenu.newFolder""": """New folder""",
  """photoBoard.sort.foldersFirst""": """Folders first""",
  """photoBoard.sort.newestFirst""": """Newest first""",
  """photoBoard.sort.oldestFirst""": """Oldest first""",
  """photoBoard.sort.captionAZ""": """Caption A–Z""",
  """photoBoard.sort.captionZA""": """Caption Z–A""",
  """photoBoard.sort.custom""": """Custom""",
  """shopping.startShopping""": """Start shopping""",
  """shopping.resumeShopping""": """Resume shopping""",
  """shopping.shoppingHistory""": """Shopping history""",
  """shopping.resume""": """Resume""",
  """shopping.bannerShoppingNow""": """Shopping now""",
  """shopping.join""": """Join""",
  """shopping.joinConfirmTitle""": """Join this shopping trip?""",
  """shopping.endMineAndJoin""": """End mine and join""",
  """shopping.joinFailed""": """Couldn't join the shopping trip.""",
  """shopping.leaveTrip""": """Leave trip""",
  """shopping.leaveTripFailed""": """Couldn't leave the trip.""",
  """shopping.startTitle""": """Start shopping""",
  """shopping.listsToShop""": """Lists to shop""",
  """shopping.selectAll""": """Select all""",
  """shopping.selectNone""": """Select none""",
  """shopping.noListsToShop""": """No lists to shop yet.""",
  """shopping.shopAllStores""": """Shop all at once""",
  """shopping.shopAllStoresHint""":
      """Selecting this will unify all stores into a single tab to shop in one go""",
  """shopping.storesTitle""": """Stores""",
  """shopping.storesHint""":
      """Turn the stores you'll visit on or off, and drag to set the order.""",
  """shopping.storesHintAll""":
      """Turn the stores you are shopping for on or off.""",
  """shopping.allItems""": """All items""",
  """shopping.noStoresWithItems""":
      """None of the selected lists have items assigned to a store.""",
  """shopping.includeUnassigned""":
      """Include items not assigned to any store""",
  """shopping.itemsToShop""": """Items to shop""",
  """shopping.selectInvert""": """Invert""",
  """shopping.noItemsToShop""":
      """The selected lists have nothing left to shop.""",
  """shopping.pickAtLeastOneItem""": """Pick at least one item to shop.""",
  """shopping.start""": """Start""",
  """shopping.startFailed""": """Failed to start shopping.""",
  """shopping.tripInProgress""":
      """You already have a shopping trip in progress.""",
  """shopping.tripWithHousemate""":
      """You are shopping a trip with a housemate.""",
  """shopping.endPreviousTrip""": """End previous trip""",
  """shopping.endPreviousFailed""": """Failed to end the previous trip.""",
  """shopping.makePrivate""": """Hide trip from housemates""",
  """shopping.makePublic""": """Show trip to housemates""",
  """shopping.privateBadge""": """Private""",
  """shopping.nextStore""": """Next store""",
  """shopping.finish""": """Finish""",
  """shopping.finishTrip""": """Finish trip""",
  """shopping.allCheckedHere""": """All checked off here""",
  """shopping.moveOnToNext""": """Move on to the next store.""",
  """shopping.allDone""": """All done""",
  """shopping.everythingInCart""": """Everything's in the cart.""",
  """shopping.nothingToBuyHere""": """Nothing to buy here.""",
  """shopping.checkFailed""": """Couldn't update the item.""",
  """shopping.buyLess""": """Decrease the amount bought""",
  """shopping.buyMore""": """Increase the amount bought""",
  """shopping.quantityFailed""": """Could not change the amount bought.""",
  """shopping.loadItemsFailed""": """Failed to load items.""",
  """shopping.tripEndedByHousemate""": """This shopping trip has ended.""",
  """shopping.cancelTrip""": """Cancel trip""",
  """shopping.reorderAisles""": """Reorder aisles""",
  """shopping.cancelTripTitle""": """Cancel this trip?""",
  """shopping.cancelTripBody""":
      """The trip ends for everyone on it. Nothing checked off on this trip is checked off on your lists, and no stock is changed.""",
  """shopping.keepShopping""": """Keep shopping""",
  """shopping.tripCancelled""": """Shopping trip cancelled""",
  """shopping.tripAlreadyEnded""": """This shopping trip had already ended.""",
  """shopping.cancelTripFailed""": """Couldn't cancel the trip.""",
  """shopping.removeFromTrip""": """Remove from trip""",
  """shopping.removedFromTrip""": """Removed from this trip""",
  """shopping.undo""": """Undo""",
  """shopping.undoRemoveFailed""": """Couldn't undo.""",
  """shopping.restore""": """Restore""",
  """shopping.restoreFailed""": """Couldn't restore the item.""",
  """shopping.reviewTitle""": """Review""",
  """shopping.advanceTitle""": """Next store""",
  """shopping.actualPaid""": """Actual paid""",
  """shopping.grandTotal""": """Grand total""",
  """shopping.finishChecksOff""":
      """Finishing the trip checks these items off on their lists.""",
  """shopping.anyStore""": """Any store""",
  """shopping.editTotalsTitle""": """Edit trip totals""",
  """shopping.editTotals""": """Edit totals""",
  """shopping.doneEditing""": """Done""",
  """shopping.putAwayTitle""": """Put away""",
  """shopping.putAwayFill""": """Fill""",
  """shopping.putAwayFillHint""":
      """Fills the item up to its target. Tap to enter an amount instead.""",
  """shopping.putAwayMoveTo""": """Move to""",
  """shopping.putAwaySplitWith""": """Also put some in""",
  """shopping.putAwayPutIn""": """Put in""",
  """shopping.putAwayRemove""": """Remove from this storage""",
  """shopping.notPutAway""": """Not put away""",
  """shopping.unknownInventory""": """Unknown inventory""",
  """shopping.remindersTitle""": """Reminders""",
  """shopping.manageReminders""": """Manage reminders""",
  """shopping.reminderGroupStart""": """At start""",
  """shopping.reminderGroupAdvance""": """Between shops""",
  """shopping.reminderGroupEnd""": """At end""",
  """shopping.noRemindersHere""": """No reminders here yet.""",
  """shopping.noRemindersStep""": """No reminders for this step yet.""",
  """shopping.addReminders""": """Add reminders""",
  """shopping.addReminderHint""": """Add a reminder""",
  """shopping.reminderWhen""": """When to show""",
  """shopping.whenOnStart""": """At start""",
  """shopping.whenOnStoreAdvance""": """Between shops""",
  """shopping.whenOnClose""": """At end""",
  """shopping.add""": """Add""",
  """shopping.reminderSaveFailed""": """Failed to save the reminder.""",
  """shopping.reminderDeleteFailed""": """Failed to delete the reminder.""",
  """shopping.historyTitle""": """Shopping history""",
  """shopping.scopeMine""": """Mine""",
  """shopping.scopeHouse""": """House""",
  """shopping.noStorePath""": """No store""",
  """shopping.loadMore""": """Load more""",
  """shopping.noTripsYet""": """No shopping trips yet.""",
  """shopping.noHouseTripsYet""": """No shopping trips in this house yet.""",
  """shopping.loadHistoryFailed""": """Failed to load history.""",
  """shopping.deleteTrip""": """Delete trip""",
  """shopping.deleteTripTitle""": """Delete trip""",
  """shopping.deleteTripBody""":
      """This trip and its totals will be permanently removed from shopping history. This cannot be undone.""",
  """shopping.tripDeleted""": """Trip deleted""",
  """shopping.deleteTripFailed""": """Could not delete the trip.""",
  """shopping.cancelledBadge""": """Cancelled""",
  """shopping.undoTrip""": """Undo trip""",
  """shopping.undoTripTitle""": """Undo this trip?""",
  """shopping.undoTripBody""":
      """Everything checked off on this trip goes back on its list, and what it added to your inventories is taken back out. Items changed since the trip are left as they are.""",
  """shopping.undoTripDone""": """Shopping trip undone""",
  """shopping.undoTripConflict""": """This trip can no longer be undone""",
  """shopping.undoTripFailed""": """Could not undo the trip.""",
  """shopping.undoSkippedTitle""": """Some items were left as they are""",
  """shopping.undoSkippedBody""":
      """The trip was undone, but these items were not put back:""",
  """shopping.undoSkippedUnnamed""": """An item""",
  """shopping.undoSkippedChanged""": """it changed after the trip""",
  """shopping.undoSkippedGone""": """it was deleted""",
  """shopping.undoneBadge""": """Undone""",
  """shopping.loadFailed""": """Something went wrong. Please try again.""",
  """shopping.uncategorized""": """Uncategorized""",
  """share.title""": """Share to Pantry""",
  """share.chooseHouse""": """Choose house""",
  """share.choosePhotoDestination""": """Upload to""",
  """share.photoBoardRoot""": """Photo Board""",
  """share.newFolder""": """New folder""",
  """share.newFolderName""": """Folder name""",
  """share.failedToCreateFolder""": """Failed to create folder.""",
  """share.failedToOpenShare""": """Could not open the shared content.""",
  """share.noHouses""": """No houses available. Create a house first.""",
  """recurrence.title""": """Recurrence""",
  """recurrence.presets""": """Presets""",
  """recurrence.daily""": """Daily""",
  """recurrence.weekly""": """Weekly""",
  """recurrence.monthly""": """Monthly""",
  """recurrence.everyLabel""": """Every""",
  """recurrence.unit""": """Unit""",
  """recurrence.unitDays""": """days""",
  """recurrence.unitWeeks""": """weeks""",
  """recurrence.unitMonths""": """months""",
  """recurrence.unitYears""": """years""",
  """recurrence.repeatOn""": """Repeat on""",
  """recurrence.monthlyModeDays""": """Days of the month""",
  """recurrence.monthlyModeWeekday""": """A weekday of the month""",
  """recurrence.monthDaysHint""":
      """Leave empty to repeat on the same day each month""",
  """recurrence.yearlyDate""": """Date""",
  """recurrence.yearlyDateHint""":
      """Leave empty to repeat on the same date each year""",
  """recurrence.pickDate""": """Pick a date""",
  """recurrence.ends""": """Ends""",
  """recurrence.never""": """Never""",
  """recurrence.after""": """After""",
  """recurrence.occurrences""": """occurrences""",
  """recurrence.onDate""": """On date""",
  """recurrence.countFromCompletion""":
      """Count interval from when the item is ticked off""",
  """recurrence.countFromCompletionHintOff""":
      """The schedule is fixed: the item reappears on its next scheduled occurrence, regardless of when you tick it off.""",
  """recurrence.countFromCompletionHintOn""":
      """The next occurrence is counted from the moment you tick the item off, so it always comes back a full interval after it was completed.""",
  """recurrence.summary""": """Summary""",
  """recurrence.notSet""": """not set""",
  """recurrence.set""": """set""",
  """recurrence.dayNames.monday""": """Monday""",
  """recurrence.dayNames.tuesday""": """Tuesday""",
  """recurrence.dayNames.wednesday""": """Wednesday""",
  """recurrence.dayNames.thursday""": """Thursday""",
  """recurrence.dayNames.friday""": """Friday""",
  """recurrence.dayNames.saturday""": """Saturday""",
  """recurrence.dayNames.sunday""": """Sunday""",
  """recurrence.dayAbbr.mo""": """Mo""",
  """recurrence.dayAbbr.tu""": """Tu""",
  """recurrence.dayAbbr.we""": """We""",
  """recurrence.dayAbbr.th""": """Th""",
  """recurrence.dayAbbr.fr""": """Fr""",
  """recurrence.dayAbbr.sa""": """Sa""",
  """recurrence.dayAbbr.su""": """Su""",
  """recurrence.ordinal.first""": """First""",
  """recurrence.ordinal.second""": """Second""",
  """recurrence.ordinal.third""": """Third""",
  """recurrence.ordinal.fourth""": """Fourth""",
  """recurrence.ordinal.last""": """Last""",
  """recurrence.ordinalInline.first""": """first""",
  """recurrence.ordinalInline.second""": """second""",
  """recurrence.ordinalInline.third""": """third""",
  """recurrence.ordinalInline.fourth""": """fourth""",
  """recurrence.ordinalInline.last""": """last""",
  """sync.offline""": """Offline""",
  """sync.syncing""": """Syncing changes…""",
  """sync.synced""": """All changes saved""",
  """sync.syncError""": """Couldn't sync changes""",
  """sync.failedOne""": """Couldn't save a change: the server kept failing.""",
  """sync.retry""": """Retry now""",
  """markdownEditor.editSource""": """Markdown""",
  """markdownEditor.editRich""": """Rich text""",
  """markdownEditor.insertTable""": """Insert table""",
  """markdownEditor.tableColumns""": """Columns""",
  """markdownEditor.tableRows""": """Rows""",
  """markdownEditor.insert""": """Insert""",
  """markdownEditor.addTableRow""": """Add row""",
  """markdownEditor.addTableColumn""": """Add column""",
  """markdownEditor.removeTableRow""": """Remove row""",
  """markdownEditor.removeTableColumn""": """Remove column""",
  """markdownEditor.deleteTable""": """Delete table""",
  """markdownEditor.editTable""": """Edit table""",
  """markdownEditor.doneEditingTable""": """Done""",
  """wear.notSignedIn""": """Sign in on your phone""",
  """wear.changeList""": """Change list""",
  """wear.progression""": """Progression""",
  """wear.done""": """Done""",
  """wear.skipped""": """Removed""",
  """wear.account""": """Account""",
  """wear.markDone""": """Mark done""",
  """wear.markUndone""": """Mark undone""",
  """wear.repeats""": """Recurrence""",
  """wear.openOnPhone""": """Open on phone""",
  """wear.openedOnPhone""": """Check your phone""",
  """wear.openOnPhoneFailed""": """Couldn't reach your phone""",
  """wear.addedBy""": """Added by""",
  """wear.added""": """Added""",
  """wear.updated""": """Updated""",
  """wear.tasks""": """Tasks""",
  """wear.nothingToCheckOff""": """Nothing to check off""",
  """wear.nothingRemoved""": """Nothing removed""",
  """wear.allTasksDone""": """All done""",
  """wear.emptyNote""": """Nothing in this note""",
  """wear.noLists""": """No lists here yet""",
  """wear.setupTitle""": """Set up Pantry""",
  """wear.setupBody""": """Sign in from your phone — nothing to type here.""",
  """wear.setupNoLink""": """No phone link""",
  """wear.setupNoLinkBody""":
      """This watch can't reach a phone. Pantry needs one to sign in.""",
  """wear.setupNoPhone""": """Connect your phone""",
  """wear.setupNoPhoneBody""":
      """Bring your phone closer and keep this screen open.""",
  """wear.setupPhoneSignedOut""": """Sign in on your phone first""",
  """wear.setupPhoneSignedOutBody""":
      """Your phone isn't signed in to Pantry yet.""",
  """wear.setupSyncing""": """Getting your lists""",
  """wear.setupSyncingBody""": """Almost there.""",
  """wear.signOutWait""": """Send first""",
  """wear.signOutSending""": """Sending…""",
  """wear.signOutAnyway""": """Sign out anyway""",
  """wear.signOutTitle""": """Sign out?""",
  """wear.signOutBody""":
      """This watch forgets your house. Your phone stays signed in.""",
  """wear.house""": """House""",
  """wear.noHouses""": """No houses yet""",
  """wear.settings""": """Settings""",
  """wear.refreshInterval""": """Refresh""",
  """wear.refreshOff""": """Off""",
  """wear.allSaved""": """All saved""",
  """wear.agoJustNow""": """just now""",
  """wear.setUpAgain""": """Set up again""",
  """wear.sessionExpiredShort""":
      """Your phone needs to sign this watch in again.""",
  """wear.privateTrip""": """Private trip""",
  """wear.needsConnection""": """Needs a connection""",
  """wear.needsWifi""": """Server needs Wi-Fi""",
  """wear.pickAList""": """Pick a list first""",
  """wear.chipsTitle""": """Chips on this watch""",
  """wear.noStoresHere""": """No stores here yet""",
  """wear.hereNow""": """Here now""",
  """wear.advanceFailed""": """Couldn't move on""",
  """wear.finishFailed""": """Couldn't finish the trip""",
  """wear.startMyOwn""": """Start my own""",
  """wear.joinFailed""": """Couldn't join""",
  """wear.sharedTrip""": """Shared trip""",
  """wear.leaveTripBody""": """The trip keeps going for everyone else.""",
  """wear.leaveFailed""": """Couldn't leave""",
  """wear.cancelTripBody""":
      """Ends it for everyone. Nothing checked off reaches your lists.""",
  """wear.cancelFailed""": """Couldn't cancel""",
  """wear.notBilled""": """Not set""",
  """wear.currency""": """Currency""",
  """wear.notANumber""": """Numbers only""",
  """wear.crown""": """Crown""",
  """wear.crownScrollsList""": """Scroll the list""",
  """wear.crownTurnsPages""": """Turn pages""",
  """wear.undoWindow""": """Undo""",
  """wear.undoOff""": """Off""",
  """wear.qrSignIn""": """Sign in with QR""",
  """wear.qrServer""": """Your server""",
  """wear.qrServerHint""": """cloud.example.com""",
  """wear.qrShowCode""": """Show code""",
  """wear.qrUnreachable""": """Couldn't reach that server""",
  """wear.qrExpired""": """The code expired""",
  """wear.qrNotSaved""": """Couldn't save the sign-in on this watch""",
  """wear.qrStartOver""": """Start over""",
  """wear.certUntrustedShort""": """Server not verified""",
  """wear.serverMovedShort""": """Server address moved""",
  """wear.trustCertificate""": """Trust certificate""",
  """wear.certTrust""": """Trust""",
  """wear.certUnreadable""": """Couldn't read that server's certificate""",
  """wear.notifications""": """Notifications""",
  """wear.notificationsAllowed""": """Allowed""",
  """wear.notificationsBlocked""": """Blocked""",
  """wear.shoppingTripChip""": """Shopping trip""",
  """wear.followPhone""": """Follow phone""",
  """wear.accent""": """Accent""",
  """wear.accentServer""": """Your Nextcloud color""",
  """wear.accentApp""": """Pantry color""",
  """wear.stockClose""": """Done adjusting""",
  """wear.nothingNeedsRestock""": """Nothing needs restock""",
  """watch.title""": """Watch""",
  """watch.requestWarning""":
      """Only allow this if the watch is yours. It gets the same access to your household as this phone.""",
  """watch.allow""": """Allow""",
  """watch.deny""": """Deny""",
  """watch.transferring""": """Signing in your watch""",
  """watch.transferringBody""": """Keep this screen open until it finishes.""",
  """watch.pairedSnack""": """Your watch is signed in""",
  """watch.pairFailedSnack""": """Couldn't reach your watch""",
  """watch.waitingBody""":
      """Open Pantry on your watch and tap Open on phone. The request shows up here.""",
  """watch.pairedBody""":
      """Your watch is signed in and keeps in step with this phone.""",
  """watch.pairedStatus""": """Signed in""",
  """watch.unnamedWatch""": """Your watch""",
  """watch.unpair""": """Unpair watch""",
  """watch.unpairSubtitle""": """Sign this watch out and stop syncing to it""",
  """watch.unpairTitle""": """Unpair this watch?""",
  """watch.unpairBody""":
      """The watch signs out and forgets your household. You can set it up again any time.""",
  """watch.chipsTitle""": """Item details on the watch""",
  """watch.chipsBody""":
      """The watch picks its own item details, under Chips on this watch in its settings. Changing them on this phone leaves the watch as it is.""",
  """watchTips.section""": """Tips""",
  """watchTips.sectionBody""":
      """Short walkthroughs of how the watch app works on your wrist.""",
  """watchTips.stepsLabel""": """Step by step""",
  """watchTips.pairTitle""": """Set up your watch""",
  """watchTips.pairSubtitle""": """Sign the watch in from this phone""",
  """watchTips.pairBody""":
      """A watch is a poor place to type a password, so it borrows the sign-in from this phone instead. Nothing is typed on your wrist.""",
  """watchTips.pairStep1""":
      """Open Pantry on your watch. It shows a setup screen.""",
  """watchTips.pairStep2""":
      """Tap Open on phone. The watch asks this phone to take over.""",
  """watchTips.pairStep3""":
      """Unlock this phone and tap Allow on the request that appears here.""",
  """watchTips.pairStep4""":
      """Keep this screen open until it says the watch is signed in.""",
  """watchTips.pairNote""":
      """No phone to hand? The watch can show a QR code instead. Scan it with any camera and finish signing in through the browser that opens.""",
  """watchTips.itemsTitle""": """Tick items off""",
  """watchTips.itemsSubtitle""": """Tap to check, hold for the details""",
  """watchTips.itemsBody""":
      """The row in the middle of the screen is the one your tap acts on. Everything you can do to an item hangs off that row.""",
  """watchTips.itemsStep1""":
      """Tap the middle row to check it off. Tap it again to bring it back.""",
  """watchTips.itemsStep2""":
      """A ring drains around the row while the change is still yours to take back. Tap again inside that window and nothing is written at all.""",
  """watchTips.itemsStep3""":
      """Press and hold a row to open it. Quantity, price, category and notes are there, along with a button that opens the item on this phone.""",
  """watchTips.itemsNote""":
      """Tapping a row that is not in the middle simply brings it there. The tap after that is the one that acts, so a mis-aim costs a scroll and nothing else.""",
  """watchTips.pagesTitle""": """Find your way around""",
  """watchTips.pagesSubtitle""": """Swipe between pages, swipe back out""",
  """watchTips.pagesBody""":
      """The watch app is a row of full-screen pages under one title bar. There is no menu to open.""",
  """watchTips.pagesStep1""":
      """Swipe sideways to move between your list, the photo board, the notes wall and the account page.""",
  """watchTips.pagesStep2""":
      """The bars under the title say how many pages there are and which one you are on.""",
  """watchTips.pagesStep3""":
      """Swipe in from the edge of the screen to back out of anything you opened.""",
  """watchTips.pagesNote""":
      """The title always names the page you are on, and the line under it names the group the middle row belongs to.""",
  """watchTips.listsTitle""": """Switch lists""",
  """watchTips.listsSubtitle""": """Tap the title at the top""",
  """watchTips.listsBody""":
      """The name at the top of the screen is a button. Tapping it opens the two things you would leave a list for.""",
  """watchTips.listsStep1""": """Tap the list name at the top of the screen.""",
  """watchTips.listsStep2""":
      """Two buttons drop down under it, Start shopping and Change list.""",
  """watchTips.listsStep3""":
      """Tap Change list and pick another one, or All lists to see everything at once.""",
  """watchTips.listsNote""":
      """The buttons fold away on their own after a few seconds, so tapping the title by accident costs nothing.""",
  """watchTips.shoppingTitle""": """Shop a trip""",
  """watchTips.shoppingSubtitle""":
      """Walk the shops with your phone in your pocket""",
  """watchTips.shoppingBody""":
      """A trip turns the watch into a shopping companion. The pages become the ones you want in an aisle, and the household can follow along.""",
  """watchTips.shoppingStep1""":
      """Tap the title, then Start shopping. Pick the lists to shop, the shops to walk, and whether housemates see the trip.""",
  """watchTips.shoppingStep2""":
      """The pages become the trip itself, one each for where it has got to, the list, what you bought and what you skipped.""",
  """watchTips.shoppingStep3""":
      """Tick items as you go. Skipped ones land on their own page and go back on the list with a tap.""",
  """watchTips.shoppingStep4""":
      """As you leave a shop, the watch asks what the till charged and moves you on to the next one.""",
  """watchTips.shoppingStep5""":
      """After the last shop, Finish trip shows the tally before anything is closed.""",
  """watchTips.shoppingNote""":
      """Tapping a shop on the progression page moves the trip straight to it, backwards as well as forwards, so a wrong turn is a correction rather than a restart.""",
  """watchTips.crownTitle""": """Turn the crown""",
  """watchTips.crownSubtitle""": """Scroll the list, or turn the pages""",
  """watchTips.crownBody""":
      """Turning the crown or the rotating bezel scrolls whatever list is in front of you, which keeps your finger off the thing you are reading.""",
  """watchTips.crownStep1""":
      """Turn the crown to walk the list a row at a time. The row it lands on is the row a tap acts on.""",
  """watchTips.crownStep2""":
      """To make a turn change pages instead, open Account, then Settings, then Crown on the watch.""",
  """watchTips.crownNote""":
      """A turn does one thing at a time. Handing the crown to the pages means lists are scrolled by finger alone.""",
  """watchTips.offlineTitle""": """It works without a signal""",
  """watchTips.offlineSubtitle""": """Keep ticking in the cold aisle""",
  """watchTips.offlineBody""":
      """The watch keeps its own copy of your household, so it opens and works with nothing in range. No phone, no Wi-Fi, no watch data plan.""",
  """watchTips.offlineStep1""":
      """A small dot at the top of the screen means everything you have done is saved.""",
  """watchTips.offlineStep2""":
      """A cloud with a number beside it means that many changes are waiting for a connection.""",
  """watchTips.offlineStep3""":
      """They go out on their own the moment the watch is back in range. There is nothing to press.""",
  """watchTips.tileTitle""": """Keep a list one swipe away""",
  """watchTips.tileSubtitle""": """Add the Pantry tile""",
  """watchTips.tileBody""":
      """Tiles are the screens beside your watch face. Pantry publishes one that names your lists, so a list is a swipe away rather than an app launch.""",
  """watchTips.tileStep1""":
      """From the watch face, swipe sideways until you reach the tiles.""",
  """watchTips.tileStep2""":
      """Press and hold, tap the plus, and pick Pantry from the list.""",
  """watchTips.tileStep3""":
      """Tap a list on the tile to open the app straight on it.""",
  """tour.switcherTitle""": """Switch lists here""",
  """tour.switcherBody""":
      """Tap the list's name to move to another list, or to make a new one.""",
  """tour.composeTitle""": """Add an item""",
  """tour.composeBody""":
      """Type something you need here and add it. The chips above it set a category, an amount and more.""",
  """tour.menuTitle""": """Everything in one menu""",
  """tour.menuBodyTouch""":
      """Long-press the item to see everything you can do with it.""",
  """tour.menuBodyPointer""":
      """Right-click the item to see everything you can do with it.""",
  """tour.swipeTitle""": """Swipe for quick actions""",
  """tour.swipeBody""":
      """Swipe the item right to check it off, or left to remove or archive it. Swipe all the way to do it at once.""",
  """tour.hoverTitle""": """Quick actions on hover""",
  """tour.hoverBody""":
      """Point at the item and its quick actions appear on its corner.""",
  """tour.listMenuTitle""": """Your list's own menu""",
  """tour.listMenuBody""":
      """Tap ⋮ for sorting and views, selecting items, the list's settings, and its categories, stores and labels.""",
  """tour.stockStepperTitle""": """Count what you have""",
  """tour.stockStepperBody""":
      """Tap − or + to count one at a time. Hold − when it's all gone, or hold + to fill it back up to max.""",
  """tour.stockAmountTitle""": """Type an amount""",
  """tour.stockAmountBody""": """Hold the amount to type it manually.""",
  """tour.tripCheckTitle""": """In the cart?""",
  """tour.tripCheckBodyTouch""": """Swipe the item right to check it off.""",
  """tour.tripCheckBodyPointer""": """Drag the item right to check it off.""",
  """tour.tripDropTitle""": """Not this time?""",
  """tour.tripDropBodyTouch""":
      """Swipe the item left to drop it from this trip. It stays on your list.""",
  """tour.tripDropBodyPointer""":
      """Drag the item left to drop it from this trip. It stays on your list.""",
  """tour.gotIt""": """Got it""",
  """tour.expandTitle""": """Need more than a name?""",
  """tour.expandBody""":
      """Expand the add bar into the full form for the amount, category, notes and more.""",
  """tour.gridMenuTitle""": """Everything for this list""",
  """tour.gridMenuBody""":
      """Each tile is a group. Tap one to see what's in it, or to do it right away.""",
  """tour.selectionTitle""": """Selecting""",
  """tour.selectionBodyTouch""":
      """Tap items to select or unselect them. The bar at the bottom acts on everything selected.""",
  """tour.selectionBodyPointer""":
      """Click items to select or unselect them. The buttons up here act on everything selected.""",
  """tour.navSearchTitle""": """Search is down here""",
  """tour.navSearchBody""":
      """Search sits at the bottom, within thumb reach. Tap it to search this list. You can choose what these buttons hold in Settings.""",
  """tour.searchFieldTitle""": """Search and filter""",
  """tour.searchFieldBody""":
      """Type words in any order, with or without accents. Type a filter like label:urgent or store:costco and press space to turn it into a filter.""",
  """imageActions.download""": """Download""",
  """imageActions.share""": """Share""",
  """imageActions.preparing""": """Getting the image…""",
  """imageActions.saved""": """Image saved""",
  """imageActions.saveFailed""": """Couldn't save the image""",
  """imageActions.shareFailed""": """Couldn't share the image""",
  """sharing.action""": """Share with people""",
  """sharing.title""": """Shared with""",
  """sharing.hint""":
      """People you share with can see this even when they couldn't otherwise. Only people in this house can be added.""",
  """sharing.listHint""":
      """Choose who in the house can see this list, and whether they can edit it""",
  """sharing.empty""": """Not shared with anyone""",
  """sharing.add""": """Add a person""",
  """sharing.addTitle""": """Share with""",
  """sharing.noOneToAdd""": """No one else in the house to share with""",
  """sharing.canView""": """Can view""",
  """sharing.canEdit""": """Can edit""",
  """sharing.saved""": """Sharing updated""",
  """sharing.loadFailed""": """Couldn't load who this is shared with""",
  """sharing.saveFailed""": """Couldn't change who this is shared with""",
  """sharing.notAllowed""": """You can't change who this is shared with""",
  """sharing.notMember""": """You can only share with people in this house""",
};
