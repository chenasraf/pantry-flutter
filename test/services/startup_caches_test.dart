import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:pantry/services/startup_caches.dart';

/// Stores that are loaded by their owner rather than at startup, so they are
/// exempt from [startupCaches].
const _loadedByOwner = {
  'sync_queue.json': 'SyncManager.init',
  'sync_id_remap.json': 'SyncManager.init',
  'capabilities_cache.json': 'ServerVersionService.loadCached',
  'wear_pairing.json': 'WearPairingHost.init',
  'mirror_cache.json': 'watch only, loaded by pantry_wear',
};

final _declaration = RegExp(r"CacheStore\(\s*'([^']+)'");

/// Every store file name declared in the phone app and the shared core.
Set<String> _declaredStores() => {
  for (final root in ['lib', 'packages/pantry_core/lib'])
    for (final file in Directory(root).listSync(recursive: true))
      if (file is File && file.path.endsWith('.dart'))
        for (final match in _declaration.allMatches(file.readAsStringSync()))
          match.group(1)!,
};

void main() {
  test('every service cache is loaded at startup or by its owner', () {
    final loaded = {for (final cache in startupCaches) cache.fileName};
    final missing = _declaredStores().difference(loaded)
      ..removeAll(_loadedByOwner.keys);

    expect(
      missing,
      isEmpty,
      reason:
          'A cache that is never loaded reads empty after a cold start. Add '
          'it to startupCaches, or to _loadedByOwner if its owner loads it.',
    );
  });

  test('the owner-loaded exemptions all name a declared store', () {
    expect(_declaredStores(), containsAll(_loadedByOwner.keys));
  });
}
