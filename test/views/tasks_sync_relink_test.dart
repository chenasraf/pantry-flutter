import 'dart:async';
import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/services/auth_service.dart';
import 'package:pantry_core/services/server_version_service.dart';
import 'package:pantry_core/sync/sync_manager.dart';
import 'package:pantry_core/utils/version.dart';
import 'package:pantry/views/checklists/checklists_controller.dart';

import '../helpers/test_app.dart';
import '../helpers/test_models.dart';

/// An item a member unlinked by deleting its task in Tasks offers "Sync to
/// Tasks" to that member only, and picking it puts the item back.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const storageChannel = MethodChannel(
    'plugins.it_nomads.com/flutter_secure_storage',
  );

  final list = makeChecklistList(id: 4);
  final unlinked = makeListItem(id: 7, listId: 4, name: 'Milk');
  final linked = makeListItem(id: 8, listId: 4, name: 'Bread');

  late List<http.Request> requests;
  late bool enabled;

  Map<String, dynamic> sync(List<int> unlinkedIds) => {
    'enabled': enabled,
    'taskList': enabled
        ? {'id': 30, 'name': 'Groceries', 'color': null, 'shared': false}
        : null,
    'scope': enabled ? 'all' : null,
    'unlinkedItemIds': unlinkedIds,
  };

  http.Client server() => MockClient((request) async {
    requests.add(request);
    final path = request.url.path;
    Object data = const <Object>[];
    if (path.endsWith('/lists/4/tasks-sync')) {
      data = sync([7]);
    } else if (path.endsWith('/lists/4/items/7/tasks-sync')) {
      data = sync([]);
    }
    return http.Response(
      jsonEncode({
        'ocs': {
          'meta': {'status': 'ok', 'statuscode': 200, 'message': 'OK'},
          'data': data,
        },
      }),
      200,
      headers: {'content-type': 'application/json'},
    );
  });

  late ChecklistsController domain;

  Future<void> open(WidgetTester tester) async {
    await tester.pumpWidget(wrapForTest(const SizedBox.shrink()));
    await domain.selectList(list);
    await tester.pump();
  }

  /// Runs out the timers the controller leaves behind: the sync queue's
  /// retry and any toast still on screen.
  Future<void> quiesce(WidgetTester tester) async {
    unawaited(SyncManager.instance.reset());
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
  }

  Iterable<String> syncCalls() => requests
      .map((r) => '${r.method} ${r.url.path}')
      .where((c) => c.contains('tasks-sync'));

  setUp(() async {
    requests = [];
    enabled = true;
    ServerVersionService.instance.debugSeed(
      pantryVersion: Version.parse('0.41.0'),
    );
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
    domain = ChecklistsController(houseId: 1);
  });

  tearDown(() {
    domain.dispose();
    unawaited(SyncManager.instance.reset());
    ServerVersionService.instance.debugSeed();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(storageChannel, null);
  });

  testWidgets('only unlinked items offer to sync back', (tester) async {
    await http.runWithClient(() async {
      await open(tester);

      expect(domain.canSyncToTasks(unlinked), isTrue);
      expect(domain.canSyncToTasks(linked), isFalse);
      await quiesce(tester);
    }, server);
  });

  testWidgets('nothing is offered while sync is off', (tester) async {
    enabled = false;
    await http.runWithClient(() async {
      await open(tester);

      expect(domain.canSyncToTasks(unlinked), isFalse);
      await quiesce(tester);
    }, server);
  });

  testWidgets('older servers are never asked', (tester) async {
    ServerVersionService.instance.debugSeed(
      pantryVersion: Version.parse('0.40.0'),
    );
    await http.runWithClient(() async {
      await open(tester);

      expect(domain.canSyncToTasks(unlinked), isFalse);
      expect(syncCalls(), isEmpty);
      await quiesce(tester);
    }, server);
  });

  testWidgets('syncing an item back links it again', (tester) async {
    await http.runWithClient(() async {
      await open(tester);

      await domain.syncItemToTasks(unlinked);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      expect(
        syncCalls(),
        contains(
          'POST /ocs/v2.php/apps/pantry/api/houses/1/lists/4/items/7/tasks-sync',
        ),
      );
      expect(domain.canSyncToTasks(unlinked), isFalse);
      expect(
        find.text(m.checklists.tasksSync.relinked('Milk')),
        findsOneWidget,
      );
      await quiesce(tester);
    }, server);
  });
}
