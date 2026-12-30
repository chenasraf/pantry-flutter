import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantry_core/services/app_data_dir.dart';
import 'package:pantry_core/services/cache_store.dart';
import 'package:pantry_core/services/pending_upload_store.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const channel = MethodChannel('plugins.flutter.io/path_provider');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  late Directory root;
  late Directory documents;
  late Directory support;

  setUp(() {
    root = Directory.systemTemp.createTempSync('app_data_dir_test');
    documents = Directory('${root.path}/Documents')..createSync();
    support = Directory('${root.path}/support');
    messenger.setMockMethodCallHandler(channel, (call) async {
      return switch (call.method) {
        'getApplicationDocumentsDirectory' => documents.path,
        'getApplicationSupportDirectory' => support.path,
        _ => null,
      };
    });
    AppDataDir.resetForTest();
  });

  tearDown(() {
    messenger.setMockMethodCallHandler(channel, null);
    root.deleteSync(recursive: true);
  });

  test('a store writes to the support directory, not documents', () async {
    final store = CacheStore('fresh.json', durability: CacheDurability.queue);
    store.set('a', 1);
    await store.flush();

    expect(File('${support.path}/fresh.json').existsSync(), isTrue);
    expect(documents.listSync(), isEmpty);
  });

  test('a store left in documents is moved and keeps its data', () async {
    File('${documents.path}/sync_queue.json').writeAsStringSync('{"op":"x"}');

    final store = CacheStore('sync_queue.json');
    await store.load();

    expect(store.get<String>('op'), 'x');
    expect(File('${documents.path}/sync_queue.json').existsSync(), isFalse);
    expect(
      File('${support.path}/sync_queue.json').readAsStringSync(),
      '{"op":"x"}',
    );
  });

  test('a file already in the support directory wins over documents', () async {
    support.createSync();
    File('${support.path}/note_cache.json').writeAsStringSync('{"v":"new"}');
    File('${documents.path}/note_cache.json').writeAsStringSync('{"v":"old"}');

    final store = CacheStore('note_cache.json');
    await store.load();

    expect(store.get<String>('v'), 'new');
  });

  test('pending upload blobs are moved out of documents', () async {
    final legacy = Directory('${documents.path}/pending_uploads')..createSync();
    File('${legacy.path}/op-1').writeAsBytesSync([1, 2, 3]);

    final bytes = await PendingUploadStore.instance.read('op-1');

    expect(bytes, [1, 2, 3]);
    expect(legacy.existsSync(), isFalse);
    expect(File('${support.path}/pending_uploads/op-1').existsSync(), isTrue);
  });

  test('unrelated files in documents are left alone', () async {
    File('${documents.path}/thesis.docx').writeAsStringSync('mine');

    final store = CacheStore('house_cache.json');
    await store.load();

    expect(File('${documents.path}/thesis.docx').existsSync(), isTrue);
  });
}
