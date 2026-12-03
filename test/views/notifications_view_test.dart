import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantry_core/i18n.dart';
import 'package:pantry/utils/app_toast.dart';
import 'package:pantry/utils/item_modal_route.dart';
import 'package:pantry/views/notifications/notifications_view.dart';

import '../helpers/fakes.dart';
import '../helpers/test_models.dart';

void main() {
  group('NotificationsView', () {
    testWidgets('opens as a window with a close button on a wide screen', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(1400, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);
      final controller = FakeNotificationsController();

      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) => TextButton(
              onPressed: () => Navigator.of(context).push(
                itemModalRoute(
                  context,
                  NotificationsView(controller: controller),
                ),
              ),
              child: const Text('open'),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.close), findsOneWidget);
      expect(
        tester.getSize(find.byType(NotificationsView)).width,
        lessThan(1400),
      );

      await tester.tap(find.byIcon(Icons.close));
      await tester.pumpAndSettle();
      expect(find.byType(NotificationsView), findsNothing);
    });

    testWidgets('shows empty state when there are no notifications', (
      tester,
    ) async {
      final controller = FakeNotificationsController();

      await tester.pumpWidget(
        MaterialApp(home: NotificationsView(controller: controller)),
      );
      await tester.pumpAndSettle();

      expect(find.text(m.notifications.empty), findsOneWidget);
    });

    testWidgets('renders a list of notifications', (tester) async {
      final controller = FakeNotificationsController(
        notifications: [
          makeNotification(notificationId: 1, subject: 'alice added Milk'),
          makeNotification(notificationId: 2, subject: 'bob uploaded a photo'),
        ],
      );

      await tester.pumpWidget(
        MaterialApp(home: NotificationsView(controller: controller)),
      );
      await tester.pumpAndSettle();

      expect(find.text('alice added Milk'), findsOneWidget);
      expect(find.text('bob uploaded a photo'), findsOneWidget);
    });

    testWidgets('shows the dismiss-all action when notifications exist', (
      tester,
    ) async {
      final controller = FakeNotificationsController(
        notifications: [makeNotification()],
      );

      await tester.pumpWidget(
        MaterialApp(home: NotificationsView(controller: controller)),
      );
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.done_all), findsOneWidget);
    });

    testWidgets('hides the dismiss-all action when empty', (tester) async {
      final controller = FakeNotificationsController();

      await tester.pumpWidget(
        MaterialApp(home: NotificationsView(controller: controller)),
      );
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.done_all), findsNothing);
    });

    testWidgets('tapping dismiss-all calls controller.dismissAll', (
      tester,
    ) async {
      final controller = FakeNotificationsController(
        notifications: [makeNotification()],
      );

      await tester.pumpWidget(
        MaterialApp(home: NotificationsView(controller: controller)),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.done_all));
      await tester.pumpAndSettle();

      expect(controller.dismissAllCalls, 1);
    });

    testWidgets('swipe-to-dismiss removes a notification', (tester) async {
      final controller = FakeNotificationsController(
        notifications: [
          makeNotification(notificationId: 1, subject: 'first'),
          makeNotification(notificationId: 2, subject: 'second'),
        ],
      );

      await tester.pumpWidget(
        MaterialApp(
          builder: (context, child) =>
              AppToastHost(textDirection: TextDirection.ltr, child: child!),
          home: NotificationsView(controller: controller),
        ),
      );
      await tester.pumpAndSettle();

      await tester.drag(find.text('first'), const Offset(-600, 0));
      // The row slides out, then leaves.
      for (var i = 0; i < 4; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }

      expect(find.text('first'), findsNothing);
      expect(find.text('second'), findsOneWidget);
      // Sent only once Undo is no longer on offer.
      expect(controller.dismissCalls, 0);
      await tester.pump(const Duration(seconds: 7));
      await tester.pumpAndSettle();
      expect(controller.dismissCalls, 1);
      expect(controller.lastDismissed?.notificationId, 1);
    });

    testWidgets('and Undo brings it back without telling the server', (
      tester,
    ) async {
      final controller = FakeNotificationsController(
        notifications: [makeNotification(notificationId: 1, subject: 'first')],
      );

      await tester.pumpWidget(
        MaterialApp(
          builder: (context, child) =>
              AppToastHost(textDirection: TextDirection.ltr, child: child!),
          home: NotificationsView(controller: controller),
        ),
      );
      await tester.pumpAndSettle();

      await tester.drag(find.text('first'), const Offset(-600, 0));
      // Settle the row, then let the toast arrive and finish entering.
      // The row slides out, then leaves.
      for (var i = 0; i < 4; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      await tester.pump(const Duration(milliseconds: 400));
      await tester.tap(find.text(m.checklists.undo));
      await tester.pump(const Duration(seconds: 7));
      await tester.pumpAndSettle();

      expect(find.text('first'), findsOneWidget);
      expect(controller.dismissCalls, 0);
    });
  });
}
