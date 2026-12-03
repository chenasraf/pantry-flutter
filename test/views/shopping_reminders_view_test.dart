import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/house.dart';
import 'package:pantry_core/services/auth_service.dart';
import 'package:pantry_core/services/house_service.dart';
import 'package:pantry_core/services/server_version_service.dart';
import 'package:pantry_core/utils/version.dart';
import 'package:pantry/views/shopping/shopping_reminders_view.dart';

import '../helpers/test_app.dart';
import '../helpers/test_models.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const storageChannel = MethodChannel(
    'plugins.it_nomads.com/flutter_secure_storage',
  );

  const reminder = {
    'id': 5,
    'houseId': 1,
    'text': 'Bring bags',
    'showOn': 'on_start',
    'position': 0,
    'enabled': true,
    'createdAt': 0,
    'updatedAt': 0,
  };

  final server = MockClient(
    (request) async => http.Response(
      jsonEncode({
        'ocs': {
          'data': [reminder],
        },
      }),
      200,
      headers: {'content-type': 'application/json'},
    ),
  );

  setUp(() async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(storageChannel, (call) async {
          const credentials = {
            'nextcloud_credentials':
                '{"serverUrl":"https://cloud.example.com",'
                '"loginName":"chen","appPassword":"secret"}',
          };
          final args = (call.arguments as Map?) ?? const {};
          if (call.method == 'read') return credentials[args['key']];
          if (call.method == 'readAll') return credentials;
          return null;
        });
    await AuthService.instance.loadCredentials();
    ServerVersionService.instance.debugSeed(
      pantryVersion: Version.parse('0.41.0'),
    );
  });

  Future<void> pumpFor(WidgetTester tester, House house) async {
    HouseService.instance.cache.setList('houses', [house], (h) => h.toJson());
    await http.runWithClient(() async {
      await tester.pumpWidget(
        wrapForTest(const ShoppingRemindersView(houseId: 1)),
      );
      await tester.runAsync(() => Future<void>.delayed(Duration.zero));
      await tester.pumpAndSettle();
      // Past the cache's delayed write, which would otherwise outlive the test.
      await tester.pump(const Duration(seconds: 1));
    }, () => server);
  }

  testWidgets('a member who can edit lists can change reminders', (
    tester,
  ) async {
    await pumpFor(tester, makeHouse());

    expect(find.text('Bring bags'), findsOneWidget);
    expect(find.byIcon(Icons.delete_outline), findsOneWidget);
    expect(find.text(m.shopping.add), findsWidgets);
  });

  testWidgets('a member who can only view lists sees reminders read-only', (
    tester,
  ) async {
    await pumpFor(
      tester,
      makeHouse(permissions: const HousePermissions(canEditLists: false)),
    );

    expect(find.text('Bring bags'), findsOneWidget);
    expect(find.byIcon(Icons.delete_outline), findsNothing);
    expect(find.byIcon(Icons.drag_handle), findsNothing);
    expect(find.text(m.shopping.add), findsNothing);
    expect(tester.widget<Switch>(find.byType(Switch)).onChanged, isNull);
  });
}
