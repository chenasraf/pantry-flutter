import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:pantry_core/services/auth_service.dart';
import 'package:pantry_core/services/note_service.dart';
import 'package:pantry_core/sync/sync_manager.dart';
import 'package:pantry_core/sync/sync_op.dart';
import 'package:pantry/views/notes/notes_controller.dart';

import '../helpers/test_models.dart';

/// What a drag on the notes wall owes the server: the order it was dragged
/// into, and nothing for a note put back where it was.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const storageChannel = MethodChannel(
    'plugins.it_nomads.com/flutter_secure_storage',
  );
  final manager = SyncManager.instance;

  http.Client server() => MockClient((request) async {
    final body = request.url.path.endsWith('/notes')
        ? {
            'ocs': {
              'data': [
                makeNote(id: 1, houseId: 1, title: 'Groceries').toJson(),
                makeNote(id: 2, houseId: 1, title: 'Chores').toJson(),
              ],
            },
          }
        : {
            'ocs': {'data': {}},
          };
    return http.Response(
      jsonEncode(body),
      200,
      headers: {'content-type': 'application/json'},
    );
  });

  Future<NotesController> loaded() async {
    final controller = NotesController(houseId: 1);
    addTearDown(controller.dispose);
    await http.runWithClient(controller.load, server);
    return controller;
  }

  List<SyncOp> reorders() => [
    for (final op in manager.queuedOps)
      if (op.entity == SyncEntity.note && op.op == SyncOpKind.reorder) op,
  ];

  setUp(() async {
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
    await manager.reset();
    NoteService.instance.cache.clear();
    manager.setOnline(false);
  });

  tearDown(() async {
    await manager.reset();
    manager.setOnline(true);
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(storageChannel, null);
  });

  test('a note dragged onto another queues the new order', () async {
    final controller = await loaded();

    controller.startDrag(1);
    controller.hoverReorder(2);
    controller.endDrag();

    expect(controller.notes.map((n) => n.id), [2, 1]);
    expect(reorders().single.body['order'], [
      {'id': 2, 'sortOrder': 0},
      {'id': 1, 'sortOrder': 1},
    ]);
  });

  test('a note let go where it started queues nothing', () async {
    final controller = await loaded();

    controller.startDrag(1);
    controller.endDrag();

    expect(controller.draggingId, isNull);
    expect(reorders(), isEmpty);
  });
}
