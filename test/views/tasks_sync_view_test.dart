import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/checklist.dart';
import 'package:pantry_core/models/task_sync.dart';
import 'package:pantry_core/services/auth_service.dart';
import 'package:pantry/views/checklists/tasks_sync_view.dart';

/// Each member turns Tasks sync on for themselves, into one of their own task
/// lists or a new one, and decides what happens to the tasks when they turn
/// it off.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const storageChannel = MethodChannel(
    'plugins.it_nomads.com/flutter_secure_storage',
  );

  const groceries = ChecklistList(
    id: 4,
    houseId: 1,
    name: 'Groceries',
    icon: 'list',
    sortOrder: 0,
    createdAt: 0,
    updatedAt: 0,
  );

  const errands = {
    'id': 30,
    'name': 'Errands',
    'color': '#ff0000',
    'shared': false,
  };

  late List<http.Request> requests;
  late Map<String, dynamic> sync;

  Map<String, dynamic> syncOn(Map<String, dynamic>? taskList) => {
    'enabled': true,
    'taskList': taskList,
    'scope': 'scheduled',
    'unlinkedItemIds': <int>[],
  };

  const syncOff = {
    'enabled': false,
    'taskList': null,
    'scope': null,
    'unlinkedItemIds': <int>[],
  };

  http.Client server() => MockClient((request) async {
    requests.add(request);
    final path = request.url.path;
    Object data;
    if (path.endsWith('/tasks/lists')) {
      data = [errands];
    } else if (path.endsWith('/houses/1/lists/4/tasks-sync')) {
      data = switch (request.method) {
        'PUT' => syncOn(errands),
        'DELETE' => syncOff,
        _ => sync,
      };
    } else {
      return http.Response('', 404);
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

  Future<List<TaskSync>> pumpView(WidgetTester tester) async {
    final changes = <TaskSync>[];
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => Scaffold(
                    body: TasksSyncView(
                      houseId: 1,
                      list: groceries,
                      onChanged: changes.add,
                    ),
                  ),
                ),
              ),
              child: const Text('Open'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    return changes;
  }

  http.Request sent(String method) => requests.singleWhere(
    (r) => r.method == method && r.url.path.endsWith('/tasks-sync'),
  );

  setUp(() async {
    requests = [];
    sync = Map.of(syncOff);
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
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(storageChannel, null);
  });

  testWidgets('turning on makes a new task list named after the list', (
    tester,
  ) async {
    await http.runWithClient(() async {
      final changes = await pumpView(tester);
      final s = m.checklists.tasksSync;

      expect(find.text(s.newTaskList), findsOneWidget);
      expect(find.widgetWithText(TextField, 'Groceries'), findsOneWidget);
      expect(find.text(s.turnOff), findsNothing);

      await tester.tap(find.text(s.turnOn));
      await tester.pumpAndSettle();

      expect(jsonDecode(sent('PUT').body), {
        'taskListId': null,
        'newTaskListName': 'Groceries',
        'scope': 'all',
      });
      expect(changes.single.taskList?.name, 'Errands');
      expect(find.byType(TasksSyncView), findsNothing);
    }, server);
  });

  testWidgets('an existing task list and scope can be picked', (tester) async {
    await http.runWithClient(() async {
      await pumpView(tester);
      final s = m.checklists.tasksSync;

      await tester.tap(find.text(s.newTaskList));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Errands').last);
      await tester.pumpAndSettle();
      expect(find.text(s.newName), findsNothing);

      await tester.tap(find.text(s.scopeScheduled));
      await tester.pump();
      await tester.tap(find.text(s.turnOn));
      await tester.pumpAndSettle();

      expect(jsonDecode(sent('PUT').body), {
        'taskListId': 30,
        'scope': 'scheduled',
      });
    }, server);
  });

  testWidgets('turning off asks whether to keep the tasks', (tester) async {
    sync = syncOn(errands);
    await http.runWithClient(() async {
      final changes = await pumpView(tester);
      final s = m.checklists.tasksSync;

      expect(find.text(s.save), findsOneWidget);
      await tester.tap(find.text(s.turnOff));
      await tester.pumpAndSettle();
      expect(find.text(s.removeTasksHint), findsOneWidget);

      await tester.tap(find.text(s.keepTasks));
      await tester.pump();
      expect(find.text(s.keepTasksHint), findsOneWidget);
      await tester.tap(find.widgetWithText(FilledButton, s.turnOff));
      await tester.pumpAndSettle();

      expect(jsonDecode(sent('DELETE').body), {'keepTasks': true});
      expect(changes.single.enabled, isFalse);
    }, server);
  });

  testWidgets('a task list that is gone asks for another', (tester) async {
    sync = syncOn(null);
    await http.runWithClient(() async {
      await pumpView(tester);
      final s = m.checklists.tasksSync;

      expect(find.text(s.taskListGone), findsOneWidget);
      expect(find.text(s.newTaskList), findsOneWidget);
    }, server);
  });
}
