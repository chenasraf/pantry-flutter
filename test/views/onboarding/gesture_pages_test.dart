import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantry_core/i18n.dart';
import 'package:pantry/views/onboarding/onboarding_view.dart';
import 'package:pantry/views/onboarding/pages/context_menu_page.dart';
import 'package:pantry/views/onboarding/pages/grid_menu_page.dart';
import 'package:pantry/views/onboarding/pages/quick_actions_page.dart';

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

  testWidgets('the list menu page shows the list menu', (tester) async {
    await pumpPage(tester, const GridMenuOnboardingPage());

    expect(find.text(m.onboarding.gridMenuTitle), findsOneWidget);
    expect(find.text(m.checklists.listSettingsTitle), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the hover page shows the corner toolbar', (tester) async {
    await pumpPage(tester, const QuickActionsOnboardingPage());

    expect(find.text(m.onboarding.quickActionsTitle), findsOneWidget);
    expect(find.byIcon(Icons.more_vert), findsOneWidget);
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
