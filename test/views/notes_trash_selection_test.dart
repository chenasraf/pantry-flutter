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

/// What selecting in the notes trash does: the selection starts fresh in the
/// trash, and restoring or deleting acts on exactly what was picked.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const storageChannel = MethodChannel(
    'plugins.it_nomads.com/flutter_secure_storage',
  );
  final manager = SyncManager.instance;

  http.Client server() => MockClient((request) async {
    final body = request.url.path.endsWith('/notes/trash')
        ? {
            'ocs': {
              'data': [
                makeNote(id: 1, houseId: 1, title: 'Groceries').toJson(),
                makeNote(id: 2, houseId: 1, title: 'Chores').toJson(),
                makeNote(id: 3, houseId: 1, title: 'Packing').toJson(),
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

  Future<NotesController> inTrash() async {
    final controller = NotesController(houseId: 1);
    addTearDown(controller.dispose);
    await http.runWithClient(() => controller.setTrashMode(true), server);
    return controller;
  }

  List<int?> queued(SyncOpKind kind) => [
    for (final op in manager.queuedOps)
      if (op.entity == SyncEntity.note && op.op == kind) op.entityId,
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

  test('entering the trash starts with nothing selected', () async {
    final controller = NotesController(houseId: 1);
    addTearDown(controller.dispose);
    controller.selectAll([7]);

    await http.runWithClient(() => controller.setTrashMode(true), server);

    expect(controller.selectMode, isFalse);
    expect(controller.selected, isEmpty);
  });

  test('restoring the selection restores only what was picked', () async {
    final controller = await inTrash();
    controller.selectAll([1, 3]);

    await controller.restoreSelected();

    expect(queued(SyncOpKind.restore), unorderedEquals([1, 3]));
    expect(controller.trashed.map((n) => n.id), [2]);
    expect(controller.selectMode, isFalse);
  });

  test('deleting the selection forever deletes only what was picked', () async {
    final controller = await inTrash();
    controller.selectAll([2]);

    await controller.permanentlyDeleteSelected();

    expect(queued(SyncOpKind.permanentDelete), [2]);
    expect(controller.trashed.map((n) => n.id), [1, 3]);
  });
}
