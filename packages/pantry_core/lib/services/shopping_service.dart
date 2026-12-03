import 'dart:convert';

import 'package:pantry_core/models/checklist.dart';
import 'package:pantry_core/models/shopping_history_row.dart';
import 'package:pantry_core/models/shopping_presence_entry.dart';
import 'package:pantry_core/models/shopping_reminder.dart';
import 'package:pantry_core/models/shopping_put_away.dart';
import 'package:pantry_core/models/shopping_review.dart';
import 'package:pantry_core/models/shopping_session.dart';
import 'package:pantry_core/models/shopping_undo.dart';
import 'package:pantry_core/services/api_client.dart';
import 'package:pantry_core/services/cache_store.dart';
import 'package:pantry_core/services/server_version_service.dart';

/// Whether the server can shop every chosen store as one combined list
/// ([ShoppingSession.allStores]) and syncs the `shopAllStores` pref.
bool get supportsShopAllStores => isServerPantryVersion('>=', '0.38.0');

/// Scope of a history query: the caller's own trips, or every visible trip in
/// the house (housemates' private trips excluded server-side).
enum ShoppingHistoryScope {
  mine('mine'),
  house('house');

  const ShoppingHistoryScope(this.wire);
  final String wire;
}

/// Singleton wrapping the 23 Shopping Mode endpoints via [ApiClient.instance].
/// Mirrors [StoreService]. Presence is polled and never cached; reminders and
/// the live session's items are cached so a trip survives a dead link.
class ShoppingService {
  ShoppingService._();
  static final ShoppingService instance = ShoppingService._();

  final cache = CacheStore('shopping_cache.json');

  static const _sessionItemsPrefix = 'sessionItems';
  static const _sessionKey = 'currentSession';

  ApiClient get _api => ApiClient.instance;

  String _base(int houseId) => '/houses/$houseId/shopping';

  // -- Sessions --------------------------------------------------------------

  /// The live session as the last read left it, or null when the last read
  /// found none.
  ///
  /// A trip is otherwise only discoverable online, which on a device whose
  /// process dies constantly means a cold start with no signal drops the
  /// shopper out of a trip they are standing in the middle of.
  ShoppingSession? getCachedSession() {
    final raw = cache.getObject(_sessionKey);
    return raw == null ? null : ShoppingSession.fromJson(raw);
  }

  /// Record what the live session is, or that there is none. Clearing it takes
  /// the trip's items with it: a closed trip's list is never read again, and
  /// leaving it would let a later trip's cache miss fall back onto it.
  void cacheSession(ShoppingSession? session) {
    if (session == null) {
      if (cache.getObject(_sessionKey) == null) return;
      cache.removeKey(_sessionKey);
      cache.removeKeyed(_sessionItemsPrefix);
      return;
    }
    cache.set(_sessionKey, session.toJson());
  }

  /// (1) Global discovery of the caller's single live session, or null when
  /// idle. Not house-scoped; the returned session carries its own `houseId`.
  /// Safe to call on launch and before the start screen — no side effects.
  ///
  /// Resolves to the caller's own trip, else the one they joined — so the
  /// session is not necessarily theirs. Check [ShoppingSession.isStartedBy]
  /// before offering anything only its starter may do.
  Future<ShoppingSession?> getCurrentSession() async {
    final session = await _api.get<dynamic, ShoppingSession?>(
      '/shopping/sessions/current',
      fromJson: _sessionOrNull,
    );
    cacheSession(session);
    return session;
  }

  /// (2) Create a session over the given scope. Sessions start public; toggle
  /// privacy later via [setPrivacy]. Throws [ShoppingSessionConflict] (from a
  /// 409) carrying the existing live session when one is already in progress.
  ///
  /// [itemIds] narrows the trip to those items, skipping everything else in
  /// scope onto the Removed list, from where the shopper can pull any of it
  /// back mid-shop. An empty or null list means "shop everything", so a trip
  /// covering no items at all has no representation — callers must refuse to
  /// start one rather than sending `[]`.
  Future<ShoppingSession> createSession(
    int houseId, {
    required List<int> listIds,
    required List<int> storeIds,
    bool includeUnassigned = true,
    bool allStores = false,
    List<int>? itemIds,
  }) async {
    try {
      return await _api.post<Map<String, dynamic>, ShoppingSession>(
        '${_base(houseId)}/sessions',
        body: {
          'listIds': listIds,
          'storeIds': storeIds,
          'includeUnassigned': includeUnassigned,
          if (allStores) 'allStores': true,
          if (itemIds != null && itemIds.isNotEmpty) 'itemIds': itemIds,
        },
        fromJson: ShoppingSession.fromJson,
      );
    } on ApiException catch (e) {
      final existing = _sessionFromErrorBody(e);
      if (e.statusCode == 409 && existing != null) {
        throw ShoppingSessionConflict(existing);
      }
      rethrow;
    }
  }

  /// (2a) Join a housemate's live trip instead of starting a parallel one:
  /// same items, same check log, and whoever ends it ends it for everyone.
  /// Idempotent, so a double tap cannot fail.
  ///
  /// Throws [ShoppingSessionConflict] (from a 409) carrying the caller's own
  /// live trip — end that first — or the target trip when it has closed. A
  /// private trip is hidden from housemates and 404s.
  Future<ShoppingSession> joinSession(int houseId, int sessionId) async {
    try {
      final session = await _api.post<Map<String, dynamic>, ShoppingSession>(
        '${_base(houseId)}/sessions/$sessionId/join',
        fromJson: ShoppingSession.fromJson,
      );
      cacheSession(session);
      return session;
    } on ApiException catch (e) {
      final existing = _sessionFromErrorBody(e);
      if (e.statusCode == 409 && existing != null) {
        throw ShoppingSessionConflict(existing);
      }
      rethrow;
    }
  }

  /// (2b) Step out of a trip without ending it for the others. The shopper who
  /// started it cannot leave — closing is their only way out — so gate the
  /// affordance on [ShoppingSession.isStartedBy].
  Future<void> leaveSession(int houseId, int sessionId) async {
    await _api.post<Map<String, dynamic>, void>(
      '${_base(houseId)}/sessions/$sessionId/leave',
      fromJson: (_) {},
    );
    cacheSession(null);
  }

  /// (3) Move to [storeId] (must be one of the session's stores). Sets
  /// `activeStoreId` and returns the updated session.
  Future<ShoppingSession> advance(
    int houseId,
    int sessionId, {
    required int storeId,
  }) async {
    final session = await _api.post<Map<String, dynamic>, ShoppingSession>(
      '${_base(houseId)}/sessions/$sessionId/advance',
      body: {'storeId': storeId},
      fromJson: ShoppingSession.fromJson,
    );
    cacheSession(session);
    return session;
  }

  /// (4) Close the session (irreversible). Throws [ShoppingSessionConflict]
  /// (from a 409) carrying the already-closed session when called twice.
  /// [putAway] moves bought items to the inventories picked in the review;
  /// items it leaves out keep what their tick restocked.
  Future<ShoppingSession> close(
    int houseId,
    int sessionId, {
    List<PutAwayEntry> putAway = const [],
  }) async {
    try {
      final session = await _api.post<Map<String, dynamic>, ShoppingSession>(
        '${_base(houseId)}/sessions/$sessionId/close',
        body: putAway.isEmpty
            ? null
            : {
                'putAway': [for (final e in putAway) e.toJson()],
              },
        fromJson: ShoppingSession.fromJson,
      );
      cacheSession(null);
      return session;
    } on ApiException catch (e) {
      final existing = _sessionFromErrorBody(e);
      if (e.statusCode == 409 && existing != null) {
        // Already closed is closed: the cached trip is as stale as the caller's.
        cacheSession(null);
        throw ShoppingSessionConflict(existing);
      }
      rethrow;
    }
  }

  /// (4a) Cancel the trip for everyone on it: it ends with nothing checked on
  /// it reaching the lists and no stock changed. Sent directly, never queued —
  /// a 409 means a housemate finished it first and their checks went through,
  /// which the shopper has to be told rather than have replayed later.
  /// Throws [ShoppingSessionConflict] carrying the already-ended session.
  Future<ShoppingSession> abort(int houseId, int sessionId) async {
    try {
      final session = await _api.post<Map<String, dynamic>, ShoppingSession>(
        '${_base(houseId)}/sessions/$sessionId/abort',
        fromJson: ShoppingSession.fromJson,
      );
      cacheSession(null);
      return session;
    } on ApiException catch (e) {
      final existing = _sessionFromErrorBody(e);
      if (e.statusCode == 409 && existing != null) {
        cacheSession(null);
        throw ShoppingSessionConflict(existing);
      }
      rethrow;
    }
  }

  /// (5) Toggle whether the session is hidden from housemates' presence and
  /// house-scoped history.
  Future<ShoppingSession> setPrivacy(
    int houseId,
    int sessionId, {
    required bool isPrivate,
  }) async {
    final session = await _api.patch<Map<String, dynamic>, ShoppingSession>(
      '${_base(houseId)}/sessions/$sessionId/privacy',
      body: {'isPrivate': isPrivate},
      fromJson: ShoppingSession.fromJson,
    );
    cacheSession(session);
    return session;
  }

  /// (6) Set the session-level billed total (storeless grand-total fallback).
  Future<ShoppingSession> setSessionBilled(
    int houseId,
    int sessionId, {
    double? billedTotal,
    String? billedCurrency,
  }) async {
    final session = await _api.patch<Map<String, dynamic>, ShoppingSession>(
      '${_base(houseId)}/sessions/$sessionId',
      body: {'billedTotal': billedTotal, 'billedCurrency': billedCurrency},
      fromJson: ShoppingSession.fromJson,
    );
    cacheSession(session);
    return session;
  }

  /// (7) Set a per-store billed total (the actual paid at that store's till).
  Future<ShoppingSession> setStoreBilled(
    int houseId,
    int sessionId,
    int storeId, {
    double? billedTotal,
    String? billedCurrency,
  }) async {
    final session = await _api.patch<Map<String, dynamic>, ShoppingSession>(
      '${_base(houseId)}/sessions/$sessionId/stores/$storeId',
      body: {'billedTotal': billedTotal, 'billedCurrency': billedCurrency},
      fromJson: ShoppingSession.fromJson,
    );
    cacheSession(session);
    return session;
  }

  // -- Items -----------------------------------------------------------------

  List<ListItem>? getCachedItems(int sessionId) =>
      cache.getKeyedList(_sessionItemsPrefix, '$sessionId', ListItem.fromJson);

  /// A user has one live session at a time, so caching a second one's items
  /// would only ever be a closed trip nothing will read again — the snapshot
  /// replaces rather than accumulates.
  void cacheItems(int sessionId, List<ListItem> items) {
    cache.removeKeyed(_sessionItemsPrefix, keepKey: '$sessionId');
    cache.setKeyedList(_sessionItemsPrefix, '$sessionId', items, (i) {
      return i.toJson();
    });
  }

  /// (8) The flat, ordered, store-narrowed list of what to buy now (unchecked
  /// & in-scope). Client groups by category. Re-query each poll.
  Future<List<ListItem>> getItems(int houseId, int sessionId) async {
    final items = await _api.get<List, List<ListItem>>(
      '${_base(houseId)}/sessions/$sessionId/items',
      fromJson: (data) => data
          .map((e) => ListItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
    cacheItems(sessionId, items);
    return items;
  }

  /// (9) Mark an item bought — an explicit action, not a field edit. Returns
  /// what the tick did to stock; re-fetch [getItems] to reconcile the list.
  Future<ShoppingCheckResult> checkItem(
    int houseId,
    int sessionId,
    int itemId,
  ) async {
    return _api.post<Map<String, dynamic>, ShoppingCheckResult>(
      '${_base(houseId)}/sessions/$sessionId/items/$itemId/check',
      fromJson: ShoppingCheckResult.fromJson,
    );
  }

  /// (10) Reverse a check, taking back what it restocked. Re-fetch
  /// [getItems] to reconcile the list.
  Future<ShoppingCheckResult> uncheckItem(
    int houseId,
    int sessionId,
    int itemId,
  ) async {
    return _api.post<Map<String, dynamic>, ShoppingCheckResult>(
      '${_base(houseId)}/sessions/$sessionId/items/$itemId/uncheck',
      fromJson: ShoppingCheckResult.fromJson,
    );
  }

  /// (10a) Remove an item from this trip only — it drops off the shopping list
  /// but stays on the checklist (not deleted, not checked). Reversible via
  /// [unskipItem]. Idempotent; returns only success. [getItems] already
  /// excludes skipped items server-side.
  Future<void> skipItem(int houseId, int sessionId, int itemId) async {
    await _api.post<Map<String, dynamic>, void>(
      '${_base(houseId)}/sessions/$sessionId/items/$itemId/skip',
      fromJson: (_) {},
    );
  }

  /// (10b) Undo a skip — the item returns to the trip's list in its sorted
  /// position. Idempotent; returns only success, so re-fetch [getItems].
  Future<void> unskipItem(int houseId, int sessionId, int itemId) async {
    await _api.post<Map<String, dynamic>, void>(
      '${_base(houseId)}/sessions/$sessionId/items/$itemId/unskip',
      fromJson: (_) {},
    );
  }

  /// (10c) The items skipped from this trip — flat, name-sorted, prices
  /// attached. Durable source for the "Removed" section so removals survive
  /// across restarts ([getItems] excludes skipped items). Same [ListItem]
  /// shape as the live list.
  Future<List<ListItem>> getRemovedItems(int houseId, int sessionId) {
    return _api.get<List, List<ListItem>>(
      '${_base(houseId)}/sessions/$sessionId/items/removed',
      fromJson: (data) => data
          .map((e) => ListItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  // -- Review / done-today ---------------------------------------------------

  /// (11) The bought log grouped by store (server-computed, authoritative).
  Future<ShoppingReview> getReview(int houseId, int sessionId) {
    return _api.get<Map<String, dynamic>, ShoppingReview>(
      '${_base(houseId)}/sessions/$sessionId/review',
      fromJson: ShoppingReview.fromJson,
    );
  }

  /// (12) My check-log for today (my timezone), house-scoped. Polled in the
  /// dense view's Done-today drawer.
  Future<ShoppingDoneToday> getDoneToday(int houseId) {
    return _api.get<Map<String, dynamic>, ShoppingDoneToday>(
      '${_base(houseId)}/sessions/done-today',
      fromJson: ShoppingDoneToday.fromJson,
    );
  }

  // -- Presence --------------------------------------------------------------

  /// (13) Stamp liveness and get the current house presence in one round-trip.
  /// Called ~1 min by an active shopper; pause on blur, fire on refocus.
  Future<List<ShoppingPresenceEntry>> heartbeat(int houseId) {
    return _api.post<List, List<ShoppingPresenceEntry>>(
      '${_base(houseId)}/presence/heartbeat',
      fromJson: _parsePresence,
    );
  }

  /// (14) Read-only house presence; needs no live session (someone at home can
  /// watch who's out).
  Future<List<ShoppingPresenceEntry>> getPresence(int houseId) {
    return _api.get<List, List<ShoppingPresenceEntry>>(
      '${_base(houseId)}/presence',
      fromJson: _parsePresence,
    );
  }

  // -- Reminders -------------------------------------------------------------

  List<ShoppingReminder>? getCachedReminders(int houseId) =>
      cache.getKeyedList('reminders', '$houseId', ShoppingReminder.fromJson);

  /// (15) List the house's reminders (all moments, all enabled states).
  Future<List<ShoppingReminder>> getReminders(int houseId) async {
    final reminders = await _api.get<List, List<ShoppingReminder>>(
      '${_base(houseId)}/reminders',
      fromJson: (data) => data
          .map((e) => ShoppingReminder.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
    cache.setKeyedList('reminders', '$houseId', reminders, (r) => r.toJson());
    return reminders;
  }

  /// (16) Create a reminder at a moment.
  Future<ShoppingReminder> createReminder(
    int houseId, {
    required String text,
    required ShoppingReminderMoment showOn,
    bool? enabled,
  }) {
    return _api.post<Map<String, dynamic>, ShoppingReminder>(
      '${_base(houseId)}/reminders',
      body: {'text': text, 'showOn': showOn.wire, 'enabled': ?enabled},
      fromJson: ShoppingReminder.fromJson,
    );
  }

  /// (17) Edit a reminder's text, moment, enabled state, or position.
  Future<ShoppingReminder> updateReminder(
    int houseId,
    int reminderId, {
    String? text,
    ShoppingReminderMoment? showOn,
    bool? enabled,
    int? position,
  }) {
    return _api.patch<Map<String, dynamic>, ShoppingReminder>(
      '${_base(houseId)}/reminders/$reminderId',
      body: {
        'text': ?text,
        'showOn': ?showOn?.wire,
        'enabled': ?enabled,
        'position': ?position,
      },
      fromJson: ShoppingReminder.fromJson,
    );
  }

  /// (18) Delete a reminder.
  Future<void> deleteReminder(int houseId, int reminderId) {
    return _api.delete('${_base(houseId)}/reminders/$reminderId');
  }

  /// (19) Reorder reminders in one call — [reminderIds] in the desired order
  /// become their new positions.
  Future<List<ShoppingReminder>> reorderReminders(
    int houseId,
    List<int> reminderIds,
  ) {
    return _api.patch<List, List<ShoppingReminder>>(
      '${_base(houseId)}/reminders/reorder',
      body: {'reminderIds': reminderIds},
      fromJson: (data) => data
          .map((e) => ShoppingReminder.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  // -- History ---------------------------------------------------------------

  /// (20) Read-only list of closed trips. Scope selects mine vs
  /// house-wide. A non-empty [search] returns only the trips it matches, by
  /// store, item bought or shopper, with [offset] counting matches.
  Future<List<ShoppingHistoryRow>> getHistory(
    int houseId, {
    ShoppingHistoryScope scope = ShoppingHistoryScope.mine,
    int limit = 30,
    int offset = 0,
    String search = '',
  }) {
    return _api.get<List, List<ShoppingHistoryRow>>(
      '${_base(houseId)}/sessions/history',
      query: {
        'scope': scope.wire,
        'limit': '$limit',
        'offset': '$offset',
        if (search.isNotEmpty) 'q': search,
      },
      fromJson: (data) => data
          .map((e) => ShoppingHistoryRow.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  /// (21) The read-only review of one past trip (same shape as live review).
  Future<ShoppingReview> getSummary(int houseId, int sessionId) {
    return _api.get<Map<String, dynamic>, ShoppingReview>(
      '${_base(houseId)}/sessions/$sessionId/summary',
      fromJson: ShoppingReview.fromJson,
    );
  }

  /// (22) Permanently delete one of the caller's finished trips. Sent directly
  /// rather than queued: replaying an irreversible delete long after the
  /// shopper asked for it is more surprising than a delete that fails.
  Future<void> deleteSession(int houseId, int sessionId) {
    return _api.delete('${_base(houseId)}/sessions/$sessionId');
  }

  /// (23) Walk back a finished trip: reopen what it checked off and take what
  /// it put away back out. Sent directly for the same reason as
  /// [deleteSession]. A 409 [ApiException] means the trip can no longer be
  /// undone — still live, cancelled, or already undone.
  Future<ShoppingUndoResult> undoSession(int houseId, int sessionId) {
    return _api.post<Map<String, dynamic>, ShoppingUndoResult>(
      '${_base(houseId)}/sessions/$sessionId/undo',
      fromJson: ShoppingUndoResult.fromJson,
    );
  }

  // -- Helpers ---------------------------------------------------------------

  static List<ShoppingPresenceEntry> _parsePresence(List data) => data
      .map((e) => ShoppingPresenceEntry.fromJson(e as Map<String, dynamic>))
      .toList();

  /// `GET /current` returns `null` (or an empty payload) when idle; only build
  /// a session from a non-empty object.
  static ShoppingSession? _sessionOrNull(dynamic data) {
    if (data == null) return null;
    if (data is Map<String, dynamic>) {
      if (data.isEmpty || data['id'] == null) return null;
      return ShoppingSession.fromJson(data);
    }
    return null;
  }

  /// Extract the live/closed session the server echoes in a 409 body. The body
  /// is the raw OCS envelope string; dig out `ocs.data`.
  static ShoppingSession? _sessionFromErrorBody(ApiException e) {
    try {
      final decoded = jsonDecode(e.message);
      final data = decoded is Map ? (decoded['ocs']?['data'] ?? decoded) : null;
      if (data is Map<String, dynamic> && data['id'] != null) {
        return ShoppingSession.fromJson(data);
      }
    } catch (_) {
      // Not a JSON body / unexpected shape — caller falls back to the raw error.
    }
    return null;
  }
}

/// Thrown by [ShoppingService.createSession] / [ShoppingService.close] /
/// [ShoppingService.abort] on a 409,
/// carrying the session the server returned so the UI can offer Resume / End.
class ShoppingSessionConflict implements Exception {
  final ShoppingSession session;
  const ShoppingSessionConflict(this.session);

  @override
  String toString() => 'ShoppingSessionConflict(session ${session.id})';
}
