import 'package:material_ui/material_ui.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/checklist.dart';
import 'package:pantry_core/models/house.dart';
import 'package:pantry_core/models/list_kind.dart';
import 'package:pantry_core/models/shopping_estimate.dart';
import 'package:pantry_core/models/shopping_put_away.dart';
import 'package:pantry_core/models/shopping_reminder.dart';
import 'package:pantry_core/models/shopping_review.dart';
import 'package:pantry_core/models/store.dart';
import 'package:pantry_core/services/checklist_service.dart';
import 'package:pantry_core/services/house_service.dart';
import 'package:pantry_core/services/server_version_service.dart';
import 'package:pantry_core/services/shopping_service.dart';
import 'package:pantry_core/sync/sync_ids.dart';
import 'package:pantry_core/sync/sync_manager.dart';
import 'package:pantry_core/sync/sync_op.dart';
import 'package:pantry_core/utils/color.dart';
import 'package:pantry_core/utils/currencies.dart';
import 'package:pantry_core/utils/price.dart';
import 'package:pantry_core/utils/store_icons.dart';
import 'package:pantry_core/utils/text_direction.dart';
import 'package:pantry/views/shopping/delete_trip_dialog.dart';
import 'package:pantry/views/shopping/shopping_put_away_section.dart';
import 'package:pantry/views/shopping/shopping_reminder_block.dart';

/// Which review the screen renders. [advance] shows only the store being left
/// (a till summary before moving on); [close] shows the whole trip with
/// editable totals and a confirm to finish; [history] is a past trip, read-only
/// until its shopper opts into amending the totals.
enum ShoppingReviewMode { advance, close, history }

/// Full-screen review of a trip. Loads `…/review` (live) or `…/summary`
/// (history). Pops `true` when the user confirms the transition (advance /
/// finish), or — in history mode — when a total was amended; billed-total edits
/// are persisted independently as they happen.
class ShoppingReviewView extends StatefulWidget {
  final int houseId;
  final int sessionId;
  final ShoppingReviewMode mode;

  /// The active store being left, for [ShoppingReviewMode.advance] narrowing.
  final int? activeStoreId;
  final Map<int, Store> stores;

  /// The trip shopped every store as one list, so its storeless group is the
  /// whole trip rather than items that belong to no store.
  final bool allStores;

  /// Reminders for the moment surfaced at the top (advance → on_store_advance,
  /// close → on_close). Already filtered to enabled and ordered.
  final List<ShoppingReminder> reminders;
  final VoidCallback? onManageReminders;

  /// Whether the caller may amend what was paid on a finished trip, which is
  /// also what decides whether it can be opened for amending at all. A trip in
  /// history belongs to the shopper who ran it; everyone else reads it.
  final bool canEditBilled;

  /// Deletes this finished trip and reports whether it went through; null
  /// when the viewer may not delete it. The screen asks for confirmation
  /// first and closes once the trip is gone.
  final Future<bool> Function()? onDelete;

  /// [ShoppingReviewMode.close]: handed the put-away changes as the finish is
  /// confirmed, for the close request to carry. Only items whose storages
  /// were changed are in it.
  final ValueChanged<List<PutAwayEntry>>? onPutAway;

  const ShoppingReviewView({
    super.key,
    required this.houseId,
    required this.sessionId,
    required this.mode,
    required this.stores,
    this.activeStoreId,
    this.allStores = false,
    this.reminders = const [],
    this.onManageReminders,
    this.canEditBilled = true,
    this.onDelete,
    this.onPutAway,
  });

  @override
  State<ShoppingReviewView> createState() => _ShoppingReviewViewState();
}

class _ShoppingReviewViewState extends State<ShoppingReviewView> {
  ShoppingService get _service => ShoppingService.instance;

  /// Whether a finished trip has been opened for amending. A past trip reads
  /// as a record until its shopper asks to correct what they paid.
  bool _editing = false;

  /// Whether a billed total was written while this screen was open, so the
  /// history row it was opened from can catch up with the new figure.
  bool _amended = false;

  bool get _readOnly => widget.mode == ShoppingReviewMode.history && !_editing;

  ShoppingReview? _review;
  bool _loading = true;
  String? _error;

  /// House's remembered currency, used to preselect the billed-total dropdown
  /// for a store that hasn't been billed yet. Seeded from cache, then refreshed.
  String _lastCurrency = defaultCurrency;

  // Finishing a trip says where what was bought goes. Each item starts where
  // its tick restocked it; only the items whose storages change are sent.
  List<ChecklistList> _inventories = const [];
  PutAwayDraft _putAway = {};

  // The server refuses a put-away from a member who may not check items.
  bool get _putAwayEnabled =>
      widget.mode == ShoppingReviewMode.close &&
      ServerFeature.shoppingPutAway &&
      _canCheckItems;

  bool get _canCheckItems =>
      HouseService.instance
          .getCached()
          ?.where((h) => h.id == widget.houseId)
          .firstOrNull
          ?.effectivePermissions
          .canCheckItems ??
      true;

  /// Every item ticked on the trip, once, whichever store it was ticked at.
  List<ListItem> get _checkedItems {
    final seen = <int>{};
    return [
      for (final store in _review?.stores ?? const <ShoppingReviewStore>[])
        for (final item in store.items)
          if (seen.add(item.id)) item,
    ];
  }

  bool get _showPutAway =>
      _putAwayEnabled && _inventories.isNotEmpty && _checkedItems.isNotEmpty;

  @override
  void initState() {
    super.initState();
    _lastCurrency =
        ChecklistService.instance.cache.get<String>(
          'lastCurrency:${widget.houseId}',
        ) ??
        defaultCurrency;
    _load();
    _refreshLastCurrency();
  }

  Future<void> _refreshLastCurrency() async {
    try {
      final code = await ChecklistService.instance.getLastCurrencyPref(
        widget.houseId,
      );
      ChecklistService.instance.cache.set(
        'lastCurrency:${widget.houseId}',
        code,
      );
      if (!mounted) return;
      setState(() => _lastCurrency = code);
    } catch (_) {
      // Non-fatal: fall back to the cached/seeded value.
    }
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final inventories = _putAwayEnabled ? _loadInventories() : null;
      final review = widget.mode == ShoppingReviewMode.history
          ? await _service.getSummary(widget.houseId, widget.sessionId)
          : await _service.getReview(widget.houseId, widget.sessionId);
      final inventoryLists = await inventories;
      if (!mounted) return;
      setState(() {
        _review = review;
        if (inventoryLists != null) _inventories = inventoryLists;
        _putAway = putAwayDraft(_checkedItems);
        _loading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = m.shopping.loadFailed;
      });
    }
  }

  /// The house's inventories, for the put-away section. Falls back to the
  /// cached ones offline, and to none at all, which only hides the section.
  Future<List<ChecklistList>> _loadInventories() async {
    final service = ChecklistService.instance;
    try {
      return await service.getLists(widget.houseId, kind: ListKind.inventory);
    } catch (_) {
      return service.getCachedListsOfKind(widget.houseId, ListKind.inventory) ??
          const [];
    }
  }

  /// What the screen draws: the fetched review with the queue laid over it.
  ShoppingReview? get _shownReview {
    final review = _review;
    return review == null ? null : _withPendingBilled(review);
  }

  /// The store groups to render. In advance mode, only the store being left.
  List<ShoppingReviewStore> _visibleStores(ShoppingReview? review) {
    final all = review?.stores ?? const <ShoppingReviewStore>[];
    if (widget.mode != ShoppingReviewMode.advance) return all;
    return all.where((s) => s.storeId == widget.activeStoreId).toList();
  }

  /// Record what a till charged. Queued, not sent: it is the one figure the
  /// user is standing at a till to type, and a till is where the link is worst.
  /// Safe to queue because a billed total is an absolute write — it converges
  /// rather than accumulating, so landing after someone else set the same field
  /// does not double it.
  void _saveBilled(ShoppingReviewStore store, double? total, String currency) {
    _rememberCurrency(currency);
    SyncManager.instance.enqueue(
      SyncOp(
        uuid: SyncIds.newOpUuid(),
        entity: SyncEntity.shoppingSession,
        op: SyncOpKind.update,
        houseId: widget.houseId,
        parentId: widget.sessionId,
        entityId: store.storeId,
        body: {
          'billedTotal': total,
          'billedCurrency': total == null ? null : currency,
        },
        createdAt: DateTime.now().millisecondsSinceEpoch,
      ),
    );
    _amended = true;
    // The figure is now the queue's, so anything drawn from the fetched review
    // — this screen on its next build, and the read-only totals — has to read
    // it through the overlay.
    if (mounted) setState(() {});
  }

  /// [review] with every billed total still waiting in the queue laid back over
  /// it. The queue wins over any snapshot: a review fetched after a figure was
  /// typed but before it drained still carries the server's older value.
  ShoppingReview _withPendingBilled(ShoppingReview review) {
    final pending = SyncManager.instance.pendingSessionBilled(
      widget.houseId,
      widget.sessionId,
    );
    if (pending.isEmpty) return review;
    return ShoppingReview(
      stores: [
        for (final store in review.stores)
          if (pending.containsKey(store.storeId))
            store.withBilled(
              total: pending[store.storeId]!.total,
              currency: pending[store.storeId]!.currency,
            )
          else
            store,
      ],
      grandTotal: review.grandTotal,
      uncheckedCount: review.uncheckedCount,
    );
  }

  /// Persist the currency the user picked so the next session preselects it.
  Future<void> _rememberCurrency(String currency) async {
    if (currency == _lastCurrency) return;
    _lastCurrency = currency;
    ChecklistService.instance.cache.set(
      'lastCurrency:${widget.houseId}',
      currency,
    );
    try {
      await ChecklistService.instance.setLastCurrencyPref(
        widget.houseId,
        currency,
      );
    } catch (_) {
      // Non-fatal: the cached value still preselects within this session.
    }
  }

  String get _title => switch (widget.mode) {
    ShoppingReviewMode.advance => m.shopping.advanceTitle,
    ShoppingReviewMode.close => m.shopping.reviewTitle,
    ShoppingReviewMode.history =>
      _editing ? m.shopping.editTotalsTitle : m.shopping.reviewTitle,
  };

  /// Opting a finished trip in and out of amending, and deleting it. Absent
  /// everywhere else: mid-trip the totals are already editable, and a
  /// housemate reading someone else's trip has nothing to open.
  List<Widget>? get _actions {
    if (widget.mode != ShoppingReviewMode.history) return null;
    if (_editing) {
      return [
        TextButton(
          onPressed: () => setState(() => _editing = false),
          child: Text(m.shopping.doneEditing),
        ),
      ];
    }
    final actions = [
      if (widget.canEditBilled)
        IconButton(
          icon: const Icon(Icons.edit_outlined),
          tooltip: m.shopping.editTotals,
          onPressed: () => setState(() => _editing = true),
        ),
      if (widget.onDelete != null)
        IconButton(
          icon: const Icon(Icons.delete_outline),
          tooltip: m.shopping.deleteTrip,
          onPressed: _delete,
        ),
    ];
    return actions.isEmpty ? null : actions;
  }

  Future<void> _delete() async {
    if (!await confirmDeleteTrip(context)) return;
    final deleted = await widget.onDelete!();
    if (!deleted || !mounted) return;
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final scaffold = _buildScaffold(context);
    if (widget.mode != ShoppingReviewMode.history) return scaffold;
    // Leaving an amended trip carries the news back to the row it was opened
    // from, which still shows the total from before the correction.
    return PopScope<bool>(
      canPop: !_amended,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        Navigator.of(context).pop(true);
      },
      child: scaffold,
    );
  }

  Widget _buildScaffold(BuildContext context) {
    final theme = Theme.of(context);
    final review = _shownReview;
    return Scaffold(
      appBar: AppBar(title: Text(_title), actions: _actions),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
          ? _ErrorRetry(message: _error!, onRetry: _load)
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (widget.mode != ShoppingReviewMode.history) ...[
                  ShoppingReminderBlock(
                    reminders: widget.reminders,
                    onManage: widget.onManageReminders,
                  ),
                  const SizedBox(height: 16),
                ],
                for (final store in _visibleStores(review)) ...[
                  _StoreSection(
                    store: store,
                    storeName: _storeName(store.storeId),
                    storeColor: _storeColor(store.storeId),
                    storeIconData: _storeIcon(store.storeId),
                    fallbackCurrency: _lastCurrency,
                    readOnly: _readOnly || !widget.canEditBilled,
                    onSaveBilled: (total, currency) =>
                        _saveBilled(store, total, currency),
                  ),
                  const SizedBox(height: 16),
                ],
                if (widget.mode != ShoppingReviewMode.advance)
                  _GrandTotal(
                    review: review!,
                    finishing:
                        widget.mode == ShoppingReviewMode.close &&
                        ServerFeature.shoppingDeferredChecks,
                  ),
                if (_showPutAway) ...[
                  const SizedBox(height: 20),
                  ShoppingPutAwaySection(
                    houseId: widget.houseId,
                    items: _checkedItems,
                    inventories: _inventories,
                    draft: _putAway,
                    onChanged: (draft) => setState(() => _putAway = draft),
                  ),
                ],
              ],
            ),
      // A finished trip has no transition to confirm, amended or not: each
      // figure is saved as it is typed.
      bottomNavigationBar: widget.mode == ShoppingReviewMode.history
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.of(context).pop(false),
                        child: Text(m.common.cancel),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: _loading ? null : _confirm,
                        icon: Icon(
                          widget.mode == ShoppingReviewMode.advance
                              ? Icons.arrow_forward
                              : Icons.flag,
                        ),
                        label: Text(
                          widget.mode == ShoppingReviewMode.advance
                              ? m.shopping.nextStore
                              : m.shopping.finishTrip,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
      backgroundColor: theme.colorScheme.surface,
    );
  }

  void _confirm() {
    if (_showPutAway) {
      widget.onPutAway?.call(changedPutAway(_checkedItems, _putAway));
    }
    Navigator.of(context).pop(true);
  }

  String _storeName(int? storeId) {
    if (storeId == null) {
      return widget.allStores ? m.shopping.allItems : m.shopping.anyStore;
    }
    return widget.stores[storeId]?.name ?? m.shopping.anyStore;
  }

  Color? _storeColor(int? storeId) =>
      storeId == null ? null : parseHexColor(widget.stores[storeId]?.color);

  IconData _storeIcon(int? storeId) =>
      storeIcon(storeId == null ? null : widget.stores[storeId]?.icon);
}

class _StoreSection extends StatefulWidget {
  final ShoppingReviewStore store;
  final String storeName;
  final Color? storeColor;
  final IconData storeIconData;

  /// Currency to preselect when this store has no billed currency and its items
  /// carry no priced estimate — the house's remembered currency.
  final String fallbackCurrency;
  final bool readOnly;
  final void Function(double? total, String currency) onSaveBilled;

  const _StoreSection({
    required this.store,
    required this.storeName,
    required this.storeColor,
    required this.storeIconData,
    required this.fallbackCurrency,
    required this.readOnly,
    required this.onSaveBilled,
  });

  @override
  State<_StoreSection> createState() => _StoreSectionState();
}

class _StoreSectionState extends State<_StoreSection> {
  late final TextEditingController _billedCtrl;
  late String _currency;

  @override
  void initState() {
    super.initState();
    final billed = widget.store.billedTotal;
    _billedCtrl = TextEditingController(
      text: billed == null ? '' : _trim(billed),
    );
    _currency =
        widget.store.billedCurrency ??
        (widget.store.estimate.isNotEmpty
            ? widget.store.estimate.first.currency
            : widget.fallbackCurrency);
  }

  /// True when the picker is still showing the house fallback (nothing billed,
  /// no priced estimate, and the user hasn't touched it), so a late refresh of
  /// the remembered currency may safely re-seed it.
  bool get _showingFallback =>
      widget.store.billedCurrency == null && widget.store.estimate.isEmpty;

  @override
  void didUpdateWidget(_StoreSection old) {
    super.didUpdateWidget(old);
    if (_showingFallback &&
        _currency == old.fallbackCurrency &&
        widget.fallbackCurrency != old.fallbackCurrency) {
      setState(() => _currency = widget.fallbackCurrency);
    }
  }

  static String _trim(double v) {
    if (v == v.truncateToDouble()) return v.toInt().toString();
    return v.toString();
  }

  @override
  void dispose() {
    _billedCtrl.dispose();
    super.dispose();
  }

  void _persist() {
    final raw = _billedCtrl.text.trim().replaceAll(',', '.');
    final parsed = raw.isEmpty ? null : double.tryParse(raw);
    widget.onSaveBilled(parsed, _currency);
  }

  /// The bare estimate figure(s) used as the billed field's placeholder.
  String get _estimateHint {
    final est = widget.store.estimate;
    if (est.isEmpty) return '';
    final r = est.first;
    return r.min == r.max ? _trim(r.min) : '${_trim(r.min)}–${_trim(r.max)}';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final store = widget.store;
    final estimateLabel = formatShoppingEstimate(store.estimate);

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  widget.storeIconData,
                  color: widget.storeColor ?? cs.primary,
                  size: 22,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    widget.storeName,
                    textDirection: detectTextDirection(widget.storeName),
                    style: theme.textTheme.titleMedium,
                  ),
                ),
                if (estimateLabel != null)
                  Text(
                    estimateLabel,
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: cs.onSurfaceVariant,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            for (final item in store.items)
              _ReviewItemRow(item: item, storeContext: store.storeId),
            if (store.noPriceCount > 0)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  m.shopping.itemsWithoutPrice(store.noPriceCount),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: cs.onSurfaceVariant,
                  ),
                ),
              ),
            if (!widget.readOnly) ...[
              const SizedBox(height: 12),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    flex: 2,
                    child: TextField(
                      controller: _billedCtrl,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: InputDecoration(
                        isDense: true,
                        labelText: m.shopping.actualPaid,
                        hintText: _estimateHint,
                        // A resting label hides the hint until focus; keep the
                        // estimate visible so it reads as the suggested figure.
                        floatingLabelBehavior: _estimateHint.isEmpty
                            ? null
                            : FloatingLabelBehavior.always,
                      ),
                      onTapOutside: (_) => _persist(),
                      onEditingComplete: _persist,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      initialValue: _currency,
                      isExpanded: true,
                      decoration: const InputDecoration(isDense: true),
                      items: [
                        // Keep an unknown server-supplied code selectable so
                        // the dropdown's value always matches exactly one item.
                        if (currencyByCode(_currency) == null)
                          DropdownMenuItem(
                            value: _currency,
                            child: Text(
                              _currency,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        for (final c in currencies)
                          DropdownMenuItem(
                            value: c.code,
                            child: Text(
                              '${c.code} ${c.symbol}',
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                      ],
                      onChanged: (v) {
                        if (v == null) return;
                        setState(() => _currency = v);
                        _persist();
                      },
                    ),
                  ),
                ],
              ),
            ] else if (store.billedTotal != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      m.shopping.actualPaid,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: cs.onSurfaceVariant,
                      ),
                    ),
                    Text(
                      CurrencyAmount(
                        currency: store.billedCurrency ?? defaultCurrency,
                        amount: store.billedTotal!,
                      ).label,
                      style: theme.textTheme.titleSmall,
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _ReviewItemRow extends StatelessWidget {
  final ListItem item;

  /// Store this review row belongs to (null for the store-less "Any store"
  /// group), so the price resolves for that store with the store-less fallback.
  final int? storeContext;

  const _ReviewItemRow({required this.item, required this.storeContext});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final price = item.formattedPriceFor(storeContext);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Expanded(
            child: Text(
              item.name,
              textDirection: detectTextDirection(item.name),
              style: theme.textTheme.bodyMedium,
            ),
          ),
          if (price != null)
            Text(
              price,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontFeatures: const [],
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
        ],
      ),
    );
  }
}

class _GrandTotal extends StatelessWidget {
  final ShoppingReview review;

  /// Says that finishing is what checks the items off, where trip checks wait
  /// for it.
  final bool finishing;

  const _GrandTotal({required this.review, this.finishing = false});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final total = formatShoppingEstimate(review.grandTotal);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(m.shopping.grandTotal, style: theme.textTheme.titleMedium),
            Text(
              total ?? '—',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        if (review.uncheckedCount > 0)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              m.shopping.itemsStillUnchecked(review.uncheckedCount),
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        if (finishing)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              m.shopping.finishChecksOff,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
      ],
    );
  }
}

class _ErrorRetry extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorRetry({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(message, textAlign: TextAlign.center),
            const SizedBox(height: 16),
            FilledButton(onPressed: onRetry, child: Text(m.common.retry)),
          ],
        ),
      ),
    );
  }
}
