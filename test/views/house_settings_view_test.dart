import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/house.dart';
import 'package:pantry_core/services/auth_service.dart';
import 'package:pantry_core/services/server_version_service.dart';
import 'package:pantry_core/utils/version.dart';
import 'package:pantry/views/settings/house_settings_view.dart';

import '../helpers/test_app.dart';
import '../helpers/test_models.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const storageChannel = MethodChannel(
    'plugins.it_nomads.com/flutter_secure_storage',
  );

  late List<Map<String, dynamic>> patches;

  House house({
    bool isAdmin = true,
    String role = 'owner',
    HousePermissions permissions = HousePermissions.unrestricted,
  }) => makeHouse(
    name: 'Beach house',
    description: '',
    role: role,
    isAdmin: isAdmin,
    permissions: permissions,
    trashRetentionDays: 30,
    recurrenceTime: 8 * 60,
    fieldReminderTime: 9 * 60 + 30,
    timezone: 'America/Toronto',
  );

  final server = MockClient((request) async {
    if (request.method == 'PATCH' && request.url.path.endsWith('/houses/1')) {
      final body = jsonDecode(request.body) as Map<String, dynamic>;
      patches.add(body);
      return http.Response(
        jsonEncode({...house().toJson(), ...body}),
        200,
        headers: {'content-type': 'application/json'},
      );
    }
    return http.Response('not found', 404);
  });

  setUp(() async {
    patches = [];
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(storageChannel, (call) async {
          final args = (call.arguments as Map?) ?? const {};
          const credentials = {
            'nextcloud_credentials':
                '{"serverUrl":"https://cloud.example.com",'
                '"loginName":"chen","appPassword":"secret"}',
          };
          if (call.method == 'read') return credentials[args['key']];
          if (call.method == 'readAll') return credentials;
          return null;
        });
    await AuthService.instance.loadCredentials();
  });

  void serverAt(String version) => ServerVersionService.instance.debugSeed(
    pantryVersion: Version.parse(version),
  );

  // Tall enough for every group, which a list only builds once on screen.
  setUp(() {
    final view =
        TestWidgetsFlutterBinding.instance.platformDispatcher.views.first;
    view.physicalSize = const Size(800, 2000);
    view.devicePixelRatio = 1;
    addTearDown(view.reset);
  });

  testWidgets('an admin sees the house details and times', (tester) async {
    serverAt('0.41.0');
    await tester.pumpWidget(wrapForTest(HouseSettingsView(house: house())));
    await tester.pumpAndSettle();

    expect(find.text('Beach house'), findsWidgets);
    expect(find.text(m.settings.houseNoDescription), findsOneWidget);
    expect(find.text('America/Toronto'), findsOneWidget);
    expect(find.text('8:00 AM'), findsOneWidget);
    expect(find.text('9:30 AM'), findsOneWidget);
    expect(find.text(m.settings.houseTrashRetentionDays(30)), findsOneWidget);
    expect(find.text(m.settings.houseAdminOnly), findsNothing);
  });

  testWidgets('a member sees the values but can\'t change them', (
    tester,
  ) async {
    serverAt('0.41.0');
    await tester.pumpWidget(
      wrapForTest(HouseSettingsView(house: house(isAdmin: false))),
    );
    await tester.pumpAndSettle();

    expect(find.text(m.settings.houseAdminOnly), findsOneWidget);
    expect(find.text('America/Toronto'), findsOneWidget);
    await tester.tap(find.text(m.home.houseName));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsNothing);
  });

  testWidgets('an admin role on a plain membership can\'t change it', (
    tester,
  ) async {
    serverAt('0.41.0');
    await tester.pumpWidget(
      wrapForTest(HouseSettingsView(house: house(role: 'member'))),
    );
    await tester.pumpAndSettle();

    expect(find.text(m.settings.houseAdminOnly), findsOneWidget);
  });

  testWidgets('shopping reminders need list viewing', (tester) async {
    serverAt('0.41.0');
    await tester.pumpWidget(
      wrapForTest(
        HouseSettingsView(
          house: house(
            isAdmin: false,
            permissions: const HousePermissions(canViewLists: false),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text(m.settings.houseReminders), findsNothing);
  });

  testWidgets('an older server shows no timezone', (tester) async {
    serverAt('0.40.0');
    await tester.pumpWidget(wrapForTest(HouseSettingsView(house: house())));
    await tester.pumpAndSettle();

    expect(find.text(m.settings.houseTimezone), findsNothing);
    expect(find.text(m.settings.houseRecurrenceTimeBodyServer), findsOneWidget);
  });

  testWidgets('renaming sends only the name', (tester) async {
    serverAt('0.41.0');
    await http.runWithClient(() async {
      await tester.pumpWidget(wrapForTest(HouseSettingsView(house: house())));
      await tester.pumpAndSettle();

      await tester.tap(find.text(m.home.houseName));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'Lake house');
      await tester.tap(find.text(m.common.save));
      await tester.runAsync(() => Future<void>.delayed(Duration.zero));
      await tester.pumpAndSettle();
    }, () => server);

    expect(patches, [
      {'name': 'Lake house'},
    ]);
    expect(find.text('Lake house'), findsOneWidget);
  });

  testWidgets('picking a timezone sends it', (tester) async {
    serverAt('0.41.0');
    await http.runWithClient(() async {
      await tester.pumpWidget(wrapForTest(HouseSettingsView(house: house())));
      await tester.pumpAndSettle();

      await tester.tap(find.text(m.settings.houseTimezone));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'lisbon');
      await tester.pumpAndSettle();
      await tester.tap(find.text('Europe/Lisbon'));
      await tester.runAsync(() => Future<void>.delayed(Duration.zero));
      await tester.pumpAndSettle();
    }, () => server);

    expect(patches, [
      {'timezone': 'Europe/Lisbon'},
    ]);
  });
}
