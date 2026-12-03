import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:pantry_core/services/auth_service.dart';
import 'package:pantry_core/services/server_version_service.dart';
import 'package:pantry_core/utils/version.dart';
import 'package:pantry/views/shopping/shopping_history_view.dart';

import '../helpers/test_app.dart';

/// A server that can search history is asked for the matches, which also
/// finds trips by what was bought on them; an older one is searched in the
/// app by store and shopper.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const storageChannel = MethodChannel(
    'plugins.it_nomads.com/flutter_secure_storage',
  );

  final searches = <String?>[];

  Map<String, Object> trip(int id, String store) => {
    'id': id,
    'userId': 'chen',
    'createdAt': 1000,
    'closedAt': 2000,
    'stores': [store],
    'itemCount': 2,
    'grandTotal': [],
  };

  http.Client server() => MockClient((request) async {
    final Object data;
    if (request.url.path.endsWith('/sessions/history')) {
      final q = request.url.queryParameters['q'];
      searches.add(q);
      // Milk was bought only at Store B.
      data = [
        if (q == null || q == 'milk') trip(6, 'Store B'),
        if (q == null) trip(5, 'Store A'),
      ];
    } else {
      data = const [];
    }
    return http.Response(
      jsonEncode({
        'ocs': {'data': data},
      }),
      200,
      headers: {'content-type': 'application/json'},
    );
  });

  Future<void> withServer(Future<void> Function() body) =>
      http.runWithClient(body, server);

  Future<void> openHistory(WidgetTester tester) async {
    await tester.pumpWidget(wrapForTest(const ShoppingHistoryView(houseId: 1)));
    await tester.pumpAndSettle();
    // The reference data the list caches is written behind a debounce timer,
    // which would otherwise still be pending when the test ends.
    await tester.pump(const Duration(seconds: 1));
  }

  Future<void> type(WidgetTester tester, String text) async {
    await tester.enterText(find.byType(TextField), text);
    await tester.pump();
  }

  /// Waits out the pause before a search is sent, and the cache write the
  /// reload's reference data leaves behind.
  Future<void> settleSearch(WidgetTester tester) async {
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));
  }

  void seed(String version) => ServerVersionService.instance.debugSeed(
    pantryVersion: Version.parse(version),
  );

  setUp(() async {
    searches.clear();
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

  tearDown(() {
    ServerVersionService.instance.debugSeed();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(storageChannel, null);
  });

  testWidgets('a supporting server finds trips by the items bought', (
    tester,
  ) async {
    seed('0.41.0');
    await withServer(() async {
      await openHistory(tester);
      expect(searches, [null]);

      await type(tester, 'm');
      await type(tester, 'mi');
      await type(tester, 'milk');
      expect(searches, [null], reason: 'typing waits for a pause');

      await settleSearch(tester);

      expect(searches, [null, 'milk']);
      expect(find.text('Store B', findRichText: true), findsOneWidget);
      expect(find.text('Store A', findRichText: true), findsNothing);
    });
  });

  testWidgets('clearing the search lists every trip again', (tester) async {
    seed('0.41.0');
    await withServer(() async {
      await openHistory(tester);
      await type(tester, 'milk');
      await settleSearch(tester);

      await type(tester, '');
      await settleSearch(tester);

      expect(searches, [null, 'milk', null]);
      expect(find.text('Store A', findRichText: true), findsOneWidget);
      expect(find.text('Store B', findRichText: true), findsOneWidget);
    });
  });

  testWidgets('an older server is searched in the app by store', (
    tester,
  ) async {
    seed('0.40.0');
    await withServer(() async {
      await openHistory(tester);

      await type(tester, 'store a');
      await settleSearch(tester);

      expect(searches, [null]);
      expect(find.text('Store A', findRichText: true), findsOneWidget);
      expect(find.text('Store B', findRichText: true), findsNothing);
    });
  });
}
