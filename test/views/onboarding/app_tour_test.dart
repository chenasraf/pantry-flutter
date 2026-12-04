import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/services/prefs_service.dart';
import 'package:pantry/utils/form_factor.dart';
import 'package:pantry/views/onboarding/app_tour.dart';

void main() {
  late int ended;

  /// A screen with the switcher, the list menu and the search field as
  /// targets, and a hidden tab that builds a second add bar target.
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
                TourTarget(
                  step: TourStep.searchField,
                  child: SizedBox(height: 40, child: Text('Search')),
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

    // Nor a bottom search button, as with a pointer, so the field is next.
    AppTour.instance.reached(TourStep.listMenu);
    await settle(tester);
    expect(find.text(m.tour.searchFieldTitle), findsOneWidget);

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

  group('search tour', () {
    const storageChannel = MethodChannel(
      'plugins.it_nomads.com/flutter_secure_storage',
    );

    setUp(() async {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(storageChannel, (_) async => null);
      await PrefsService.instance.clear();
    });

    tearDown(() {
      AppTour.instance
        ..prepareWith(TourStep.navSearch, null)
        ..prepareWith(TourStep.searchField, null);
    });

    test('is queued for people updating from before search moved', () {
      AppTour.instance.requestUpgradeTours('0.40.0');
      expect(PrefsService.instance.pendingTours, {Tour.search.name});
    });

    test('is not queued for people who already had it', () {
      AppTour.instance.requestUpgradeTours('0.41.0');
      expect(PrefsService.instance.pendingTours, isEmpty);
    });

    /// A bottom search button that opens the field below it, as on touch.
    Future<List<Tour>> pumpBottomSearch(WidgetTester tester) {
      final ended = <Tour>[];
      var open = false;
      return tester
          .pumpWidget(
            MaterialApp(
              home: AppTourScope(
                onEnded: ended.add,
                child: Scaffold(
                  body: StatefulBuilder(
                    builder: (context, setState) {
                      AppTour.instance
                        ..prepareWith(TourStep.navSearch, () async {
                          if (open) setState(() => open = false);
                        })
                        ..prepareWith(TourStep.searchField, () async {
                          if (!open) setState(() => open = true);
                        });
                      return Column(
                        children: [
                          TourTarget(
                            step: TourStep.navSearch,
                            child: IconButton(
                              icon: const Icon(Icons.search),
                              onPressed: () {
                                setState(() => open = true);
                                AppTour.instance.reached(TourStep.navSearch);
                              },
                            ),
                          ),
                          if (open)
                            const TourTarget(
                              step: TourStep.searchField,
                              child: Text('Search field'),
                            ),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ),
          )
          .then((_) => ended);
    }

    testWidgets('starts on the bottom button and follows it to the field', (
      tester,
    ) async {
      await PrefsService.instance.setPendingTours({Tour.search.name});
      final ended = await pumpBottomSearch(tester);
      await settle(tester);

      expect(find.text(m.tour.navSearchTitle), findsOneWidget);
      expect(find.text('1/2'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.search), warnIfMissed: false);
      await settle(tester);
      expect(find.text(m.tour.searchFieldTitle), findsOneWidget);

      await tester.tap(find.text(m.tour.gotIt));
      await settle(tester);
      expect(ended, [Tour.search]);
      expect(PrefsService.instance.pendingTours, isEmpty);
    });

    testWidgets('Next on the bottom button opens the field, Back closes it', (
      tester,
    ) async {
      await PrefsService.instance.setPendingTours({Tour.search.name});
      await pumpBottomSearch(tester);
      await settle(tester);

      await tester.tap(find.text(m.onboarding.next));
      await settle(tester);
      expect(find.text('Search field'), findsOneWidget);
      expect(find.text(m.tour.searchFieldTitle), findsOneWidget);

      await tester.tap(find.text(m.onboarding.back));
      await settle(tester);
      expect(find.text('Search field'), findsNothing);
      expect(find.text(m.tour.navSearchTitle), findsOneWidget);
    });

    testWidgets('waits for whatever holds it, such as What\'s new', (
      tester,
    ) async {
      await PrefsService.instance.setPendingTours({Tour.search.name});
      final whatsNew = Completer<void>();
      AppTour.instance.holdUntil(whatsNew.future);
      await pumpBottomSearch(tester);
      await settle(tester);
      expect(AppTour.instance.isRunning, isFalse);

      whatsNew.complete();
      await settle(tester);
      expect(find.text(m.tour.navSearchTitle), findsOneWidget);
    });

    testWidgets('starts on the field when search sits above the list', (
      tester,
    ) async {
      await PrefsService.instance.setPendingTours({Tour.search.name});
      await tester.pumpWidget(
        MaterialApp(
          home: AppTourScope(
            child: const Scaffold(
              body: TourTarget(
                step: TourStep.searchField,
                child: Text('Search field'),
              ),
            ),
          ),
        ),
      );
      await settle(tester);

      expect(find.text(m.tour.searchFieldTitle), findsOneWidget);
      expect(find.text('1/1'), findsOneWidget);
    });

    testWidgets('starts over when switching to touch moves search away', (
      tester,
    ) async {
      final input = InputKindService.instance;
      addTearDown(() => input.debugForced = null);
      input.debugForced = InputKind.pointer;
      await PrefsService.instance.setPendingTours({Tour.search.name});
      await tester.pumpWidget(
        MaterialApp(
          home: InputKindScope(
            child: AppTourScope(
              child: Scaffold(
                body: Builder(
                  builder: (context) => usesPointer(context)
                      ? const TourTarget(
                          step: TourStep.searchField,
                          child: Text('Top field'),
                        )
                      : const TourTarget(
                          step: TourStep.navSearch,
                          child: Icon(Icons.search),
                        ),
                ),
              ),
            ),
          ),
        ),
      );
      await settle(tester);
      expect(find.text(m.tour.searchFieldTitle), findsOneWidget);

      input.debugForced = InputKind.touch;
      await settle(tester);
      expect(find.text(m.tour.navSearchTitle), findsOneWidget);
      expect(PrefsService.instance.pendingTours, {Tour.search.name});
    });

    testWidgets('the field moving up while the bottom bar slides out', (
      tester,
    ) async {
      final input = InputKindService.instance;
      addTearDown(() => input.debugForced = null);
      input.debugForced = InputKind.touch;
      await tester.pumpWidget(
        MaterialApp(
          home: InputKindScope(
            child: AppTourScope(
              child: Scaffold(
                body: Builder(
                  builder: (context) {
                    final atBottom = !usesPointer(context);
                    return Column(
                      children: [
                        if (!atBottom)
                          const TourTarget(
                            step: TourStep.searchField,
                            child: Text('Top field'),
                          ),
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 300),
                          child: atBottom
                              ? TourTarget(
                                  key: const ValueKey('bottom'),
                                  step: TourStep.searchField,
                                  enabledWhen: () => !input.isPointer,
                                  child: const Text('Bottom field'),
                                )
                              : const SizedBox.shrink(),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      );

      input.debugForced = InputKind.pointer;
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.text('Bottom field'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.pumpAndSettle();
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
