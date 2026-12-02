import 'package:flutter/material.dart';

import 'package:pantry_core/utils/platform_info.dart';
import 'package:pantry_core/utils/version.dart';
import 'pages/add_items_page.dart';
import 'pages/all_lists_page.dart';
import 'pages/barcode_scan_page.dart';
import 'pages/bulk_add_page.dart';
import 'pages/bulk_select_page.dart';
import 'pages/category_scope_page.dart';
import 'pages/checklist_selector_page.dart';
import 'pages/checklists_redesign_intro_page.dart';
import 'pages/context_menu_page.dart';
import 'pages/custom_fields_page.dart';
import 'pages/grid_menu_page.dart';
import 'pages/inventory_page.dart';
import 'pages/item_price_page.dart';
import 'pages/join_trip_page.dart';
import 'pages/pinned_notes_page.dart';
import 'pages/progress_hero_dismiss_page.dart';
import 'pages/progress_hero_page.dart';
import 'pages/quick_actions_page.dart';
import 'pages/shopping_mode_page.dart';
import 'pages/smart_input_page.dart';
import 'pages/swipe_actions_page.dart';
import 'pages/templates_page.dart';
import 'pages/watch_page.dart';
import 'pages/widget_lists_page.dart';

/// The first app version that ships an onboarding flow.
const String kAppOnboardingFirstVersion = '0.16.0';

/// The platform a page is shown on, passed to an [OnboardingPageEntry.showWhen]
/// predicate.
class OnboardingAudience {
  /// `true` on an Android phone. Gates Android-only features like the
  /// home-screen widget.
  final bool isAndroid;

  /// `true` on desktop (macOS / Windows / Linux), where swipe gestures aren't
  /// universal — used to swap gesture explanations for click ones.
  final bool isDesktop;

  const OnboardingAudience({required this.isAndroid, required this.isDesktop});
}

/// Predicate that returns `true` when the page should appear for [audience].
typedef OnboardingShowWhen = bool Function(OnboardingAudience audience);

/// Shows the page only on Android (e.g. pages advertising the home-screen
/// widget).
bool onboardingAndroidOnly(OnboardingAudience a) => a.isAndroid;

/// Shows the page only on desktop — for explanations that only make sense with
/// a mouse/keyboard (e.g. hover actions).
bool onboardingDesktopOnly(OnboardingAudience a) => a.isDesktop;

/// Shows the page only on non-desktop (mobile + web) — for touch-gesture
/// explanations (swipe, long-press).
bool onboardingMobileOnly(OnboardingAudience a) => !a.isDesktop;

/// Shows the page only when every one of [conditions] holds.
OnboardingShowWhen onboardingAll(List<OnboardingShowWhen> conditions) =>
    (audience) => conditions.every((condition) => condition(audience));

/// One onboarding page — a builder plus an optional [showWhen] predicate.
class OnboardingPageEntry {
  final WidgetBuilder builder;

  /// When non-null, the page appears only if the predicate returns `true`.
  /// Null means "always show".
  final OnboardingShowWhen? showWhen;

  const OnboardingPageEntry({required this.builder, this.showWhen});
}

/// The first-run tour: the essentials the screen can't teach on its own —
/// switching lists, adding items, the menu on every row, swiping or hovering,
/// and the list menu. Everything else waits until someone needs it.
final List<OnboardingPageEntry> kAppTourPages = [
  OnboardingPageEntry(builder: (_) => const ChecklistSelectorOnboardingPage()),
  OnboardingPageEntry(builder: (_) => const AddItemsOnboardingPage()),
  OnboardingPageEntry(builder: (_) => const ContextMenuOnboardingPage()),
  OnboardingPageEntry(
    builder: (_) => const SwipeActionsOnboardingPage(),
    showWhen: onboardingMobileOnly,
  ),
  OnboardingPageEntry(
    builder: (_) => const QuickActionsOnboardingPage(),
    showWhen: onboardingDesktopOnly,
  ),
  OnboardingPageEntry(builder: (_) => const GridMenuOnboardingPage()),
];

/// Map of app version → the "What's new" pages for that version, shown once to
/// someone updating from an older one.
///
/// A change earns a page only when at least one of these holds:
/// 1. It can't be discovered from the screen: a gesture, long-press, swipe,
///    hidden menu, or a mode you enter.
/// 2. It changes a habit: something people already do moved, was renamed, or
///    behaves differently.
/// 3. It is a new place: a tab, view or flow that needs a reason to visit.
///
/// Fixes, speed and reliability, self-explanatory settings, and clearly
/// labelled buttons where you'd look anyway never get one. A version adds at
/// most two pages per platform; anything beyond waits or shares a page.
/// Release-note fragments flag candidates with `onboarding: yes`.
///
/// Keys MUST be valid dotted versions parseable by [Version].
final Map<String, List<OnboardingPageEntry>> kAppOnboardingPages = {
  '0.16.0': [
    OnboardingPageEntry(builder: (_) => const ChecklistsRedesignIntroPage()),
    OnboardingPageEntry(
      builder: (_) => const ChecklistSelectorOnboardingPage(),
    ),
    OnboardingPageEntry(builder: (_) => const AddItemsOnboardingPage()),
    OnboardingPageEntry(
      builder: (_) => const ProgressHeroOnboardingPage(),
      showWhen: onboardingMobileOnly,
    ),
    OnboardingPageEntry(
      builder: (_) => const ProgressHeroDismissOnboardingPage(),
      showWhen: onboardingDesktopOnly,
    ),
    OnboardingPageEntry(
      builder: (_) => const WidgetListsOnboardingPage(),
      showWhen: onboardingAndroidOnly,
    ),
    OnboardingPageEntry(builder: (_) => const PinnedNotesOnboardingPage()),
  ],
  '0.18.0': [
    OnboardingPageEntry(builder: (_) => const AllListsOnboardingPage()),
    OnboardingPageEntry(builder: (_) => const BulkAddOnboardingPage()),
  ],
  '0.20.0': [
    OnboardingPageEntry(builder: (_) => const BulkSelectOnboardingPage()),
  ],
  '0.24.0': [
    OnboardingPageEntry(
      // Pitch camera scanning only where a camera is the point (mobile).
      builder: (_) => const BarcodeScanOnboardingPage(),
      showWhen: onboardingMobileOnly,
    ),
    OnboardingPageEntry(builder: (_) => const ItemPriceOnboardingPage()),
  ],
  '0.25.0': [
    OnboardingPageEntry(builder: (_) => const ShoppingModeOnboardingPage()),
  ],
  '0.28.0': [
    OnboardingPageEntry(builder: (_) => const CategoryScopeOnboardingPage()),
  ],
  '0.30.0': [
    OnboardingPageEntry(builder: (_) => const CustomFieldsOnboardingPage()),
  ],
  '0.31.0': [
    OnboardingPageEntry(
      // Wear OS pairs to an Android phone, so nowhere else can act on this.
      builder: (_) => const WatchOnboardingPage(),
      showWhen: onboardingAndroidOnly,
    ),
  ],
  '0.33.0': [
    OnboardingPageEntry(builder: (_) => const JoinTripOnboardingPage()),
  ],
  '0.38.0': [
    OnboardingPageEntry(builder: (_) => const InventoryOnboardingPage()),
    OnboardingPageEntry(builder: (_) => const TemplatesOnboardingPage()),
  ],
  '0.40.0': [
    OnboardingPageEntry(builder: (_) => const SmartInputOnboardingPage()),
  ],
  // Long-press used to start a selection, and rows carried pinned buttons;
  // both habits changed.
  '0.41.0': [
    OnboardingPageEntry(builder: (_) => const ContextMenuOnboardingPage()),
    OnboardingPageEntry(
      builder: (_) => const SwipeActionsOnboardingPage(),
      showWhen: onboardingMobileOnly,
    ),
    OnboardingPageEntry(
      builder: (_) => const QuickActionsOnboardingPage(),
      showWhen: onboardingDesktopOnly,
    ),
  ],
};

/// Versions offered by the dev-only "Show onboarding" picker — the
/// [kAppOnboardingPages] keys, newest first.
List<String> get kDevOnboardingPickableVersions {
  final keys = kAppOnboardingPages.keys.toList()
    ..sort((a, b) => Version.parse(b).compareTo(Version.parse(a)));
  return keys;
}

/// Dev-only: the `lastSeenOnboardingVersion` to persist so a preview of
/// [targetVersion] starts at its What's new — the greatest page version
/// strictly below [targetVersion] (or a below-everything sentinel when it's
/// the earliest).
String onboardingPreviewLastSeen(String targetVersion) {
  final target = Version.parse(targetVersion);
  Version? predecessor;
  for (final key in kAppOnboardingPages.keys) {
    final v = Version.tryParse(key);
    if (v == null || v.compareTo(target) >= 0) continue;
    if (predecessor == null || v.compareTo(predecessor) > 0) predecessor = v;
  }
  return (predecessor ?? Version.parse('0.0.0')).toString();
}

/// The version to persist when the user finishes the tour or sees What's new
/// on build [appVersion]: the higher of [appVersion] and the newest
/// [kAppOnboardingPages] key. The `max` guards a platform quirk — Android can
/// cache the previous `flutter.versionName`, so `PackageInfo` may briefly
/// report a stale version; without the clamp, saving it would show the same
/// pages again next launch.
String onboardingMarkSeenVersion(String appVersion) {
  final appV = Version.tryParse(appVersion);
  Version? maxKeyV;
  for (final key in kAppOnboardingPages.keys) {
    final v = Version.tryParse(key);
    if (v == null) continue;
    if (maxKeyV == null || v.compareTo(maxKeyV) > 0) maxKeyV = v;
  }
  if (appV == null) return maxKeyV?.toString() ?? appVersion;
  if (maxKeyV == null) return appV.toString();
  return appV.compareTo(maxKeyV) >= 0 ? appV.toString() : maxKeyV.toString();
}

/// Returns `true` when someone with last-seen version [lastSeen] has pages
/// waiting: the tour when null, otherwise any newer What's new. Cheap
/// cold-start check for whether the first capabilities fetch must block:
/// server-backed pages need fresh caps so the "requires Pantry vX" note is
/// accurate rather than derived from stale cached capabilities.
bool hasPendingOnboardingCandidates(String? lastSeen) {
  final lastSeenVersion = Version.tryParse(lastSeen);
  if (lastSeenVersion == null) return true;
  return kAppOnboardingPages.keys.any(
    (key) => (Version.tryParse(key)?.compareTo(lastSeenVersion) ?? 0) > 0,
  );
}

/// The audience of the device this build is running on.
OnboardingAudience onboardingAudience() => OnboardingAudience(
  isAndroid: PlatformInfo.isAndroidPhone,
  isDesktop: PlatformInfo.isDesktop,
);

List<WidgetBuilder> _builders(
  Iterable<OnboardingPageEntry> entries,
  OnboardingAudience audience,
) => [
  for (final page in entries)
    if (page.showWhen == null || page.showWhen!(audience)) page.builder,
];

/// The tour's pages for [audience] (the running device by default).
List<WidgetBuilder> resolveTourPages({OnboardingAudience? audience}) =>
    _builders(kAppTourPages, audience ?? onboardingAudience());

/// What's new for someone who last saw version [lastSeen]: the pages of every
/// newer version, oldest first. Nothing when [lastSeen] is null, since a new
/// user gets the tour instead.
List<WidgetBuilder> resolveWhatsNewPages(
  String? lastSeen, {
  OnboardingAudience? audience,
}) {
  final lastSeenVersion = Version.tryParse(lastSeen);
  if (lastSeenVersion == null) return const [];
  final keys = kAppOnboardingPages.keys.toList()
    ..sort((a, b) => Version.parse(a).compareTo(Version.parse(b)));
  return _builders([
    for (final key in keys)
      if (Version.parse(key).compareTo(lastSeenVersion) > 0)
        ...kAppOnboardingPages[key]!,
  ], audience ?? onboardingAudience());
}

/// The newest version's What's new for [audience], for replaying it: the
/// latest version with any page on this platform.
List<WidgetBuilder> resolveLatestWhatsNewPages({OnboardingAudience? audience}) {
  final viewer = audience ?? onboardingAudience();
  final keys = kAppOnboardingPages.keys.toList()
    ..sort((a, b) => Version.parse(b).compareTo(Version.parse(a)));
  for (final key in keys) {
    final pages = _builders(kAppOnboardingPages[key]!, viewer);
    if (pages.isNotEmpty) return pages;
  }
  return const [];
}
