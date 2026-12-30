import 'dart:async';

import 'package:flutter/foundation.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/category.dart' as models;
import 'package:pantry_core/models/checklist.dart';
import 'package:pantry_core/models/house.dart';
import 'package:pantry_core/models/label.dart';
import 'package:pantry_core/models/member.dart';
import 'package:pantry_core/models/shopping_estimate.dart';
import 'package:pantry_core/models/shopping_presence_entry.dart';
import 'package:pantry_core/models/shopping_put_away.dart';
import 'package:pantry_core/models/shopping_reminder.dart';
import 'package:pantry_core/models/shopping_review.dart';
import 'package:pantry_core/models/shopping_session.dart';
import 'package:pantry_core/models/store.dart';
import 'package:pantry_core/services/auth_service.dart';
import 'package:pantry_core/services/category_service.dart';
import 'package:pantry_core/services/checklist_service.dart';
import 'package:pantry_core/services/house_service.dart';
import 'package:pantry_core/services/label_service.dart';
import 'package:pantry_core/services/server_version_service.dart';
import 'package:pantry_core/services/shopping_service.dart';
import 'package:pantry_core/services/store_service.dart';
import 'package:pantry_core/sync/sync_ids.dart';
import 'package:pantry_core/sync/sync_manager.dart';
import 'package:pantry_core/sync/sync_op.dart';
import 'package:pantry_core/utils/quantity.dart';
import 'package:pantry_core/utils/stock_rules.dart';

import 'package:pantry/utils/app_toast.dart';
import 'package:pantry/views/checklists/restock_feedback.dart';

/// All the items under one category, for the grouped dense view. [category] is
/// null for the Uncategorized group, which always renders last.
class ShoppingItemGroup {
  final models.Category? category;
  final List<ListItem> items;

  const ShoppingItemGroup({required this.category, required this.items});
}

/// Bucket [items] into one group per category, ordered by the house's category
/// order (sortOrder, then name), with Uncategorized last.
///
/// Bucketing by id rather than slicing the list into consecutive same-category
/// runs: the server's flat item order interleaves two categories whenever their
/// sort orders tie, which a run-based grouping would render as the same
/// category repeated in several blocks. Ordering the buckets from [categories]
/// rather than by first appearance likewise keeps the headers stable when those
/// ties decide which item comes back first.
///
/// [categories] is best-effort reference data, so a category missing from it
/// has no order to honour and trails the known ones in the order [items] gave.
///
/// [storeRank] is the active store's aisle order — category id to position —
/// and is consulted before the house-wide one: a store arranges only the
/// categories it has been arranged with, so the rest trail in house order,
/// which is where the house-wide order appends a category nobody has walked
/// into an aisle yet. Empty when the store follows the house order throughout.
List<ShoppingItemGroup> groupShoppingItemsByCategory(
  List<ListItem> items,
  Map<int, models.Category> categories, {
  Map<int, int> storeRank = const {},
}) {
  final buckets = <int?, List<ListItem>>{};
  final firstSeen = <int?, int>{};
  for (final item in items) {
    final bucket = buckets[item.categoryId];
    if (bucket == null) {
      firstSeen[item.categoryId] = firstSeen.length;
      buckets[item.categoryId] = [item];
    } else {
      bucket.add(item);
    }
  }

  int compare(int? a, int? b) {
    if (a == b) return 0;
    if (a == null) return 1;
    if (b == null) return -1;
    final ca = categories[a];
    final cb = categories[b];
    if (ca == null || cb == null) {
      if (ca != null) return -1;
      if (cb != null) return 1;
      return firstSeen[a]!.compareTo(firstSeen[b]!);
    }
    final ra = storeRank[a];
    final rb = storeRank[b];
    if (ra != null || rb != null) {
      if (ra == null) return 1;
      if (rb == null) return -1;
      if (ra != rb) return ra.compareTo(rb);
    }
    final bySort = ca.sortOrder.compareTo(cb.sortOrder);
    if (bySort != 0) return bySort;
    final byName = ca.name.toLowerCase().compareTo(cb.name.toLowerCase());
    return byName != 0 ? byName : ca.id.compareTo(cb.id);
  }

  final keys = buckets.keys.toList()..sort(compare);
  return [
    for (final key in keys)
      ShoppingItemGroup(category: categories[key], items: buckets[key]!),
  ];
}

/// Drives the live dense shopping screen: the store-narrowed to-buy list, this
/// session's checked log, and house presence. Polls items + review + heartbeat
/// together; checking an item is optimistic and reconciled on the next poll.
class ShoppingSessionController extends ChangeNotifier {
  ShoppingSessionController({required ShoppingSession session})
    : _session = session,
      houseId = session.houseId;

  final int houseId;
  ShoppingService get _service => ShoppingService.instance;

  ShoppingSession _session;
  ShoppingSession get session => _session;
  int get sessionId => _session.id;

  List<ListItem> _items = [];
  List<ListItem> get items => _items;

  /// This session's checked log (server-computed). Drives the Done drawer and
  /// in-cart count; session-scoped via [ShoppingService.getReview] so items
  /// checked on earlier trips today aren't folded in.
  ShoppingReview? _review;

  /// Flat list of everything checked off on this trip, for the Done drawer.
  /// Items unchecked locally but still reported as checked by the server (see
  /// [_uncheckedPending]) are filtered out so the drawer reacts instantly.
  ///
  /// Where a trip check ticks the item at once, a linked item whose tick fell
  /// short of what several inventories needed comes straight back unchecked;
  /// it belongs on the buy list, not here. Where checks wait for the trip to
  /// finish, every logged item is still open, and all of them are in the cart.
  List<ListItem> get doneItems => [
    for (final s in _review?.stores ?? const <ShoppingReviewStore>[])
      for (final i in s.items)
        if (!_uncheckedPending.contains(i.id) &&
            (i.done ||
                !ServerFeature.inventoryStock ||
                ServerFeature.shoppingDeferredChecks))
          i,
  ];

  /// Per-currency estimate of this trip's checked items — the Done drawer total.
  ShoppingEstimate get doneEstimate => _review?.grandTotal ?? const [];

  int get inCartCount => doneItems.length;

  List<ShoppingPresenceEntry> _presence = [];
  List<ShoppingPresenceEntry> get presence => _presence;

  Map<int, models.Category> _categories = {};
  Map<int, Store> _stores = {};
  Map<int, Store> get stores => _stores;

  Map<int, Label> _labels = {};

  /// An item's labels, in house order. Best-effort reference data: a label the
  /// house no longer has simply doesn't resolve.
  List<Label> labelsFor(ListItem item) => [
    for (final label in LabelService.sortLabels(_labels.values, 'name_asc'))
      if (item.labelIds.contains(label.id)) label,
  ];

  /// The stores an item can be bought at on this trip, in trip order: its
  /// stores that are among the trip's, or all of them on a storeless trip.
  /// Unresolved store ids are skipped.
  List<Store> tripStoresOf(ListItem item) {
    final tripIds = orderedStores.map((s) => s.storeId).toList();
    final ids = tripIds.isEmpty
        ? item.storeIds
        : tripIds.where(item.storeIds.contains);
    return [for (final id in ids) ?_stores[id]];
  }

  /// The active store's aisle order, as category id to position. Empty when the
  /// store follows the house-wide order.
  Map<int, int> _storeRank = const {};

  /// The store [_storeRank] describes. Held so advancing to the next shop can't
  /// leave the trip being walked in the last one's aisles.
  int? _storeRankStoreId;

  Map<String, Member> _members = {};
  Map<String, Member> get members => _members;

  List<ShoppingReminder> _reminders = [];

  /// Enabled reminders for a moment, in position order — surfaced on advance /
  /// close. Empty until reminders load.
  List<ShoppingReminder> remindersFor(ShoppingReminderMoment moment) =>
      (_reminders.where((r) => r.enabled && r.showOn == moment).toList()
        ..sort((a, b) => a.position.compareTo(b.position)));

  final String? currentUserId = AuthService.instance.credentials?.loginName;

  bool _loading = true;
  bool get isLoading => _loading;
  String? _error;
  String? get error => _error;

  bool _disposed = false;

  /// This shopper's checks and unchecks whose answers may still bring stock
  /// feedback, by the item checked.
  final _stockFeedback = RestockFeedbackTracker<int>();

  /// Whether a trip check restocks when it lands. Where checks wait for the
  /// trip to finish, nothing is restocked until then, so there is nothing to
  /// report.
  bool get _checksRestock =>
      ServerFeature.inventoryStock && !ServerFeature.shoppingDeferredChecks;

  StreamSubscription<SyncOpApplied>? _appliedSub;
  StreamSubscription<SyncOpSkipped>? _skippedSub;

  @override
  void dispose() {
    _disposed = true;
    _appliedSub?.cancel();
    _skippedSub?.cancel();
    super.dispose();
  }

  bool _isOwnCheckOp(SyncOp op) =>
      op.entity == SyncEntity.shoppingCheck &&
      op.houseId == houseId &&
      op.parentId == sessionId;

  bool _isOwnSkipOp(SyncOp op) =>
      op.entity == SyncEntity.shoppingSkip &&
      op.houseId == houseId &&
      op.parentId == sessionId;

  /// Watch the sync queue so a check/skip that flushes (or gets dropped)
  /// reconciles this view promptly instead of waiting for the next ~1-min poll.
  void _bindSync() {
    _appliedSub ??= SyncManager.instance.onApplied.listen((e) {
      if (_isAmountOp(e.op)) {
        _amountApplied(e.op, e.entity);
        return;
      }
      // A check landed on the server — refresh the session review so the Done
      // drawer / in-cart count catch up. The item list is already optimistic.
      // An uncheck (delete) landing instead pulls the full list so the item
      // slots back onto the to-buy list in server-sorted order.
      if (_isOwnCheckOp(e.op)) {
        final itemId = _stockFeedback.claim(e.op.uuid);
        final result = e.entity;
        if (itemId != null && result is ShoppingCheckResult) {
          showRestockFeedback(
            checkMessages(
              rowId: itemId,
              restocked: result.restocked,
              restockUndone: result.restockUndone,
              restockSync: result.restockSync,
            ),
          );
        }
        if (e.op.op == SyncOpKind.delete) {
          unawaited(
            _refreshLiveData(includeHeartbeat: false).catchError((_) {}),
          );
        } else {
          unawaited(_refreshReview());
        }
        return;
      }
      // An unskip (delete) landed — pull the fresh list to slot the item back
      // into server-sorted order. A skip (create) landing needs no refresh: it
      // is already hidden optimistically and now excluded server-side, and
      // refreshing mid-flush could re-hide it when a skip+unskip pair flushes.
      if (_isOwnSkipOp(e.op) && e.op.op == SyncOpKind.delete) {
        unawaited(_refreshLiveData(includeHeartbeat: false).catchError((_) {}));
      }
    });
    _skippedSub ??= SyncManager.instance.onSkipped.listen((e) {
      if (_isAmountOp(e.op)) {
        _amountDropped(e.op);
        return;
      }
      // A check/uncheck was dropped (e.g. the session closed, or a 4xx) — clear
      // the matching optimistic guard so the next fetch is authoritative.
      if (_isOwnCheckOp(e.op)) {
        final id = e.op.entityId;
        if (id != null) {
          if (e.op.op == SyncOpKind.create) {
            _checkedPending.remove(id);
          } else if (e.op.op == SyncOpKind.delete) {
            _uncheckedPending.remove(id);
            _uncheckedReinsert.remove(id);
          }
        }
        unawaited(_refreshLiveData(includeHeartbeat: false).catchError((_) {}));
      }
      // A skip/unskip was dropped — un-hide any skip and reconcile from the
      // server so the item lands wherever the server says it belongs.
      if (_isOwnSkipOp(e.op)) {
        if (e.op.op == SyncOpKind.create) {
          final id = e.op.entityId;
          if (id != null) _skippedPending.remove(id);
        }
        unawaited(_refreshLiveData(includeHeartbeat: false).catchError((_) {}));
      }
    });
  }

  @override
  void notifyListeners() {
    if (_disposed) return;
    super.notifyListeners();
  }

  /// Progress across the trip: checked (in cart) vs the sum of checked plus
  /// what's still to buy at the active store. Both come from this session only
  /// (the review), so a second trip on the same day starts back at zero.
  double get progress {
    final total = inCartCount + _items.length;
    if (total == 0) return 0;
    return inCartCount / total;
  }

  /// The store legs in position order — backs the sticky store bar.
  List<ShoppingSessionStore> get orderedStores {
    final list = [..._session.stores]
      ..sort((a, b) => a.position.compareTo(b.position));
    return list;
  }

  /// Position of the active store, or -1 when none is chosen. Store pills at a
  /// lower position render as "past".
  int get activePosition {
    final active = _session.activeStoreId;
    if (active == null) return -1;
    return _session.stores
            .cast<ShoppingSessionStore?>()
            .firstWhere((s) => s!.storeId == active, orElse: () => null)
            ?.position ??
        -1;
  }

  /// Other shoppers attributed to [storeId] (self excluded) — the avatar stack
  /// on each store pill. Presence attributes a whole trip to a store, so
  /// everyone shopping it belongs on that pill, not only whoever started it.
  List<String> presenceAt(int storeId) {
    final userIds = <String>{};
    for (final p in _presence) {
      if (p.activeStoreId != storeId) continue;
      userIds.addAll(p.memberIds.where((id) => id != currentUserId));
    }
    return userIds.toList();
  }

  /// Whether the caller started this trip. Privacy is the starter's alone; a
  /// housemate who joined 404s on it.
  bool get isStarter => _session.isStartedBy(currentUserId);

  /// The housemates sharing this trip with the caller.
  List<String> get companions => _session.othersThan(currentUserId);

  /// Items grouped one block per category, in category order (Uncategorized
  /// last), each block keeping the server's item order.
  List<ShoppingItemGroup> get groupedItems =>
      groupShoppingItemsByCategory(_items, _categories, storeRank: _storeRank);

  Future<void> load() async {
    _bindSync();
    _permissions = null;
    _lists = null;
    _loading = _items.isEmpty;
    notifyListeners();

    // Reference data (cache-first, best-effort) — never fatal.
    _categories = {
      for (final c in CategoryService.instance.getCached(houseId) ?? const [])
        c.id: c,
    };
    _stores = {
      for (final s in StoreService.instance.getCached(houseId) ?? const [])
        s.id: s,
    };
    _members = {
      for (final mm
          in HouseService.instance.getCachedMembers(houseId) ?? const [])
        mm.userId: mm,
    };
    _labels = {
      for (final l in LabelService.instance.getCached(houseId) ?? const [])
        l.id: l,
    };
    _reminders = _service.getCachedReminders(houseId) ?? _reminders;
    _adoptCachedStoreCategoryOrder(_session.activeStoreId);

    unawaited(_loadReferenceData());

    try {
      // A session with stores but no active store yet: land on the first so
      // the item list is narrowed to somewhere sensible. An all-stores trip is
      // never at one store, and the server refuses to advance it.
      if (!_session.allStores &&
          _session.stores.isNotEmpty &&
          _session.activeStoreId == null) {
        try {
          _session = await _service.advance(
            houseId,
            sessionId,
            storeId: orderedStores.first.storeId,
          );
        } catch (e) {
          debugPrint('[ShoppingSessionController] auto-advance failed: $e');
        }
      }
      await _refreshLiveData(includeHeartbeat: true);
      _error = null;
    } catch (_) {
      if (_items.isEmpty) _error = m.shopping.loadItemsFailed;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> _loadReferenceData() async {
    try {
      // Labels back the row chips, gated and fetched non-fatally — a server
      // without `labels` costs a chip, not the trip.
      final results = await Future.wait([
        CategoryService.instance.getCategories(houseId),
        StoreService.instance.getStores(houseId),
        HouseService.instance.getMembers(houseId),
        _service.getReminders(houseId).catchError((_) => <ShoppingReminder>[]),
        ServerFeature.labels
            ? LabelService.instance
                  .getLabels(houseId)
                  .catchError((_) => <Label>[])
            : Future.value(<Label>[]),
      ]);
      _categories = {
        for (final c in results[0] as List<models.Category>) c.id: c,
      };
      _stores = {for (final s in results[1] as List<Store>) s.id: s};
      _members = {for (final mm in results[2] as List<Member>) mm.userId: mm};
      _reminders = results[3] as List<ShoppingReminder>;
      _labels = {for (final l in results[4] as List<Label>) l.id: l};
      notifyListeners();
    } catch (e) {
      debugPrint('[ShoppingSessionController] reference load failed: $e');
    }
  }

  /// Poll: refresh the item list, stamp a heartbeat (returns presence), and
  /// refresh the done-today tally. Called ~1 min while focused.
  Future<void> poll() async {
    try {
      if (!await _confirmStillLive()) return;
      await _refreshLiveData(includeHeartbeat: true);
    } catch (e) {
      debugPrint('[ShoppingSessionController] poll failed: $e');
    }
  }

  /// Set once a poll has established the trip is over — whoever ended it ends
  /// it for everyone in it, and nothing reaches us until the next read.
  bool _ended = false;
  bool get hasEnded => _ended;

  /// Re-read the trip before syncing against it, and adopt what comes back so
  /// a store a housemate advanced to follows here too.
  ///
  /// A failed request is not evidence the trip ended, so only a read that
  /// succeeds and no longer resolves to this trip ends the screen.
  Future<bool> _confirmStillLive() async {
    if (!ServerFeature.shoppingJoinSession) return true;
    final ShoppingSession? current;
    try {
      current = await _service.getCurrentSession();
    } catch (e) {
      debugPrint('[ShoppingSessionController] liveness probe failed: $e');
      return true;
    }
    if (current == null || current.id != sessionId || !current.live) {
      _ended = true;
      notifyListeners();
      return false;
    }
    _session = current;
    return true;
  }

  /// Step out of a trip a housemate started, leaving it running for them.
  Future<void> leave() async {
    await _service.leaveSession(houseId, sessionId);
  }

  /// Items checked locally but not yet reflected by the server. The check
  /// endpoint and item query are eventually consistent, so a just-checked item
  /// can re-appear as unchecked; hide these ids until a fetch stops returning
  /// them.
  final Set<int> _checkedPending = {};

  /// The skip mirror of [_checkedPending]: items removed from this trip
  /// locally, hidden until the skip is confirmed so an offline / still-flushing
  /// removal can't flicker back.
  final Set<int> _skippedPending = {};

  /// The uncheck mirror of [_checkedPending]: items unchecked locally but still
  /// reported as checked by the (eventually consistent) server. Kept out of the
  /// Done drawer until a fetch reflects the uncheck.
  final Set<int> _uncheckedPending = {};

  /// The active-store subset of [_uncheckedPending], keyed by id with the item
  /// to render, so an uncheck lands the item back on the to-buy list instantly.
  /// Cross-store unchecks aren't re-shown here — they belong to another store's
  /// narrowed list and reappear there once synced.
  final Map<int, ListItem> _uncheckedReinsert = {};

  /// Last removed item per id, kept so Undo can restore it in place instantly
  /// without a server re-fetch (which offline can't reach anyway).
  final Map<int, ({ListItem item, int index})> _skipUndo = {};

  /// Items removed from this trip, keyed by id — backs the persistent "Removed"
  /// section. Seeded from the server on load/poll so removals survive restarts,
  /// and mutated optimistically on skip/unskip for instant feedback.
  Map<int, ListItem> _removed = {};

  /// The removed items in name order, for the restore-only "Removed" section.
  List<ListItem> get removedItems =>
      _removed.values.toList()
        ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));

  /// Take [storeId]'s arrangement from the cache — what a cold offline trip
  /// opens on, and what holds the aisle order until a fresh read lands.
  void _adoptCachedStoreCategoryOrder(int? storeId) {
    if (storeId == null || !ServerFeature.storeCategoryOrder) {
      _setStoreCategoryOrder(storeId, const []);
      return;
    }
    _setStoreCategoryOrder(
      storeId,
      CategoryService.instance.getCachedStoreCategoryOrder(houseId, storeId) ??
          const [],
    );
  }

  void _setStoreCategoryOrder(int? storeId, List<int> categoryIds) {
    _storeRankStoreId = storeId;
    _storeRank = {
      for (var i = 0; i < categoryIds.length; i++) categoryIds[i]: i,
    };
  }

  /// Re-read the active store's aisle order. The arrangement is per-store, so
  /// this rides along with every item refresh — advancing to the next shop is
  /// exactly the moment the order changes. Never throws: a failed read leaves
  /// the cached arrangement in place, which is what an aisle out of signal has
  /// to be walked on.
  Future<void> _refreshStoreCategoryOrder() async {
    final storeId = _session.activeStoreId;
    if (storeId == null || !ServerFeature.storeCategoryOrder) {
      _setStoreCategoryOrder(storeId, const []);
      return;
    }
    if (storeId != _storeRankStoreId) _adoptCachedStoreCategoryOrder(storeId);
    try {
      final ids = await CategoryService.instance.getStoreCategoryOrder(
        houseId,
        storeId,
      );
      if (_session.activeStoreId == storeId) {
        _setStoreCategoryOrder(storeId, ids);
      }
    } catch (e) {
      debugPrint('[ShoppingSessionController] store order refresh failed: $e');
    }
  }

  /// Re-reads the active store's aisle order and re-sorts the trip by it,
  /// as after it was rearranged mid-trip.
  Future<void> reloadStoreCategoryOrder() async {
    await _refreshStoreCategoryOrder();
    notifyListeners();
  }

  Future<void> _refreshLiveData({required bool includeHeartbeat}) async {
    final storeOrder = _refreshStoreCategoryOrder();
    final results = await Future.wait([
      _service.getItems(houseId, sessionId),
      _service.getReview(houseId, sessionId),
      if (includeHeartbeat)
        _service.heartbeat(houseId)
      else
        _service.getPresence(houseId),
      // Guarded: a hiccup fetching the Removed section must not fail the whole
      // poll (items/review/presence). Null keeps the current removed set.
      _service
          .getRemovedItems(houseId, sessionId)
          .then<List<ListItem>?>((v) => v)
          .catchError((_) => null),
    ]);
    final fetched = results[0] as List<ListItem>;
    // Hide items with a pending check op or that the server still returns after
    // an optimistic check. Drop an id only once it is neither queue-pending nor
    // still listed — i.e. fully confirmed gone.
    final queuePending = SyncManager.instance.pendingShoppingCheckedIds(
      houseId,
      sessionId,
    );
    _checkedPending.removeWhere(
      (id) => !queuePending.contains(id) && !fetched.any((i) => i.id == id),
    );
    _checkedPending.addAll(queuePending);
    // Same guard for trip removals (skips). The server already excludes skipped
    // items, so a synced skip simply stops appearing; the hidden set only
    // covers the window before the skip op flushes.
    final queueSkipPending = SyncManager.instance.pendingShoppingSkippedIds(
      houseId,
      sessionId,
    );
    _skippedPending.removeWhere(
      (id) => !queueSkipPending.contains(id) && !fetched.any((i) => i.id == id),
    );
    _skippedPending.addAll(queueSkipPending);
    // Mirror guard for local unchecks. Drop an id only once it is neither
    // uncheck-op-pending nor still listed as checked in the fetched review —
    // i.e. the uncheck is fully confirmed server-side.
    _review = results[1] as ShoppingReview;
    final reviewIds = <int>{
      for (final s in _review!.stores)
        for (final i in s.items) i.id,
    };
    final queueUncheckPending = SyncManager.instance
        .pendingShoppingUncheckedIds(houseId, sessionId);
    _uncheckedPending.removeWhere(
      (id) => !queueUncheckPending.contains(id) && !reviewIds.contains(id),
    );
    _uncheckedPending.addAll(queueUncheckPending);
    // A re-shown item drops out of the reinsert map once the server returns it
    // on the to-buy list itself, or the uncheck is no longer pending.
    _uncheckedReinsert.removeWhere(
      (id, _) =>
          !_uncheckedPending.contains(id) || fetched.any((i) => i.id == id),
    );
    // An amount still on its way to the server is the one the shopper last
    // set, not the one this read caught.
    _items = [
      for (final i in fetched)
        if (!_checkedPending.contains(i.id) && !_skippedPending.contains(i.id))
          switch (_pendingAmount[i.id]) {
            final pending? => i.copyWith(quantity: pending.quantity),
            null => i,
          },
    ];
    for (final item in _uncheckedReinsert.values) {
      if (!_items.any((i) => i.id == item.id)) _items = [..._items, item];
    }
    _presence = results[2] as List<ShoppingPresenceEntry>;
    // Reconcile the Removed section against the server, respecting in-flight
    // skips/unskips so an optimistic change isn't undone by a stale fetch.
    final fetchedRemoved = results[3] as List<ListItem>?;
    if (fetchedRemoved != null) {
      final unskipPending = SyncManager.instance.pendingShoppingUnskippedIds(
        houseId,
        sessionId,
      );
      final next = <int, ListItem>{};
      for (final i in fetchedRemoved) {
        if (unskipPending.contains(i.id)) continue;
        next[i.id] = i;
      }
      // Keep optimistically-skipped items the fetch doesn't reflect yet.
      for (final id in queueSkipPending) {
        if (next.containsKey(id)) continue;
        final item = _removed[id] ?? _skipUndo[id]?.item;
        if (item != null) next[id] = item;
      }
      _removed = next;
    }
    await storeOrder;
    notifyListeners();
  }

  /// Refresh just this session's checked log (the Done drawer / in-cart count)
  /// — used after a check lands so the tally catches up without a full poll.
  Future<void> _refreshReview() async {
    try {
      _review = await _service.getReview(houseId, sessionId);
      notifyListeners();
    } catch (e) {
      debugPrint('[ShoppingSessionController] review refresh failed: $e');
    }
  }

  /// Optimistically remove [item] and enqueue the check so it survives offline /
  /// spotty connectivity. Held in [_checkedPending] so a re-fetch can't flicker
  /// it back; sync subscriptions reconcile once the op lands or is dropped.
  Future<void> checkItem(ListItem item) async {
    _uncheckedPending.remove(item.id);
    _uncheckedReinsert.remove(item.id);
    _checkedPending.add(item.id);
    _items = _items.where((i) => i.id != item.id).toList();
    notifyListeners();
    final opUuid = SyncIds.newOpUuid();
    if (_checksRestock) _stockFeedback.track(opUuid, item.id);
    SyncManager.instance.enqueue(
      SyncOp(
        uuid: opUuid,
        entity: SyncEntity.shoppingCheck,
        op: SyncOpKind.create,
        houseId: houseId,
        entityId: item.id,
        parentId: sessionId,
        createdAt: DateTime.now().millisecondsSinceEpoch,
      ),
    );
  }

  /// Reverse a check from the Done drawer: the item leaves the drawer and, when
  /// it belongs to the active store, returns to the to-buy list. Optimistic and
  /// queued like [checkItem]; reconciled by the sync subscriptions and polls.
  Future<void> uncheckItem(ListItem item) async {
    final storeId = _reviewStoreOf(item.id);
    _checkedPending.remove(item.id);
    _uncheckedPending.add(item.id);
    if (storeId == null || storeId == _session.activeStoreId) {
      _uncheckedReinsert[item.id] = item;
      if (!_items.any((i) => i.id == item.id)) _items = [..._items, item];
    }
    notifyListeners();
    final opUuid = SyncIds.newOpUuid();
    if (_checksRestock) _stockFeedback.track(opUuid, item.id);
    SyncManager.instance.enqueue(
      SyncOp(
        uuid: opUuid,
        entity: SyncEntity.shoppingCheck,
        op: SyncOpKind.delete,
        houseId: houseId,
        entityId: item.id,
        parentId: sessionId,
        createdAt: DateTime.now().millisecondsSinceEpoch,
      ),
    );
  }

  /// The store an item was checked at per the current review, or null when it's
  /// in the storeless bucket or not found.
  int? _reviewStoreOf(int itemId) {
    for (final s in _review?.stores ?? const <ShoppingReviewStore>[]) {
      if (s.items.any((i) => i.id == itemId)) return s.storeId;
    }
    return null;
  }

  /// Remove [item] from this trip only — off the to-buy list but still on the
  /// checklist (not checked, not deleted). Optimistic and queued like
  /// [checkItem]; reversible via [unskipItem], with [_skipUndo] enabling
  /// instant in-place restore.
  Future<void> skipItem(ListItem item) async {
    final index = _items.indexWhere((i) => i.id == item.id);
    _skipUndo[item.id] = (item: item, index: index < 0 ? 0 : index);
    _skippedPending.add(item.id);
    _items = _items.where((i) => i.id != item.id).toList();
    _removed = {..._removed, item.id: item};
    notifyListeners();
    SyncManager.instance.enqueue(
      SyncOp(
        uuid: SyncIds.newOpUuid(),
        entity: SyncEntity.shoppingSkip,
        op: SyncOpKind.create,
        houseId: houseId,
        entityId: item.id,
        parentId: sessionId,
        createdAt: DateTime.now().millisecondsSinceEpoch,
      ),
    );
  }

  /// Undo a trip removal: bring [itemId] back and queue the unskip. Restores it
  /// at its pre-removal position optimistically; the unskip landing later
  /// reconciles it to the server's sorted order.
  Future<void> unskipItem(int itemId) async {
    final undo = _skipUndo.remove(itemId);
    _skippedPending.remove(itemId);
    if (undo != null && !_items.any((i) => i.id == itemId)) {
      final list = [..._items];
      list.insert(undo.index.clamp(0, list.length), undo.item);
      _items = list;
    }
    _removed = {..._removed}..remove(itemId);
    notifyListeners();
    SyncManager.instance.enqueue(
      SyncOp(
        uuid: SyncIds.newOpUuid(),
        entity: SyncEntity.shoppingSkip,
        op: SyncOpKind.delete,
        houseId: houseId,
        entityId: itemId,
        parentId: sessionId,
        createdAt: DateTime.now().millisecondsSinceEpoch,
      ),
    );
  }

  HousePermissions? _permissions;
  Map<int, ChecklistList>? _lists;

  /// Whether the shopper can step how much of [item] they bought: a to-buy
  /// item whose quantity has a number, on a list they may edit. Checking items
  /// off is not enough, because the step rewrites the item itself.
  bool canStepAmount(ListItem item) {
    if (item.done || firstNumber(item.quantity) == null) return false;
    final permissions = _permissions ??=
        HouseService.instance
            .getCached()
            ?.where((h) => h.id == houseId)
            .firstOrNull
            ?.effectivePermissions ??
        HousePermissions.unrestricted;
    if (!permissions.canEditLists) return false;
    return _cachedLists[item.listId]?.isWritable ?? true;
  }

  Map<int, ChecklistList> get _cachedLists => _lists ??= {
    for (final l
        in ChecklistService.instance.getCachedLists(houseId) ?? const [])
      l.id: l,
  };

  /// Whether the trip shops a private list, which keeps it private: the
  /// server refuses to share it with the house.
  bool get staysPrivate =>
      ServerFeature.privateLists &&
      session.listIds.any((id) => _cachedLists[id]?.isPrivate ?? false);

  /// The latest amount sent per item and what it replaced, so the answer to
  /// an earlier tap cannot overwrite a later one.
  final Map<int, ({String opUuid, String quantity, String previous})>
  _pendingAmount = {};

  /// Record buying more or less of [item] than the list asked for. The item's
  /// quantity is what checking it off restocks, so it is set before the item
  /// goes into the cart. Never below 1: taking an item off the trip is
  /// [skipItem], not stepping it to nothing.
  void stepAmount(ListItem item, int direction) {
    final index = _items.indexWhere((i) => i.id == item.id);
    if (index == -1) return;
    final current = _items[index];
    final previous = current.quantity;
    if (previous == null || firstNumber(previous) == null) return;
    final quantity = stepQuantity(previous, direction, min: 1);
    if (quantity == previous) return;
    _items = [..._items]..[index] = current.copyWith(quantity: quantity);
    final opUuid = SyncIds.newOpUuid();
    _pendingAmount[item.id] = (
      opUuid: opUuid,
      quantity: quantity,
      previous: previous,
    );
    notifyListeners();
    SyncManager.instance.enqueue(
      SyncOp(
        uuid: opUuid,
        entity: SyncEntity.checklistItem,
        op: SyncOpKind.update,
        houseId: houseId,
        parentId: current.listId,
        entityId: current.id,
        body: {'quantity': quantity},
        createdAt: DateTime.now().millisecondsSinceEpoch,
      ),
    );
  }

  bool _isAmountOp(SyncOp op) =>
      op.entity == SyncEntity.checklistItem &&
      op.houseId == houseId &&
      _pendingAmount[op.entityId]?.opUuid == op.uuid;

  /// The server may pin the quantity as set by hand, so the row takes what it
  /// answered rather than what was sent.
  void _amountApplied(SyncOp op, Object? entity) {
    final id = op.entityId!;
    _pendingAmount.remove(id);
    if (entity is! ListItem) return;
    showRestockFeedback(entity.restockSync.map(syncEventMessage).toList());
    _items = [
      for (final i in _items)
        i.id == id
            ? i.copyWith(
                quantity: entity.quantity,
                quantityPinned: entity.quantityPinned,
              )
            : i,
    ];
    notifyListeners();
  }

  void _amountDropped(SyncOp op) {
    final id = op.entityId!;
    final pending = _pendingAmount.remove(id);
    if (pending == null) return;
    _items = [
      for (final i in _items)
        i.id == id ? i.copyWith(quantity: pending.previous) : i,
    ];
    notifyListeners();
    showAppToast(message: m.shopping.quantityFailed, kind: ToastKind.error);
  }

  /// Move to [storeId] and adopt the returned session (new active store, so the
  /// next item fetch is narrowed differently).
  Future<void> advance(int storeId) async {
    _session = await _service.advance(houseId, sessionId, storeId: storeId);
    notifyListeners();
    await _refreshLiveData(includeHeartbeat: false);
  }

  Future<void> setPrivacy(bool isPrivate) async {
    final previous = _session;
    _session = ShoppingSessionPrivacy.withPrivacy(_session, isPrivate);
    notifyListeners();
    try {
      _session = await _service.setPrivacy(
        houseId,
        sessionId,
        isPrivate: isPrivate,
      );
      notifyListeners();
    } catch (e) {
      debugPrint('[ShoppingSessionController] privacy toggle failed: $e');
      _session = previous;
      notifyListeners();
      rethrow;
    }
  }

  /// Finishes the trip, putting what was bought away as [putAway] says.
  Future<ShoppingSession> close({List<PutAwayEntry> putAway = const []}) async {
    _session = await _service.close(houseId, sessionId, putAway: putAway);
    notifyListeners();
    return _session;
  }

  /// Cancels the trip for everyone on it. Throws [ShoppingSessionConflict]
  /// when it had already ended.
  Future<ShoppingSession> cancel() async {
    _session = await _service.abort(houseId, sessionId);
    SyncManager.instance.discardShoppingTrip(houseId, sessionId);
    notifyListeners();
    return _session;
  }

  /// Refresh the session DTO from the server (e.g. after billed edits on the
  /// review screen) so the store bar reflects any changes.
  Future<void> refreshSession() async {
    final current = await _service.getCurrentSession();
    if (current != null && current.id == sessionId) {
      _session = current;
      notifyListeners();
    }
  }
}

/// Copy a session with a new privacy flag without a full [ShoppingSession]
/// copyWith (the DTO is otherwise immutable-by-construction here).
extension ShoppingSessionPrivacy on ShoppingSession {
  static ShoppingSession withPrivacy(ShoppingSession s, bool isPrivate) =>
      ShoppingSession(
        id: s.id,
        houseId: s.houseId,
        userId: s.userId,
        listIds: s.listIds,
        stores: s.stores,
        activeStoreId: s.activeStoreId,
        includeUnassigned: s.includeUnassigned,
        isPrivate: isPrivate,
        allStores: s.allStores,
        billedTotal: s.billedTotal,
        billedCurrency: s.billedCurrency,
        lastSeenAt: s.lastSeenAt,
        memberIds: s.memberIds,
        live: s.live,
        closedAt: s.closedAt,
        abortedAt: s.abortedAt,
        undoneAt: s.undoneAt,
        createdAt: s.createdAt,
        updatedAt: s.updatedAt,
      );
}
