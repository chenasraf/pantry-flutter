import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantry/views/onboarding/onboarding_pages.dart';
import 'package:pantry/views/onboarding/pages/context_menu_page.dart';
import 'package:pantry/views/onboarding/pages/smart_input_page.dart';
import 'package:pantry/views/onboarding/pages/swipe_actions_page.dart';

// What's new per platform and per last-seen version. Each version is pinned,
// so lengthening one is a deliberate edit to this file.

const _phone = OnboardingAudience(isAndroid: true, isDesktop: false);
const _desktop = OnboardingAudience(isAndroid: false, isDesktop: true);

/// The page types [pages] builds, without pumping them: the pages animate,
/// and what's under test is which ones are offered.
List<Type> _types(BuildContext context, List<WidgetBuilder> pages) =>
    pages.map((build) => build(context).runtimeType).toList();

void main() {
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
      [SmartInputOnboardingPage],
    );
    expect(resolveWhatsNewPages('0.41.0', audience: _phone), isEmpty);
  });

  testWidgets('replaying What\'s new shows the newest version', (tester) async {
    final context = await _aContext(tester);

    expect(_types(context, resolveLatestWhatsNewPages(audience: _phone)), [
      ContextMenuOnboardingPage,
      SwipeActionsOnboardingPage,
    ]);
    // Desktop has nothing for 0.41.0, so it replays the newest it has.
    expect(_types(context, resolveLatestWhatsNewPages(audience: _desktop)), [
      SmartInputOnboardingPage,
    ]);
  });

  test('seeing the pages records at least the newest version', () {
    expect(onboardingMarkSeenVersion('0.40.0'), '0.41.0');
    expect(onboardingMarkSeenVersion('0.42.1'), '0.42.1');
    expect(hasPendingOnboardingCandidates('0.41.0'), isFalse);
    expect(hasPendingOnboardingCandidates('0.40.0'), isTrue);
    expect(hasPendingOnboardingCandidates(null), isTrue);
  });

  test('a version adds at most three pages per platform', () {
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
        expect(shown.length, lessThanOrEqualTo(3), reason: version);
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
