import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

/// Where the app keeps its own files: caches, the sync queue, upload blobs.
///
/// This is the application support directory, never the documents directory.
/// On Linux and Windows the documents directory is the user's own Documents
/// folder, so app files there are clutter the user can move or delete by
/// mistake.
///
/// Installs up to 0.41.2 keep these files in the documents directory. The first
/// time a name is resolved, anything still there under that name is moved
/// across, so an offline change or a photo waiting to upload is not stranded.
class AppDataDir {
  AppDataDir._();

  static final Map<String, Future<void>> _moves = {};

  /// The absolute path of [name] inside the application support directory,
  /// after moving any copy left in the documents directory.
  static Future<String> path(String name) async {
    final dir = await getApplicationSupportDirectory();
    final target = '${dir.path}/$name';
    await (_moves[target] ??= _moveFromDocuments(name, target));
    return target;
  }

  static Future<void> _moveFromDocuments(String name, String target) async {
    try {
      await Directory(target).parent.create(recursive: true);
      final docs = await getApplicationDocumentsDirectory();
      final source = '${docs.path}/$name';
      if (File(source).absolute.path == File(target).absolute.path) return;

      switch (await FileSystemEntity.type(source, followLinks: false)) {
        case FileSystemEntityType.file:
          if (!await File(target).exists()) {
            await _moveFile(File(source), target);
          }
        case FileSystemEntityType.directory:
          await _moveDirectory(Directory(source), target);
        default:
          return;
      }
    } catch (e) {
      debugPrint('[AppDataDir] Failed to move $name: $e');
    }
  }

  /// Moves each file in [source] that [target] doesn't already hold, then
  /// removes [source] once it is empty. File by file rather than one rename,
  /// because [target] may already exist with newer files in it.
  static Future<void> _moveDirectory(Directory source, String target) async {
    await Directory(target).create(recursive: true);
    await for (final entity in source.list(followLinks: false)) {
      if (entity is! File) continue;
      final dest = '$target/${entity.uri.pathSegments.last}';
      if (await File(dest).exists()) continue;
      await _moveFile(entity, dest);
    }
    if (await source.list().isEmpty) await source.delete();
  }

  /// `rename` fails across filesystems (Documents on another drive or mount),
  /// so fall back to copying. The copy goes to a side file first: a crash
  /// mid-copy must not leave a truncated file at [dest], which would then
  /// shadow the intact original forever.
  static Future<void> _moveFile(File source, String dest) async {
    try {
      await source.rename(dest);
    } on FileSystemException {
      final partial = await source.copy('$dest.moving');
      await partial.rename(dest);
      await source.delete();
    }
  }

  @visibleForTesting
  static void resetForTest() => _moves.clear();
}
