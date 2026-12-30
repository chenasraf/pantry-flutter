import 'dart:async';
import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:pantry_core/models/checklist.dart';
import 'package:pantry_core/models/house.dart';
import 'package:pantry_core/services/auth_service.dart';
import 'package:pantry_core/services/checklist_service.dart';
import 'package:pantry_core/services/server_version_service.dart';
import 'package:pantry_core/sync/sync_manager.dart';
import 'package:pantry_core/sync/sync_op.dart';
import 'package:pantry_core/utils/version.dart';
import 'package:pantry/views/checklists/checklists_controller.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const storageChannel = MethodChannel(
    'plugins.it_nomads.com/flutter_secure_storage',
  );
  final manager = SyncManager.instance;

  const groceries = 10;
  const hardware = 11;

  Map<String, dynamic> list(
    int id,
    String name, {
    String kind = 'checklist',
    String? ownerUid,
    int sortOrder = 0,
  }) => {
    'id': id,
    'houseId': 1,
    'name': name,
    'kind': kind,
    'icon': 'list',
    'sortOrder': sortOrder,
    'createdAt': 0,
    'updatedAt': 0,
    'isPrivate': ownerUid != null,
    'ownerUid': ownerUid,
  };

  late List<http.Request> requests;
  late Map<int, Map<String, dynamic>> lists;

  http.Client server() => MockClient((request) async {
    requests.add(request);
    final path = request.url.path;
    Object data = const <Object>[];
    final privacy = RegExp(r'/lists/(\d+)/privacy$').firstMatch(path);
    final owner = RegExp(r'/lists/(\d+)/owner$').firstMatch(path);
    if (request.method == 'PUT' && privacy != null) {
      final id = int.parse(privacy.group(1)!);
      final body = jsonDecode(request.body) as Map<String, dynamic>;
      final updated = list(
        id,
        lists[id]!['name'] as String,
        ownerUid: body['private'] == true ? 'alice' : null,
      );
      lists[id] = updated;
      data = updated;
    } else if (request.method == 'PUT' && owner != null) {
      final id = int.parse(owner.group(1)!);
      final body = jsonDecode(request.body) as Map<String, dynamic>;
      data = list(
        id,
        lists[id]!['name'] as String,
        ownerUid: body['ownerUid'] as String,
      );
      // The caller no longer sees a list given to someone else.
      lists.remove(id);
    } else if (request.method == 'POST' && path.endsWith('/houses/1/lists')) {
      final body = jsonDecode(request.body) as Map<String, dynamic>;
      data = list(
        50,
        body['name'] as String,
        ownerUid: body['private'] == true ? 'alice' : null,
      );
    } else if (request.method != 'GET') {
      throw http.ClientException('offline', request.url);
    } else if (path.endsWith('/prefs')) {
      data = <String, dynamic>{};
    } else if (path.endsWith('/houses/1/lists')) {
      data = lists.values.toList();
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

  Future<void> withServer(Future<void> Function() body) =>
      http.runWithClient(body, server);

  Future<void> quiesce(WidgetTester tester) async {
    unawaited(manager.reset());
    await tester.pump(const Duration(seconds: 1));
  }

  void seedVersion(String version) => ServerVersionService.instance.debugSeed(
    pantryVersion: Version.parse(version),
  );

  setUp(() async {
    requests = [];
    lists = {
      groceries: list(groceries, 'Groceries'),
      hardware: list(hardware, 'Hardware', sortOrder: 1),
    };
    seedVersion('0.42.0');
    ChecklistService.instance.cacheListsOfEveryKind(1, const []);
    ChecklistService.instance.selectedListId = null;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(storageChannel, (call) async {
          final args = (call.arguments as Map?) ?? const {};
          const credentials = {
            'nextcloud_credentials':
                '{"serverUrl":"https://cloud.example.com",'
                '"loginName":"alice","appPassword":"secret"}',
          };
          if (call.method == 'read') return credentials[args['key']];
          if (call.method == 'readAll') return credentials;
          return null;
        });
    await AuthService.instance.loadCredentials();
    unawaited(manager.reset());
  });

  tearDown(() {
    unawaited(manager.reset());
    ServerVersionService.instance.debugSeed();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(storageChannel, null);
  });

  Future<ChecklistsController> loaded(
    WidgetTester tester, {
    bool isAdmin = false,
  }) async {
    final controller = ChecklistsController(houseId: 1)
      ..permissions = HousePermissions.unrestricted.withAdmin(isAdmin);
    addTearDown(controller.dispose);
    await controller.load();
    await tester.pump();
    return controller;
  }

  ChecklistList byId(ChecklistsController c, int id) =>
      c.lists.singleWhere((l) => l.id == id);

  group('ChecklistList privacy', () {
    test('reads the owner of a private list', () {
      final parsed = ChecklistList.fromJson(
        list(groceries, 'Groceries', ownerUid: 'alice'),
      );
      expect(parsed.isPrivate, isTrue);
      expect(parsed.ownerUid, 'alice');
      expect(parsed.isOwnedBy('alice'), isTrue);
      expect(parsed.isOwnedBy('bob'), isFalse);
      expect(ChecklistList.fromJson(parsed.toJson()).ownerUid, 'alice');
    });

    test('lists from older servers are house lists', () {
      final json = list(groceries, 'Groceries')
        ..remove('isPrivate')
        ..remove('ownerUid');
      expect(ChecklistList.fromJson(json).isPrivate, isFalse);
    });

    test('only the owner or an admin on a house list manages privacy', () {
      final private = ChecklistList.fromJson(
        list(groceries, 'Groceries', ownerUid: 'alice'),
      );
      final house = ChecklistList.fromJson(list(hardware, 'Hardware'));

      expect(private.canManagePrivacy(uid: 'alice', isAdmin: false), isTrue);
      expect(private.canManagePrivacy(uid: 'bob', isAdmin: true), isFalse);
      expect(house.canManagePrivacy(uid: 'bob', isAdmin: true), isTrue);
      expect(house.canManagePrivacy(uid: 'alice', isAdmin: false), isFalse);

      seedVersion('0.41.0');
      expect(house.canManagePrivacy(uid: 'bob', isAdmin: true), isFalse);
    });

    test('links join house lists, or lists private to the same person', () {
      ChecklistList of(int id, String? owner) =>
          ChecklistList.fromJson(list(id, 'L$id', ownerUid: owner));

      expect(of(1, null).sharesOwnerWith(of(2, null)), isTrue);
      expect(of(1, 'alice').sharesOwnerWith(of(2, 'alice')), isTrue);
      expect(of(1, 'alice').sharesOwnerWith(of(2, null)), isFalse);
      expect(of(1, 'alice').sharesOwnerWith(of(2, 'bob')), isFalse);
    });
  });

  test('effective permissions carry whether the user is an admin', () {
    seedVersion('0.42.0');
    final house = House.fromJson({
      'id': 1,
      'name': 'Home',
      'ownerUid': 'alice',
      'role': 'admin',
      'isAdmin': true,
      'permissions': <String, dynamic>{},
      'createdAt': 0,
      'updatedAt': 0,
    });
    expect(house.effectivePermissions.isAdmin, isTrue);
    expect(house.effectivePermissions, house.effectivePermissions);
  });

  testWidgets('a private list is created private to its creator', (
    tester,
  ) async {
    await withServer(() async {
      final controller = await loaded(tester);

      final created = await controller.createList(
        name: 'Gifts',
        isPrivate: true,
      );

      expect(created.isPrivate, isTrue);
      expect(created.ownerUid, 'alice');
      final op = manager.queueForTest.all().single;
      expect(op.op, SyncOpKind.create);
      expect(op.body['private'], isTrue);

      await quiesce(tester);
    });
  });

  testWidgets('older servers never get a private create', (tester) async {
    seedVersion('0.41.0');
    await withServer(() async {
      final controller = await loaded(tester);

      final created = await controller.createList(
        name: 'Gifts',
        isPrivate: true,
      );

      expect(created.isPrivate, isFalse);
      expect(
        manager.queueForTest.all().single.body,
        isNot(contains('private')),
      );

      await quiesce(tester);
    });
  });

  testWidgets('creating sends the private flag to the server', (tester) async {
    await withServer(() async {
      final created = await ChecklistService.instance.createList(
        1,
        name: 'Gifts',
        isPrivate: true,
      );

      final call = requests.singleWhere((r) => r.method == 'POST');
      expect(jsonDecode(call.body), {'name': 'Gifts', 'private': true});
      expect(created.ownerUid, 'alice');
    });
  });

  testWidgets('an admin takes a house list private', (tester) async {
    await withServer(() async {
      final controller = await loaded(tester, isAdmin: true);
      expect(controller.canManagePrivacy(byId(controller, hardware)), isTrue);
      requests.clear();

      await controller.setListPrivacy(byId(controller, hardware), true);

      final call = requests.singleWhere((r) => r.method == 'PUT');
      expect(call.url.path, endsWith('/houses/1/lists/$hardware/privacy'));
      expect(jsonDecode(call.body), {'private': true});
      expect(byId(controller, hardware).isOwnedBy('alice'), isTrue);

      await quiesce(tester);
    });
  });

  testWidgets('giving the open list away leaves it and steps to another', (
    tester,
  ) async {
    lists[groceries] = list(groceries, 'Groceries', ownerUid: 'alice');
    await withServer(() async {
      final controller = await loaded(tester);
      await controller.selectList(byId(controller, groceries));
      expect(controller.canManagePrivacy(byId(controller, groceries)), isTrue);
      requests.clear();

      await controller.giveList(byId(controller, groceries), 'bob');

      final call = requests.singleWhere((r) => r.method == 'PUT');
      expect(call.url.path, endsWith('/houses/1/lists/$groceries/owner'));
      expect(jsonDecode(call.body), {'ownerUid': 'bob'});
      expect(controller.lists.map((l) => l.id), [hardware]);
      expect(controller.currentList?.id, hardware);

      await quiesce(tester);
    });
  });
}
