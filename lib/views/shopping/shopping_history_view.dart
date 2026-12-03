import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/shopping_estimate.dart';
import 'package:pantry_core/models/shopping_history_row.dart';
import 'package:pantry_core/models/store.dart';
import 'package:pantry_core/services/api_client.dart';
import 'package:pantry_core/services/auth_service.dart';
import 'package:pantry_core/services/house_service.dart';
import 'package:pantry_core/services/server_version_service.dart';
import 'package:pantry_core/services/shopping_service.dart';
import 'package:pantry_core/services/store_service.dart';
import 'package:pantry_core/sync/sync_manager.dart';
import 'package:pantry_core/sync/sync_op.dart';
import 'package:pantry_core/utils/date_format.dart';
import 'package:pantry/utils/form_factor.dart';
import 'package:pantry_core/utils/text_direction.dart';
import 'package:pantry/theme/app_theme.dart';
import 'package:pantry/utils/app_toast.dart';
import 'package:pantry_core/utils/search_match.dart';
import 'package:pantry/views/checklists/swipe_reveal_row.dart';
import 'package:pantry/views/shopping/delete_trip_dialog.dart';
import 'package:pantry/views/shopping/shopping_review_view.dart';
import 'package:pantry/views/shopping/undo_trip_dialog.dart';
import 'package:pantry/widgets/context_menu.dart';
import 'package:pantry/widgets/member_avatar.dart';
import 'package:pantry/widgets/search_field.dart';
import 'package:pantry/widgets/search_highlight.dart';
import 'package:pantry/widgets/selection_bar.dart';
import 'package:pantry/widgets/readable_width.dart';
import 'package:pantry/widgets/refresh_shortcuts.dart';

/// List of closed trips. A Mine/House scope toggle selects which trips are
/// shown; tapping a row opens its per-store summary, which the shopper who
/// made the trip can open for amending.
class ShoppingHistoryView extends StatefulWidget {
  final int houseId;

  /// Called once a trip was undone, so whoever opened the history can reload
  /// the lists and inventories it changed.
  final VoidCallback? onTripUndone;

  const ShoppingHistoryView({
    super.key,
    required this.houseId,
    this.onTripUndone,
  });

  @override
  State<ShoppingHistoryView> createState() => _ShoppingHistoryViewState();
}

class _ShoppingHistoryViewState extends State<ShoppingHistoryView> {
  static const _pageSize = 30;
  ShoppingService get _service => ShoppingService.instance;

  ShoppingHistoryScope _scope = ShoppingHistoryScope.mine;

  /// Only the shopper who made a trip may amend its totals, so the House scope
  /// reads a housemate's trip without an edit action.
  final String? _currentUserId = AuthService.instance.credentials?.loginName;

  final List<ShoppingHistoryRow> _rows = [];
  Map<int, Store> _stores = {};
  Map<String, String> _memberNames = {};

  SearchQuery _search = SearchQuery('');

  /// A server that can search history also finds trips by the items bought on
  /// them, which a history row doesn't carry, and pages through matches only.
  bool get _serverSearch => ServerFeature.shoppingHistorySearch;

  /// The search the loaded rows were fetched for, on a server that searches.
  String _fetchedSearch = '';

  Timer? _searchDebounce;

  /// Bumped by each reload, so a page that lands after the scope or search
  /// changed is dropped rather than mixed into the new list.
  int _generation = 0;

  /// Trips the in-app search finds by store or by who shopped. Item names
  /// aren't on a history row, so they can't be matched here.
  List<ShoppingHistoryRow> get _shownRows => _search.isEmpty || _serverSearch
      ? _rows
      : [
          for (final r in _rows)
            if (_search.matches([
              ...r.stores,
              for (final id in {r.userId, ...r.memberIds}) _memberNames[id],
            ]))
              r,
        ];

  /// The server is asked once typing pauses. Searching in the app instead has
  /// to see every trip, and history arrives a page at a time, so it keeps
  /// loading pages until there are none left.
  void _setSearch(SearchQuery query) {
    setState(() => _search = query);
    if (_serverSearch) {
      _searchDebounce?.cancel();
      final text = query.words.join(' ');
      if (text == _fetchedSearch) return;
      _searchDebounce = Timer(const Duration(milliseconds: 300), () {
        if (mounted) unawaited(_reload());
      });
    } else if (query.isNotEmpty) {
      unawaited(_loadAllPages());
    }
  }

  /// Loads the next page while an in-app search is on. Each page that lands
  /// asks for the next, so a load already in flight, or a reload for a new
  /// scope, carries the search through to the end too.
  Future<void> _loadAllPages() async {
    if (!mounted ||
        _serverSearch ||
        _search.isEmpty ||
        !_hasMore ||
        _loading ||
        _loadingMore) {
      return;
    }
    setState(() => _loadingMore = true);
    await _fetch();
  }

  bool _loading = true;
  bool _loadingMore = false;
  bool _hasMore = true;
  String? _error;

  StreamSubscription<SyncOpApplied>? _appliedSub;

  @override
  void dispose() {
    _appliedSub?.cancel();
    _searchDebounce?.cancel();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _appliedSub = SyncManager.instance.onApplied.listen(_onSyncApplied);
    _stores = {
      for (final s
          in StoreService.instance.getCached(widget.houseId) ?? const [])
        s.id: s,
    };
    _memberNames = {
      for (final mm
          in HouseService.instance.getCachedMembers(widget.houseId) ?? const [])
        mm.userId: mm.displayName,
    };
    _reload();
  }

  Future<void> _reload() async {
    _searchDebounce?.cancel();
    setState(() {
      _generation++;
      if (_serverSearch) _fetchedSearch = _search.words.join(' ');
      _loading = true;
      _loadingMore = false;
      _error = null;
      _rows.clear();
      _hasMore = true;
    });
    // Refresh reference data best-effort (names/store labels on the cards).
    unawaited(_loadReferenceData());
    await _fetch(reset: true);
  }

  Future<void> _loadReferenceData() async {
    try {
      final stores = await StoreService.instance.getStores(widget.houseId);
      final members = await HouseService.instance.getMembers(widget.houseId);
      if (!mounted) return;
      setState(() {
        _stores = {for (final s in stores) s.id: s};
        _memberNames = {for (final mm in members) mm.userId: mm.displayName};
      });
    } catch (_) {
      /* keep cached */
    }
  }

  Future<void> _fetch({bool reset = false}) async {
    final generation = _generation;
    try {
      final rows = await _service.getHistory(
        widget.houseId,
        scope: _scope,
        limit: _pageSize,
        offset: reset ? 0 : _rows.length,
        search: _fetchedSearch,
      );
      if (!mounted || generation != _generation) return;
      setState(() {
        _rows.addAll([
          for (final r in rows)
            if (!_deleting.contains(r.id)) r,
        ]);
        _hasMore = rows.length == _pageSize;
        _loading = false;
        _loadingMore = false;
      });
      unawaited(_loadAllPages());
    } catch (_) {
      if (!mounted || generation != _generation) return;
      setState(() {
        _loading = false;
        _loadingMore = false;
        if (_rows.isEmpty) _error = m.shopping.loadFailed;
      });
    }
  }

  Future<void> _loadMore() async {
    if (_loadingMore || !_hasMore) return;
    setState(() => _loadingMore = true);
    await _fetch();
  }

  void _setScope(ShoppingHistoryScope scope) {
    if (scope == _scope) return;
    setState(() => _scope = scope);
    _reload();
  }

  Future<void> _openSummary(ShoppingHistoryRow row) async {
    final amended = await Navigator.of(context).push<bool>(
      MaterialPageRoute<bool>(
        builder: (_) => ShoppingReviewView(
          houseId: widget.houseId,
          sessionId: row.id,
          mode: ShoppingReviewMode.history,
          stores: _stores,
          canEditBilled:
              row.userId == _currentUserId && !row.isCancelled && !row.isUndone,
          onDelete: _canDelete(row) ? () => _deleteAndRemove(row) : null,
        ),
      ),
    );
    if (amended == true) await _refreshRow(row.id);
  }

  /// Only the shopper who started a trip may delete it; joining one, or seeing
  /// it in the House scope, is not enough.
  bool _canDelete(ShoppingHistoryRow row) =>
      ServerFeature.shoppingHistoryDelete && row.userId == _currentUserId;

  /// Sends the delete and reports whether it landed, toasting when it didn't.
  /// Removing the row is left to the caller, because a swiped-away card must
  /// leave the list only once its dismiss animation has finished.
  Future<bool> _delete(ShoppingHistoryRow row) async {
    try {
      await _service.deleteSession(widget.houseId, row.id);
      return true;
    } on ApiException catch (e) {
      showAppToast(message: m.shopping.deleteTripFailed, kind: ToastKind.error);
      // The trip is still live, so the list no longer matches the server.
      if (e.statusCode == 409 && mounted) unawaited(_reload());
      return false;
    } catch (_) {
      showAppToast(message: m.shopping.deleteTripFailed, kind: ToastKind.error);
      return false;
    }
  }

  /// The server row is gone too, so dropping it locally keeps the next page's
  /// offset (`_rows.length`) in line without a refetch.
  void _removeRow(int sessionId) {
    if (!mounted) return;
    setState(() => _rows.removeWhere((r) => r.id == sessionId));
  }

  /// Swiped away but not yet deleted on the server, while Undo is still on
  /// offer. A fetch in that window would otherwise bring them back.
  final Set<int> _deleting = {};

  /// A swiped trip leaves the list at once and is deleted only once its Undo
  /// toast has closed, since a deleted trip can't be brought back.
  void _swipeDelete(ShoppingHistoryRow row) {
    final index = _rows.indexWhere((r) => r.id == row.id);
    if (index == -1) return;
    _deleting.add(row.id);
    setState(() => _rows.removeAt(index));
    void putBack() {
      _deleting.remove(row.id);
      if (!mounted || _rows.any((r) => r.id == row.id)) return;
      setState(() => _rows.insert(index.clamp(0, _rows.length), row));
    }

    showDeferredUndoToast(
      message: m.shopping.tripDeleted,
      undoLabel: m.shopping.undo,
      onUndo: putBack,
      commit: () async {
        if (await _delete(row)) {
          _deleting.remove(row.id);
        } else {
          putBack();
        }
      },
    );
  }

  /// Selecting trips works as it does for list items: entered from a trip's
  /// menu, then a tap adds or removes a trip.
  bool _selecting = false;
  final Set<int> _selectedIds = {};

  void _startSelection(ShoppingHistoryRow row) => setState(() {
    _selecting = true;
    _selectedIds.add(row.id);
  });

  void _toggleSelected(ShoppingHistoryRow row) => setState(() {
    if (!_selectedIds.remove(row.id)) _selectedIds.add(row.id);
    if (_selectedIds.isEmpty) _selecting = false;
  });

  void _exitSelection() => setState(() {
    _selecting = false;
    _selectedIds.clear();
  });

  void _selectAll() => setState(() {
    _selectedIds.addAll([
      for (final r in _shownRows)
        if (_canDelete(r)) r.id,
    ]);
  });

  SelectionActions _selectionActions() => SelectionActions(
    primary: [
      SelectionAction(
        icon: Icons.delete_outline,
        label: m.common.delete,
        onTap: _selectedIds.isEmpty ? null : _deleteSelected,
      ),
    ],
  );

  Future<void> _deleteSelected() async {
    if (!await confirmDeleteTrip(context)) return;
    final rows = [
      for (final r in _rows)
        if (_selectedIds.contains(r.id)) r,
    ];
    _exitSelection();
    for (final row in rows) {
      await _deleteAndRemove(row);
    }
  }

  Future<bool> _deleteAndRemove(ShoppingHistoryRow row) async {
    final deleted = await _delete(row);
    if (deleted) _removeRow(row.id);
    return deleted;
  }

  Future<void> _confirmAndDelete(ShoppingHistoryRow row) async {
    if (!await confirmDeleteTrip(context)) return;
    await _deleteAndRemove(row);
  }

  bool _canUndo(ShoppingHistoryRow row) =>
      ServerFeature.shoppingUndoTrip && row.canBeUndoneBy(_currentUserId);

  Future<void> _confirmAndUndo(ShoppingHistoryRow row) async {
    if (!await confirmUndoTrip(context)) return;
    try {
      final result = await _service.undoSession(widget.houseId, row.id);
      widget.onTripUndone?.call();
      if (!mounted) return;
      if (result.skipped.isEmpty) {
        showAppToast(message: m.shopping.undoTripDone);
      } else {
        unawaited(showUndoSkipped(context, result.skipped));
      }
    } on ApiException catch (e) {
      showAppToast(
        message: e.statusCode == 409
            ? m.shopping.undoTripConflict
            : m.shopping.undoTripFailed,
        kind: ToastKind.error,
      );
    } catch (_) {
      showAppToast(message: m.shopping.undoTripFailed, kind: ToastKind.error);
    }
    // Either way the row may have moved on: undone now, or by whoever got
    // there first.
    await _refreshRow(row.id);
  }

  /// A typed total is queued rather than sent, so it reaches the server — and
  /// with it the row's recomputed total — whenever the queue drains, which on a
  /// bad link is long after the summary was closed.
  void _onSyncApplied(SyncOpApplied e) {
    if (e.op.entity != SyncEntity.shoppingSession) return;
    if (e.op.houseId != widget.houseId) return;
    final sessionId = e.op.parentId;
    if (sessionId == null) return;
    if (!_rows.any((r) => r.id == sessionId)) return;
    unawaited(_refreshRow(sessionId));
  }

  /// Pull an amended trip's row back down so the total on the card matches what
  /// was typed. Rows come back in a fixed order, so a row's position is a
  /// stable offset; a shifted position — a trip closed while this one was open
  /// — falls back to a full reload rather than writing over the wrong row.
  Future<void> _refreshRow(int sessionId) async {
    final index = _rows.indexWhere((r) => r.id == sessionId);
    if (index < 0) return;
    try {
      final fetched = await _service.getHistory(
        widget.houseId,
        scope: _scope,
        limit: 1,
        offset: index,
        search: _fetchedSearch,
      );
      if (!mounted) return;
      if (fetched.length == 1 && fetched.first.id == sessionId) {
        setState(() => _rows[index] = fetched.first);
      } else {
        await _reload();
      }
    } catch (_) {
      // Non-fatal: the card keeps the older figure until the next refresh.
    }
  }

  @override
  Widget build(BuildContext context) {
    final selectionParts = _selecting
        ? SelectionAppBarParts(
            context: context,
            countLabel: m.common.selected(_selectedIds.length),
            onClose: _exitSelection,
            onSelectAll: _selectAll,
            onClear: _exitSelection,
            actions: _selectionActions(),
          )
        : null;
    return RefreshShortcuts(
      onRefresh: _reload,
      child: PopScope(
        canPop: !_selecting,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) _exitSelection();
        },
        child: Scaffold(
          appBar: selectionParts == null
              ? AppBar(
                  title: Text(m.shopping.historyTitle),
                  actions: [
                    if (usesPointer(context))
                      IconButton(
                        icon: const Icon(Icons.refresh),
                        tooltip: m.common.refresh,
                        onPressed: _reload,
                      ),
                  ],
                )
              : AppBar(
                  leading: selectionParts.leading,
                  title: selectionParts.title,
                  actions: selectionParts.actions,
                ),
          bottomNavigationBar: _selecting && selectionActionsAtBottom(context)
              ? SelectionBar(actions: _selectionActions())
              : null,
          body: ReadableWidth(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: SegmentedButton<ShoppingHistoryScope>(
                    segments: [
                      ButtonSegment(
                        value: ShoppingHistoryScope.mine,
                        label: Text(m.shopping.scopeMine),
                      ),
                      ButtonSegment(
                        value: ShoppingHistoryScope.house,
                        label: Text(m.shopping.scopeHouse),
                      ),
                    ],
                    selected: {_scope},
                    onSelectionChanged: (s) => _setScope(s.first),
                  ),
                ),
                Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(12, 0, 12, 4),
                  child: SearchField(onChanged: _setSearch),
                ),
                Expanded(
                  child: SearchHighlightScope(
                    query: _search,
                    child: _buildBody(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBody() {
    if (_loading) return const Center(child: CircularProgressIndicator());
    if (_error != null) {
      return _ErrorRetry(message: _error!, onRetry: _reload);
    }
    final searching = _search.isNotEmpty;
    if (_rows.isEmpty && searching && _serverSearch) {
      return Center(child: Text(m.common.noSearchResults));
    }
    if (_rows.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Text(
            _scope == ShoppingHistoryScope.mine
                ? m.shopping.noTripsYet
                : m.shopping.noHouseTripsYet,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      );
    }
    final rows = _shownRows;
    final loadsRestItself = searching && !_serverSearch;
    if (rows.isEmpty && searching && !_hasMore) {
      return Center(child: Text(m.common.noSearchResults));
    }
    return RefreshIndicator(
      onRefresh: _reload,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        itemCount: rows.length + (_hasMore ? 1 : 0),
        itemBuilder: (context, index) {
          if (index >= rows.length) {
            return Padding(
              padding: const EdgeInsets.all(12),
              child: Center(
                child: _loadingMore || loadsRestItself
                    ? const CircularProgressIndicator()
                    : OutlinedButton(
                        onPressed: _loadMore,
                        child: Text(m.shopping.loadMore),
                      ),
              ),
            );
          }
          final row = rows[index];
          final canDelete = _canDelete(row);
          final card = _HistoryCard(
            row: row,
            memberName: _memberNames[row.userId],
            selected: _selecting ? _selectedIds.contains(row.id) : null,
            onTap: _selecting
                ? (canDelete ? () => _toggleSelected(row) : null)
                : () => _openSummary(row),
            onSelect: canDelete && !_selecting
                ? () => _startSelection(row)
                : null,
            onDelete: canDelete ? () => _confirmAndDelete(row) : null,
            onUndo: _canUndo(row) ? () => _confirmAndUndo(row) : null,
          );
          // A swipe is awkward with a mouse or trackpad; a pointer reaches the
          // same action through the card's menu instead.
          if (!canDelete || usesPointer(context) || _selecting) return card;
          final cs = Theme.of(context).colorScheme;
          return SwipeRevealRow(
            key: ValueKey('trip-${row.id}'),
            hoverWithPointer: false,
            endActions: [
              SwipeAction(
                icon: Icons.delete_outline,
                label: m.common.delete,
                tint: cs.onErrorContainer,
                background: cs.errorContainer,
                onPressed: () => _swipeDelete(row),
                carriesRow: true,
              ),
            ],
            child: card,
          );
        },
      ),
    );
  }
}

class _HistoryCard extends StatelessWidget {
  final ShoppingHistoryRow row;
  final String? memberName;

  /// Null while the trip can't be acted on, such as another shopper's trip
  /// during a selection.
  final VoidCallback? onTap;

  /// Whether the trip is picked, while selecting; null otherwise.
  final bool? selected;

  /// Starts a selection with this trip; null when it can't be selected.
  final VoidCallback? onSelect;

  /// Asks to delete the trip; null when the viewer may not.
  final VoidCallback? onDelete;

  /// Asks to undo the trip; null when the viewer may not.
  final VoidCallback? onUndo;

  const _HistoryCard({
    required this.row,
    required this.memberName,
    required this.onTap,
    this.selected,
    this.onSelect,
    this.onDelete,
    this.onUndo,
  });

  bool get _hasActions =>
      onSelect != null || onDelete != null || onUndo != null;

  List<ContextMenuAction> _menuActions() => [
    if (onSelect case final select?)
      ContextMenuAction(
        icon: Icons.check_circle_outline,
        label: m.common.select,
        onSelected: select,
      ),
    if (onUndo case final undo?)
      ContextMenuAction(
        icon: Icons.undo,
        label: m.shopping.undoTrip,
        onSelected: undo,
      ),
    if (onDelete case final delete?)
      ContextMenuAction(
        icon: Icons.delete_outline,
        label: m.shopping.deleteTrip,
        destructive: true,
        onSelected: delete,
      ),
  ];

  /// Human trip duration (createdAt → closedAt), or null when still open.
  String? get _duration {
    final closed = row.closedAt;
    if (closed == null) return null;
    final secs = closed - row.createdAt;
    if (secs < 60) return '${secs < 0 ? 0 : secs}s';
    final mins = (secs / 60).round();
    if (mins < 60) return '${mins}m';
    final h = mins ~/ 60;
    final rem = mins % 60;
    return rem == 0 ? '${h}h' : '${h}h ${rem}m';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final total = formatCurrencyAmounts(row.grandTotal);
    final when = row.closedAt ?? row.createdAt;
    final duration = _duration;
    final timeLabel = duration == null
        ? formatDate(when)
        : '${formatDate(when)} · $duration';
    final selecting = selected != null;
    final hasMenu = _hasActions && !selecting;
    final showTotal = !row.isCancelled && !row.isUndone;

    final card = Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      color: selected == true ? theme.colorScheme.primaryContainer : null,
      child: InkWell(
        onTap: onTap,
        onLongPress: selecting ? onTap : null,
        borderRadius: BorderRadius.circular(SurfaceRadius.card),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (selecting)
                SizedBox.square(
                  dimension: 32,
                  child: Icon(
                    selected!
                        ? Icons.check_circle
                        : Icons.radio_button_unchecked,
                    color: selected!
                        ? theme.colorScheme.primary
                        : theme.colorScheme.onSurfaceVariant,
                  ),
                )
              else
                MemberAvatar(
                  userId: row.userId,
                  displayName: memberName ?? row.userId,
                  size: 32,
                ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _StorePath(stores: row.stores),
                    const SizedBox(height: 4),
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        _Chip(icon: Icons.schedule, label: timeLabel),
                        if (row.isCancelled)
                          _Chip(
                            icon: Icons.cancel_outlined,
                            label: m.shopping.cancelledBadge,
                          )
                        else
                          _Chip(
                            icon: Icons.check_circle_outline,
                            label: m.shopping.itemsCount(row.itemCount),
                          ),
                        if (row.isUndone)
                          _Chip(
                            icon: Icons.undo,
                            label: m.shopping.undoneBadge,
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              if (showTotal) ...[
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: AppSurfaces.of(context).chip(selected: true),
                  child: Text(
                    total ?? '—',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: theme.colorScheme.primary,
                    ),
                  ),
                ),
              ],
              if (hasMenu && usesPointer(context)) ...[
                const SizedBox(width: 4),
                ContextMenuButton(
                  actions: _menuActions,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ],
            ],
          ),
        ),
      ),
    );

    if (!hasMenu) return card;
    return ContextMenuArea(actions: _menuActions, child: card);
  }
}

/// The store visit path ("A → B → C") rendered with Material arrow icons
/// between store names, or the "no store" label when the trip was storeless.
class _StorePath extends StatelessWidget {
  final List<String> stores;

  const _StorePath({required this.stores});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    if (stores.isEmpty) {
      return Text(m.shopping.noStorePath, style: theme.textTheme.titleSmall);
    }
    return Wrap(
      spacing: 4,
      runSpacing: 2,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        for (var i = 0; i < stores.length; i++) ...[
          if (i > 0)
            Icon(
              Icons.arrow_right_alt,
              size: 16,
              color: theme.colorScheme.onSurfaceVariant,
            ),
          HighlightedText(
            stores[i],
            textDirection: detectTextDirection(stores[i]),
            style: theme.textTheme.titleSmall,
          ),
        ],
      ],
    );
  }
}

class _Chip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _Chip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    return Container(
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: 8,
        vertical: 4,
      ),
      decoration: AppSurfaces.of(context).chip(),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: cs.onSurfaceVariant),
          const SizedBox(width: 4),
          Text(
            label,
            style: theme.textTheme.labelSmall?.copyWith(
              color: cs.onSurfaceVariant,
            ),
          ),
        ],
      ),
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
