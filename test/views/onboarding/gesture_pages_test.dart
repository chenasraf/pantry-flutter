import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantry_core/i18n.dart';
import 'package:pantry/views/onboarding/onboarding_view.dart';
import 'package:pantry/views/onboarding/pages/context_menu_page.dart';
import 'package:pantry/views/onboarding/pages/swipe_actions_page.dart';

void main() {
  Future<void> pumpPage(WidgetTester tester, Widget page) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: SingleChildScrollView(child: page)),
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));
  }

  testWidgets('the menu page shows the menu a long-press opens', (
    tester,
  ) async {
    await pumpPage(tester, const ContextMenuOnboardingPage());

    expect(find.text(m.onboarding.contextMenuTitle), findsOneWidget);
    expect(find.text(m.checklists.swipeMove), findsOneWidget);
    expect(find.text(m.common.select), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the swipe page plays both sides and the full swipe', (
    tester,
  ) async {
    final c = m.checklists;
    final ob = m.onboarding;
    double opacityOf(Finder finder) => tester
        .widget<Opacity>(
          find.ancestor(of: finder, matching: find.byType(Opacity)).first,
        )
        .opacity;

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SizedBox(width: 400, child: SwipeActionsOnboardingPage()),
        ),
      ),
    );

    // Right: Check opens, then a full swipe checks the item off.
    await tester.pump(const Duration(milliseconds: 1400));
    expect(find.text(c.swipeCheck), findsOneWidget);
    expect(find.text(ob.swipeActionsHintBack), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 1750));
    expect(find.text(ob.swipeActionsHintFull), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 2450));
    expect(find.text(c.swipeCheck), findsNothing);
    final name = tester.widget<Text>(find.text(ob.mockItemName));
    expect(name.style?.decoration, TextDecoration.lineThrough);

    // Left: Remove, Archive and More open, then a full swipe removes it.
    await tester.pump(const Duration(milliseconds: 2800));
    expect(find.text(c.swipeDelete), findsOneWidget);
    expect(find.text(c.swipeArchive), findsOneWidget);
    expect(find.text(m.common.more), findsOneWidget);
    expect(find.text(ob.swipeActionsHint), findsOneWidget);
    expect(opacityOf(find.text(c.undo)), 0);
    await tester.pump(const Duration(milliseconds: 3500));
    expect(opacityOf(find.text(c.undo)), 1);
    expect(tester.takeException(), isNull);
  });

  testWidgets('What\'s new pages through and closes', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => showWhatsNew(context, [
                (_) => const Text('first'),
                (_) => const Text('second'),
              ]),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    expect(find.text(m.onboarding.welcomeUpdateTitle), findsOneWidget);
    expect(find.text('first'), findsOneWidget);

    await tester.tap(find.text(m.onboarding.next));
    await tester.pumpAndSettle();
    expect(find.text('second'), findsOneWidget);

    await tester.tap(find.text(m.common.closeDialog));
    await tester.pumpAndSettle();
    expect(find.text(m.onboarding.welcomeUpdateTitle), findsNothing);
  });
}
