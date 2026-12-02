import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantry/views/onboarding/onboarding_pages.dart';
import 'package:pantry/views/onboarding/pages/add_items_page.dart';
import 'package:pantry/views/onboarding/pages/checklist_selector_page.dart';
import 'package:pantry/views/onboarding/pages/context_menu_page.dart';
import 'package:pantry/views/onboarding/pages/grid_menu_page.dart';
import 'package:pantry/views/onboarding/pages/quick_actions_page.dart';
import 'package:pantry/views/onboarding/pages/smart_input_page.dart';
import 'package:pantry/views/onboarding/pages/swipe_actions_page.dart';

// The tour is the very first run of the app. These tests pin it per platform,
// so lengthening it is a deliberate edit to this file.

const _phone = OnboardingAudience(isAndroid: true, isDesktop: false);
const _desktop = OnboardingAudience(isAndroid: false, isDesktop: true);

/// The page types [pages] builds, without pumping them: the pages animate,
/// and what's under test is which ones are offered.
List<Type> _types(BuildContext context, List<WidgetBuilder> pages) =>
    pages.map((build) => build(context).runtimeType).toList();

void main() {
  testWidgets(
    'a phone tours lists, adding, the menu, swipe and the list menu',
    (tester) async {
      final context = await _aContext(tester);

      expect(_types(context, resolveTourPages(audience: _phone)), [
        ChecklistSelectorOnboardingPage,
        AddItemsOnboardingPage,
        ContextMenuOnboardingPage,
        SwipeActionsOnboardingPage,
        GridMenuOnboardingPage,
      ]);
    },
  );

  testWidgets('a desktop tours hover actions instead of swipe', (tester) async {
    final context = await _aContext(tester);

    expect(_types(context, resolveTourPages(audience: _desktop)), [
      ChecklistSelectorOnboardingPage,
      AddItemsOnboardingPage,
      ContextMenuOnboardingPage,
      QuickActionsOnboardingPage,
      GridMenuOnboardingPage,
    ]);
  });

  test('a new user gets no What\'s new', () {
    expect(resolveWhatsNewPages(null, audience: _phone), isEmpty);
  });

  testWidgets('an update shows only the versions after the last one seen', (
    tester,
  ) async {
    final context = await _aContext(tester);

    expect(_types(context, resolveWhatsNewPages('0.40.0', audience: _phone)), [
      ContextMenuOnboardingPage,
      SwipeActionsOnboardingPage,
    ]);
    expect(
      _types(context, resolveWhatsNewPages('0.39.0', audience: _desktop)),
      [
        SmartInputOnboardingPage,
        ContextMenuOnboardingPage,
        QuickActionsOnboardingPage,
      ],
    );
    expect(resolveWhatsNewPages('0.41.0', audience: _phone), isEmpty);
  });

  testWidgets('replaying What\'s new shows the newest version', (tester) async {
    final context = await _aContext(tester);

    expect(_types(context, resolveLatestWhatsNewPages(audience: _desktop)), [
      ContextMenuOnboardingPage,
      QuickActionsOnboardingPage,
    ]);
  });

  test('seeing the pages records at least the newest version', () {
    expect(onboardingMarkSeenVersion('0.40.0'), '0.41.0');
    expect(onboardingMarkSeenVersion('0.42.1'), '0.42.1');
    expect(hasPendingOnboardingCandidates('0.41.0'), isFalse);
    expect(hasPendingOnboardingCandidates('0.40.0'), isTrue);
    expect(hasPendingOnboardingCandidates(null), isTrue);
  });

  test('a version adds at most two pages per platform', () {
    const platforms = [
      _phone,
      OnboardingAudience(isAndroid: false, isDesktop: false),
      _desktop,
    ];
    for (final MapEntry(key: version, value: pages)
        in kAppOnboardingPages.entries) {
      // Before the cap: the first release's recap of the rebuilt screen.
      if (version == kAppOnboardingFirstVersion) continue;
      for (final audience in platforms) {
        final shown = pages.where(
          (p) => p.showWhen == null || p.showWhen!(audience),
        );
        expect(shown.length, lessThanOrEqualTo(2), reason: version);
      }
    }
  });
}

/// A live [BuildContext] to hand the page builders, from a widget tree that
/// holds nothing else.
Future<BuildContext> _aContext(WidgetTester tester) async {
  late BuildContext captured;
  await tester.pumpWidget(
    Builder(
      builder: (context) {
        captured = context;
        return const SizedBox.shrink();
      },
    ),
  );
  return captured;
}
