import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pantry/widgets/share_editor_dialog.dart';
import 'package:pantry_core/models/checklist.dart';
import 'package:pantry_core/models/note.dart';
import 'package:pantry_core/models/photo.dart';
import 'package:pantry_core/models/share.dart';
import 'package:pantry_core/services/auth_service.dart';
import 'package:pantry_core/services/server_version_service.dart';
import 'package:pantry_core/utils/version.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const storageChannel = MethodChannel(
    'plugins.it_nomads.com/flutter_secure_storage',
  );

  void seedVersion(String version) => ServerVersionService.instance.debugSeed(
    pantryVersion: Version.parse(version),
  );

  Map<String, dynamic> member(int id, String uid, String name) => {
    'id': id,
    'houseId': 1,
    'userId': uid,
    'displayName': name,
    'role': 'member',
    'joinedAt': 0,
  };

  Map<String, dynamic> share(String uid, String permission) => {
    'id': uid.hashCode,
    'houseId': 1,
    'entityType': 'note',
    'entityId': 7,
    'sharedWithUid': uid,
    'permission': permission,
    'createdBy': 'alice',
    'createdAt': 0,
    'updatedAt': 0,
  };

  late List<http.Request> requests;
  late List<Map<String, dynamic>> shares;
  late int putStatus;

  http.Client server() => MockClient((request) async {
    requests.add(request);
    final path = request.url.path;
    Object? data;
    var status = 200;
    if (path.endsWith('/houses/1/members')) {
      data = [
        member(1, 'alice', 'Alice'),
        member(2, 'bob', 'Bob'),
        member(3, 'carol', 'Carol'),
      ];
    } else if (path.endsWith('/houses/1/shares/note/7')) {
      if (request.method == 'PUT') {
        status = putStatus;
        data = {'success': status == 200};
      } else {
        data = shares;
      }
    }
    return http.Response(
      jsonEncode({
        'ocs': {
          'meta': {'status': 'ok', 'statuscode': status, 'message': 'OK'},
          'data': data,
        },
      }),
      status,
      headers: {'content-type': 'application/json'},
    );
  });

  setUp(() async {
    requests = [];
    shares = [share('bob', 'edit')];
    putStatus = 200;
    seedVersion('0.42.0');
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
  });

  tearDown(() {
    ServerVersionService.instance.debugSeed();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(storageChannel, null);
  });

  group('who may manage shares', () {
    ChecklistList list({String? owner}) => ChecklistList.fromJson({
      'id': 10,
      'houseId': 1,
      'name': 'Groceries',
      'kind': 'checklist',
      'icon': 'list',
      'sortOrder': 0,
      'createdAt': 0,
      'updatedAt': 0,
      'isPrivate': owner != null,
      'ownerUid': owner,
    });

    test('a private list: its owner only, never an admin', () {
      expect(
        list(owner: 'alice').canManageShares(uid: 'alice', isAdmin: false),
        isTrue,
      );
      expect(
        list(owner: 'alice').canManageShares(uid: 'bob', isAdmin: true),
        isFalse,
      );
    });

    test('a house list: admins only', () {
      expect(list().canManageShares(uid: 'bob', isAdmin: true), isTrue);
      expect(list().canManageShares(uid: 'bob', isAdmin: false), isFalse);
    });

    test('notes and photos: an admin or whoever added them', () {
      final note = Note.fromJson({
        'id': 7,
        'houseId': 1,
        'title': 'Wi-Fi',
        'createdBy': 'alice',
        'sortOrder': 0,
        'createdAt': 0,
        'updatedAt': 0,
      });
      final photo = Photo.fromJson({
        'id': 8,
        'houseId': 1,
        'fileId': 80,
        'uploadedBy': 'alice',
        'sortOrder': 0,
        'createdAt': 0,
        'updatedAt': 0,
      });
      expect(note.canManageShares(uid: 'alice', isAdmin: false), isTrue);
      expect(note.canManageShares(uid: 'bob', isAdmin: true), isTrue);
      expect(note.canManageShares(uid: 'bob', isAdmin: false), isFalse);
      expect(photo.canManageShares(uid: 'alice', isAdmin: false), isTrue);
      expect(photo.canManageShares(uid: 'bob', isAdmin: false), isFalse);
    });

    test('photo folders: admins only', () {
      final folder = PhotoFolder.fromJson({
        'id': 3,
        'houseId': 1,
        'name': 'Receipts',
        'sortOrder': 0,
        'createdAt': 0,
        'updatedAt': 0,
      });
      expect(folder.canManageShares(isAdmin: true), isTrue);
      expect(folder.canManageShares(isAdmin: false), isFalse);
    });

    test('servers without sharing offer it to no one', () {
      seedVersion('0.19.0');
      expect(list().canManageShares(uid: 'bob', isAdmin: true), isFalse);
    });
  });

  Future<void> openEditor(WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => showShareEditor(
              context,
              houseId: 1,
              entity: ShareEntity.note,
              entityId: 7,
            ),
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  Map<String, dynamic> lastPut() =>
      jsonDecode(requests.lastWhere((r) => r.method == 'PUT').body)
          as Map<String, dynamic>;

  testWidgets('shows who it is shared with and saves the whole set', (
    tester,
  ) async {
    await http.runWithClient(() async {
      await openEditor(tester);
      expect(find.text('Bob'), findsOneWidget);
      expect(find.text('Can edit'), findsOneWidget);

      await tester.tap(find.text('Add a person'));
      await tester.pumpAndSettle();
      // The signed-in user and Bob, who already has it, aren't offered.
      expect(find.text('Alice'), findsNothing);
      expect(find.text('Bob'), findsOneWidget);
      await tester.tap(find.text('Carol'));
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Stop sharing with Bob'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      expect(lastPut(), {
        'shares': [
          {'uid': 'carol', 'permission': 'view'},
        ],
      });
      expect(find.text('Shared with'), findsNothing);
    }, server);
  });

  testWidgets('a refused save keeps the editor open', (tester) async {
    putStatus = 403;
    await http.runWithClient(() async {
      await openEditor(tester);
      await tester.tap(find.text('Can edit'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Can view').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      expect(lastPut(), {
        'shares': [
          {'uid': 'bob', 'permission': 'view'},
        ],
      });
      expect(find.text('Shared with'), findsOneWidget);
    }, server);
  });

  testWidgets('nothing to save until something changes', (tester) async {
    await http.runWithClient(() async {
      await openEditor(tester);
      final save = tester.widget<FilledButton>(
        find.widgetWithText(FilledButton, 'Save'),
      );
      expect(save.onPressed, isNull);
    }, server);
  });
}
