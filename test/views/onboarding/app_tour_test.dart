import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantry_core/i18n.dart';
import 'package:pantry/views/onboarding/app_tour.dart';

void main() {
  late int ended;

  /// A screen with the switcher and the list menu as targets, and a hidden
  /// tab that builds a second add bar target.
  Future<void> pumpScreen(WidgetTester tester) async {
    ended = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: AppTourScope(
          onEnded: () => ended++,
          child: Scaffold(
            appBar: AppBar(
              title: TourTarget(
                step: TourStep.switcher,
                completesOnTap: true,
                child: TextButton(onPressed: () {}, child: const Text('List')),
              ),
              actions: [
                TourTarget(
                  step: TourStep.listMenu,
                  completesOnTap: true,
                  child: IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.more_vert),
                  ),
                ),
              ],
            ),
            body: const Column(
              children: [
                TourActiveScope(
                  active: true,
                  child: TourTarget(
                    step: TourStep.compose,
                    child: SizedBox(height: 40, child: Text('Add bar')),
                  ),
                ),
                TourActiveScope(
                  active: false,
                  child: TourTarget(
                    step: TourStep.compose,
                    child: SizedBox(height: 40, child: Text('Hidden add bar')),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  testWidgets('the tour starts on the switcher and moves on when it is used', (
    tester,
  ) async {
    await pumpScreen(tester);
    AppTour.instance.request();
    await settle(tester);

    expect(tester.takeException(), isNull);
    expect(AppTour.instance.isRunning, isTrue);
    expect(find.text(m.tour.switcherTitle), findsOneWidget);

    await tester.tap(find.text('List'));
    await settle(tester);

    expect(find.text(m.tour.composeTitle), findsOneWidget);
  });

  testWidgets('only the step on screen is moved on by its action', (
    tester,
  ) async {
    await pumpScreen(tester);
    AppTour.instance.request();
    await settle(tester);

    expect(AppTour.instance.reached(TourStep.listMenu), isFalse);
    expect(AppTour.instance.reached(TourStep.switcher), isTrue);
    await settle(tester);
    expect(find.text(m.tour.composeTitle), findsOneWidget);
  });

  testWidgets('missing row steps are skipped and the end is reported', (
    tester,
  ) async {
    await pumpScreen(tester);
    AppTour.instance.request();
    await settle(tester);

    AppTour.instance.reached(TourStep.switcher);
    await settle(tester);
    AppTour.instance.reached(TourStep.compose);
    await settle(tester);

    // No rows on this screen, so the tour goes straight to the list menu.
    expect(find.text(m.tour.listMenuTitle), findsOneWidget);

    await tester.tap(find.text(m.onboarding.done));
    await settle(tester);

    expect(AppTour.instance.isRunning, isFalse);
    expect(ended, 1);
  });

  testWidgets('a target outside a tour is its child alone', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: TourTarget(step: TourStep.compose, child: Text('Add bar')),
      ),
    );

    expect(find.text('Add bar'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
