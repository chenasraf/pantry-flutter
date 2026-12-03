import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantry_core/i18n.dart';
import 'package:pantry/widgets/user_menu_button.dart';

import '../helpers/fakes.dart';
import '../helpers/test_app.dart';
import '../helpers/test_models.dart';

void main() {
  Widget button(FakeNotificationsController controller, {VoidCallback? open}) =>
      wrapForTest(
        UserMenuButton(
          houses: const [],
          currentHouse: null,
          onHouseSelected: (_) {},
          onCreateHouse: () {},
          onOpenSettings: () {},
          onLogout: () {},
          notifications: controller,
          onOpenNotifications: open ?? () {},
        ),
      );

  group('UserMenuButton', () {
    testWidgets('shows no badge when there are no notifications', (
      tester,
    ) async {
      await tester.pumpWidget(button(FakeNotificationsController()));

      expect(find.text('0'), findsNothing);
    });

    testWidgets('badges the avatar with the unread count', (tester) async {
      final controller = FakeNotificationsController(
        notifications: [
          makeNotification(notificationId: 1),
          makeNotification(notificationId: 2),
          makeNotification(notificationId: 3),
        ],
      );

      await tester.pumpWidget(button(controller));

      expect(find.text('3'), findsOneWidget);
    });

    testWidgets('shows "99+" when the count exceeds 99', (tester) async {
      final controller = FakeNotificationsController(
        notifications: List.generate(
          120,
          (i) => makeNotification(notificationId: i),
        ),
      );

      await tester.pumpWidget(button(controller));

      expect(find.text('99+'), findsOneWidget);
    });

    testWidgets('opens notifications from the first menu entry', (
      tester,
    ) async {
      final controller = FakeNotificationsController(
        notifications: [makeNotification(notificationId: 1)],
      );
      var opened = 0;

      await tester.pumpWidget(button(controller, open: () => opened++));
      await tester.tap(find.byType(IconButton));
      await tester.pumpAndSettle();

      final entries = tester
          .widgetList<PopupMenuItem<Object>>(
            find.byWidgetPredicate((w) => w is PopupMenuItem && w.enabled),
          )
          .toList();
      expect(entries.first.value, 'notifications');
      expect(find.text(m.notifications.title), findsOneWidget);

      await tester.tap(find.text(m.notifications.title));
      await tester.pumpAndSettle();

      expect(opened, 1);
    });
  });
}
