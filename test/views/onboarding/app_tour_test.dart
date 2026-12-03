import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/services/prefs_service.dart';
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
          onEnded: (_) => ended++,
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

  group('page tours', () {
    const storageChannel = MethodChannel(
      'plugins.it_nomads.com/flutter_secure_storage',
    );

    setUp(() async {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(storageChannel, (_) async => null);
      await PrefsService.instance.clear();
    });

    /// An inventory row with its stepper, and its amount when [withAmount].
    Future<List<Tour>> pumpRow(WidgetTester tester, {bool withAmount = true}) {
      final ended = <Tour>[];
      return tester
          .pumpWidget(
            MaterialApp(
              home: AppTourScope(
                onEnded: ended.add,
                child: Scaffold(
                  body: TourRow(
                    child: Row(
                      children: [
                        const TourTarget(
                          step: TourStep.stockStepper,
                          child: Text('−  +'),
                        ),
                        if (withAmount)
                          const TourTarget(
                            step: TourStep.stockAmount,
                            child: Text('4'),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          )
          .then((_) => ended);
    }

    testWidgets('a pending page tour runs when its row shows, then is done', (
      tester,
    ) async {
      await PrefsService.instance.setPendingTours({Tour.inventory.name});
      final ended = await pumpRow(tester);
      await settle(tester);

      expect(find.text(m.tour.stockStepperTitle), findsOneWidget);
      expect(find.text('1/2'), findsOneWidget);

      AppTour.instance.reached(TourStep.stockStepper);
      await settle(tester);
      expect(find.text(m.tour.stockAmountTitle), findsOneWidget);

      await tester.tap(find.text(m.tour.gotIt));
      await settle(tester);

      expect(ended, [Tour.inventory]);
      expect(PrefsService.instance.pendingTours, isEmpty);
    });

    testWidgets('a page tour shows only the steps its row has', (tester) async {
      await PrefsService.instance.setPendingTours({Tour.inventory.name});
      await pumpRow(tester, withAmount: false);
      await settle(tester);

      expect(find.text('1/1'), findsOneWidget);
      expect(find.text(m.tour.gotIt), findsOneWidget);
    });

    testWidgets('a page tour waits while another screen covers its page', (
      tester,
    ) async {
      await pumpRow(tester);
      final navigator = tester.state<NavigatorState>(find.byType(Navigator));
      unawaited(
        navigator.push(
          MaterialPageRoute<void>(builder: (_) => const Text('About')),
        ),
      );
      await settle(tester);

      AppTour.instance.requestAll();
      await settle(tester);
      expect(AppTour.instance.isRunning, isFalse);

      navigator.pop();
      await settle(tester);
      expect(find.text(m.tour.stockStepperTitle), findsOneWidget);
    });

    testWidgets('a tip in a route of its own shows over that route', (
      tester,
    ) async {
      await PrefsService.instance.setPendingTours({Tour.gridMenu.name});
      await tester.pumpWidget(
        MaterialApp(
          builder: (context, child) => AppTourScope(child: child!),
          home: Builder(
            builder: (context) => TextButton(
              onPressed: () => showDialog<void>(
                context: context,
                builder: (_) => const Dialog(
                  child: TourTarget(
                    step: TourStep.gridMenu,
                    child: Text('Grid'),
                  ),
                ),
              ),
              child: const Text('open'),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await settle(tester);

      expect(find.text(m.tour.gridMenuTitle), findsOneWidget);
      expect(find.text('1/1'), findsOneWidget);

      await tester.tap(find.text(m.tour.gotIt));
      await settle(tester);
      expect(PrefsService.instance.pendingTours, isEmpty);
    });

    testWidgets('a page tour that is not pending stays away', (tester) async {
      await pumpRow(tester);
      await settle(tester);

      expect(AppTour.instance.isRunning, isFalse);
      expect(find.text(m.tour.stockStepperTitle), findsNothing);
    });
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
