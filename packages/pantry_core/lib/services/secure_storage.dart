import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// The one secure-storage handle every caller shares.
///
/// `resetOnError` is off. Left at the plugin's default, Android answers any
/// decrypt or migration fault by deleting every key the app owns — the login
/// and all ~35 preferences, including the pinned certificates that a
/// self-signed server needs to be reachable at all. A read that fails throws
/// instead, and callers degrade to "nothing stored yet": the store is left
/// intact and the user sees the sign-in screen rather than a reset app.
const secureStorage = FlutterSecureStorage(
  aOptions: AndroidOptions(resetOnError: false),
);

/// Shares the plugin's native store with [secureStorage]. Its first call
/// initializes that store, and with `resetOnError` on a key that no longer
/// opens it wipes the data and the key and starts over.
const _resettingStorage = FlutterSecureStorage(
  aOptions: AndroidOptions(resetOnError: true),
);

/// Wipes the store if the plugin reports its data can't be decrypted, and
/// returns whether it did.
///
/// Android keeps the store's key in the Keystore, which neither a backup
/// restore nor a device transfer carries over, so data that arrives that way
/// stays undecryptable and every write fails until it is gone. Only a sign-in
/// calls this: a store that could still be read would have kept the user
/// signed in, so nothing readable is lost. Other platforms never report it.
Future<bool> resetUnreadableSecureStorage() async {
  try {
    final status = await secureStorage.checkUpgradeStatus();
    if (status.state != SecureStorageUpgradeState.legacyDataUnreadable) {
      debugPrint('[SecureStorage] Not resetting: $status');
      return false;
    }
    debugPrint('[SecureStorage] Resetting unreadable store: $status');
    await _resettingStorage.deleteAll();
    return true;
  } catch (e) {
    debugPrint('[SecureStorage] Reset failed: $e');
    return false;
  }
}
