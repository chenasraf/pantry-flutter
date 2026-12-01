import 'dart:async';

import 'package:flutter/material.dart';
import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/category.dart';
import 'package:pantry_core/models/checklist.dart';
import 'package:pantry_core/services/category_service.dart';
import 'package:pantry_core/services/checklist_service.dart';
import 'package:pantry_core/services/server_version_service.dart';
import 'package:pantry_core/sync/sync_ids.dart';
import 'package:pantry_core/sync/sync_manager.dart';
import 'package:pantry_core/sync/sync_op.dart';
import 'package:pantry_core/utils/category_icons.dart';
import 'package:pantry_core/utils/list_kind_strings.dart';
import 'package:pantry/utils/item_modal_route.dart';
import 'package:pantry_core/utils/search_match.dart';
import 'package:pantry/utils/form_factor.dart';
import 'package:pantry/views/categories/category_form_view.dart';
import 'package:pantry/views/categories/store_category_order_view.dart';
import 'package:pantry/widgets/search_field.dart';
import 'package:pantry/widgets/search_highlight.dart';
import 'package:pantry/widgets/sync_status.dart';

class CategoriesView extends StatefulWidget {
  final int houseId;

  /// The list the manager was opened from; narrows the view to that list's
  /// categories plus the globals. `null` shows every category in the house.
  final int? listId;

  const CategoriesView({super.key, required this.houseId, this.listId});

  @override
  State<CategoriesView> createState() => _CategoriesViewState();
}

class _CategoriesViewState extends State<CategoriesView> {
  static const _allSortKeys = ['custom', 'name_asc', 'name_desc'];
  List<String> get _sortKeys => ServerFeature.categorySort
      ? _allSortKeys
      : _allSortKeys.where((k) => k != 'custom').toList();

  List<Category> _categories = [];

  /// Lists in display order, used to group categories by scope and to label the
  /// per-list sections. Only loaded when the `category-lists` feature is on.
  List<ChecklistList> _lists = [];
  bool get _scopingEnabled => ServerFeature.categoryLists;

  /// [_categories] stays the full house set because reordering renumbers every
  /// category; narrowing it would drop the hidden ones from the persisted order.
  List<Category> get _visibleCategories =>
      (!_scopingEnabled || widget.listId == null)
      ? _categories
      : [
          for (final c in _categories)
            if (c.listId == null || c.listId == widget.listId) c,
        ];
  String _sort = 'custom';
  SearchQuery _search = SearchQuery('');

  List<Category> get _shownCategories => [
    for (final c in _visibleCategories)
      if (_search.matches([c.name])) c,
  ];

  /// Dragging renumbers the whole set, which a filtered list doesn't show.
  bool get _reorderable => _sort == 'custom' && _search.isEmpty;
  bool _isLoading = true;
  String? _error;

  StreamSubscription<SyncOpApplied>? _appliedSub;

  @override
  void initState() {
    super.initState();
    _appliedSub = SyncManager.instance.onApplied.listen(_onSyncApplied);
    _load();
  }

  @override
  void dispose() {
    _appliedSub?.cancel();
    super.dispose();
  }

  /// Swap a created category's temp id for its server id, keeping its place
  /// on screen; the server's sortOrder for it is house-relative and would
  /// shuffle it against the locally renumbered rest.
  void _onSyncApplied(SyncOpApplied applied) {
    final op = applied.op;
    final realId = applied.boundRealId;
    if (op.entity != SyncEntity.category || op.houseId != widget.houseId) {
      return;
    }
    if (realId == null || op.tempEntityId == null || !mounted) return;
    final index = _categories.indexWhere((c) => c.id == op.tempEntityId);
    if (index == -1) return;
    setState(() {
      _categories[index] = _categories[index].copyWith(id: realId);
    });
  }

  Future<void> _load() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final prefsFuture = ChecklistService.instance.getHousePrefs(
        widget.houseId,
      );
      final categoriesFuture = CategoryService.instance.getCategories(
        widget.houseId,
      );
      // Lists back the per-scope grouping; only needed when scoping is on.
      // Categories can be scoped to a list of any kind, and a failed fetch
      // falls back to the cache so sections keep their names.
      final listsFuture = _scopingEnabled
          ? ChecklistService.instance
                .getListsOfEveryKind(widget.houseId)
                .catchError(
                  (Object _) =>
                      ChecklistService.instance.getCachedListsOfEveryKind(
                        widget.houseId,
                      ) ??
                      const <ChecklistList>[],
                )
          : Future.value(const <ChecklistList>[]);
      final results = await Future.wait([
        prefsFuture,
        categoriesFuture,
        listsFuture,
      ]);
      if (!mounted) return;
      final prefs = results[0] as Map<String, dynamic>;
      final list = results[1] as List<Category>;
      final lists = results[2] as List<ChecklistList>;
      setState(() {
        var sort = prefs['categorySort'] as String? ?? 'custom';
        if (sort == 'custom' && !ServerFeature.categorySort) {
          sort = 'name_asc';
        }
        _sort = sort;
        _categories = CategoryService.sortCategories(list, _sort);
        _lists = ChecklistService.sortLists(lists, 'custom');
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
    }
  }

  Future<void> _setSort(String? value) async {
    if (value == null || value == _sort) return;
    setState(() {
      _sort = value;
      _categories = CategoryService.sortCategories(_categories, _sort);
    });
    try {
      await CategoryService.instance.setCategorySortPref(widget.houseId, value);
    } catch (e) {
      debugPrint('[CategoriesView] Failed to persist sort: $e');
    }
  }

  Future<void> _reorder(int oldIndex, int newIndex) async {
    if (_sort != 'custom') return;
    if (oldIndex == newIndex) return;
    final reordered = [..._categories];
    reordered.insert(newIndex, reordered.removeAt(oldIndex));
    _persistOrder(reordered);
  }

  /// Reorder within a single scope group. Only the dragged group's slice is
  /// reordered; the full house-wide sequence is then renumbered (the drag can't
  /// move a category across scopes — each group is its own reorderable).
  Future<void> _reorderGroup(
    _CategoryGroup group,
    int oldIndex,
    int newIndex,
  ) async {
    if (_sort != 'custom') return;
    if (oldIndex == newIndex) return;

    final reordered = [...group.categories];
    final moved = reordered.removeAt(oldIndex);
    reordered.insert(newIndex, moved);

    // Splice the reordered slice back into the full display order, keeping every
    // other group untouched.
    final flat = <Category>[];
    for (final g in _buildGroups(_categories)) {
      flat.addAll(g.listId == group.listId ? reordered : g.categories);
    }
    _persistOrder(flat);
  }

  /// Renumber [ordered] in place on screen as well as on the server: anything
  /// that re-sorts later (a create, an edit) sorts by sortOrder, so stale
  /// values would snap the list back to the order before the drag.
  void _persistOrder(List<Category> ordered) {
    final renumbered = [
      for (var i = 0; i < ordered.length; i++)
        ordered[i].copyWith(sortOrder: i),
    ];
    setState(() => _categories = renumbered);
    // Other screens read categories from the cache until their next fetch.
    CategoryService.instance.cacheCategories(widget.houseId, renumbered);
    final order = [
      for (final c in renumbered) {'id': c.id, 'sortOrder': c.sortOrder},
    ];
    SyncManager.instance.enqueue(
      SyncOp(
        uuid: SyncIds.newOpUuid(),
        entity: SyncEntity.category,
        op: SyncOpKind.reorder,
        houseId: widget.houseId,
        body: {'order': order},
        createdAt: DateTime.now().millisecondsSinceEpoch,
      ),
    );
  }

  /// Partition [cats] into scope groups: the global ("All lists") section
  /// first, then one section per list that has categories, in the lists'
  /// display order. Any category scoped to a list that isn't loaded (e.g.
  /// mid-removal) still gets a best-effort section so it stays visible.
  List<_CategoryGroup> _buildGroups(List<Category> cats) {
    final globals = [
      for (final c in cats)
        if (c.listId == null) c,
    ];
    final byList = <int, List<Category>>{};
    for (final c in cats) {
      final lid = c.listId;
      if (lid != null) byList.putIfAbsent(lid, () => []).add(c);
    }

    final groups = <_CategoryGroup>[];
    if (globals.isNotEmpty) {
      groups.add(
        _CategoryGroup(
          listId: null,
          title: m.categories.globalList,
          categories: globals,
        ),
      );
    }
    for (final list in _lists) {
      final cats = byList.remove(list.id);
      if (cats != null && cats.isNotEmpty) {
        groups.add(
          _CategoryGroup(
            listId: list.id,
            title: scopedListName(list, _lists),
            categories: cats,
          ),
        );
      }
    }
    // Orphans: scoped to a list we don't have loaded. Keep them addressable.
    for (final entry in byList.entries) {
      groups.add(
        _CategoryGroup(
          listId: entry.key,
          title: '#${entry.key}',
          categories: entry.value,
        ),
      );
    }
    return groups;
  }

  Future<void> _openStoreOrder() async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => StoreCategoryOrderView(houseId: widget.houseId),
      ),
    );
  }

  Future<void> _create() async {
    final created = await Navigator.of(context).push<Category>(
      itemModalRoute(
        context,
        CategoryFormView(houseId: widget.houseId, defaultListId: widget.listId),
      ),
    );
    if (created != null) {
      setState(() {
        _categories = CategoryService.sortCategories([
          ..._categories,
          created,
        ], _sort);
      });
    }
  }

  Future<void> _edit(Category category) async {
    final updated = await Navigator.of(context).push<Category>(
      itemModalRoute(
        context,
        CategoryFormView(houseId: widget.houseId, existing: category),
      ),
    );
    if (updated != null) {
      setState(() {
        final index = _categories.indexWhere((c) => c.id == updated.id);
        if (index != -1) {
          _categories[index] = updated;
          _categories = CategoryService.sortCategories(_categories, _sort);
        }
      });
    }
  }

  Future<void> _delete(Category category) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(m.categories.deleteConfirm),
        content: Text(m.categories.deleteConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(m.common.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(ctx).colorScheme.error,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(m.common.delete),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    setState(() {
      _categories = _categories.where((c) => c.id != category.id).toList();
    });
    SyncManager.instance.enqueue(
      SyncOp(
        uuid: SyncIds.newOpUuid(),
        entity: SyncEntity.category,
        op: SyncOpKind.delete,
        houseId: widget.houseId,
        entityId: category.id < 0 ? null : category.id,
        tempEntityId: category.id < 0 ? category.id : null,
        createdAt: DateTime.now().millisecondsSinceEpoch,
      ),
    );
  }

  Color? _parseColor(String hex) {
    if (hex.isEmpty) return null;
    hex = hex.replaceFirst('#', '');
    if (hex.length == 6) hex = 'FF$hex';
    final value = int.tryParse(hex, radix: 16);
    return value != null ? Color(value) : null;
  }

  String _sortLabel(String key) => switch (key) {
    'name_asc' => m.categories.sort.nameAZ,
    'name_desc' => m.categories.sort.nameZA,
    _ => m.categories.sort.custom,
  };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(m.categories.manageTitle),
        actions: [
          const SyncActivityIndicator(),
          PopupMenuButton<String>(
            icon: const Icon(Icons.sort),
            tooltip: '',
            onSelected: _setSort,
            itemBuilder: (context) => [
              for (final key in _sortKeys)
                PopupMenuItem<String>(
                  value: key,
                  child: Row(
                    children: [
                      Icon(
                        key == _sort
                            ? Icons.radio_button_checked
                            : Icons.radio_button_unchecked,
                        size: 20,
                        color: key == _sort ? theme.colorScheme.primary : null,
                      ),
                      const SizedBox(width: 12),
                      Text(_sortLabel(key)),
                    ],
                  ),
                ),
            ],
          ),
          if (ServerFeature.storeCategoryOrder)
            IconButton(
              icon: const Icon(Icons.storefront),
              tooltip: m.categories.storeOrder.title,
              onPressed: _openStoreOrder,
            ),
          if (usesPointer(context))
            IconButton(
              icon: const Icon(Icons.refresh),
              tooltip: m.common.refresh,
              onPressed: _load,
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _create,
        child: const Icon(Icons.add),
      ),
      body: SearchableBody(
        query: _search,
        onSearch: (q) => setState(() => _search = q),
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : _error != null
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(_error!, textAlign: TextAlign.center),
                      const SizedBox(height: 16),
                      FilledButton(
                        onPressed: _load,
                        child: Text(m.common.retry),
                      ),
                    ],
                  ),
                ),
              )
            : _visibleCategories.isEmpty
            ? Center(child: Text(m.categories.noCategories))
            : _shownCategories.isEmpty
            ? Center(child: Text(m.common.noSearchResults))
            : RefreshIndicator(
                onRefresh: _load,
                child: _scopingEnabled
                    ? _buildGroupedList(theme)
                    : _buildFlatList(theme),
              ),
      ),
    );
  }

  /// Flat, ungrouped list — used on servers without `category-lists`, where
  /// every category is global.
  Widget _buildFlatList(ThemeData theme) {
    if (_reorderable) {
      return ReorderableListView.builder(
        padding: const EdgeInsets.only(bottom: 96),
        itemCount: _categories.length,
        onReorderItem: _reorder,
        itemBuilder: (context, index) =>
            _buildTile(theme, _categories[index], dragIndex: index),
      );
    }
    final shown = _shownCategories;
    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 96),
      itemCount: shown.length,
      itemBuilder: (context, index) => _buildTile(theme, shown[index]),
    );
  }

  /// Grouped by scope: an "All lists" section, then one section per list that
  /// has categories. In custom sort each group is its own reorderable, so drags
  /// stay within a scope.
  Widget _buildGroupedList(ThemeData theme) {
    final groups = _buildGroups(_shownCategories);
    return ListView(
      padding: const EdgeInsets.only(bottom: 96),
      children: [
        for (final group in groups) ...[
          _buildSectionHeader(theme, group.title),
          if (_reorderable)
            ReorderableListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              buildDefaultDragHandles: false,
              itemCount: group.categories.length,
              onReorderItem: (oldIndex, newIndex) =>
                  _reorderGroup(group, oldIndex, newIndex),
              itemBuilder: (context, index) =>
                  _buildTile(theme, group.categories[index], dragIndex: index),
            )
          else
            for (final cat in group.categories) _buildTile(theme, cat),
        ],
      ],
    );
  }

  Widget _buildSectionHeader(ThemeData theme, String title) => Padding(
    padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 4),
    child: Text(
      title.toUpperCase(),
      style: theme.textTheme.labelSmall?.copyWith(
        color: theme.colorScheme.primary,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.6,
      ),
    ),
  );

  /// [dragIndex] is the item's index within its reorderable (the whole list
  /// when flat, the group when grouped); the drag handle is shown only when
  /// it's provided and the sort is custom.
  Widget _buildTile(ThemeData theme, Category cat, {int? dragIndex}) {
    final color = _parseColor(cat.color) ?? theme.colorScheme.primary;
    return ListTile(
      key: ValueKey(cat.id),
      leading: CircleAvatar(
        backgroundColor: color.withAlpha(40),
        child: Icon(categoryIcon(cat.icon), color: color),
      ),
      title: HighlightedText(cat.name),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: const Icon(Icons.edit, size: 20),
            onPressed: () => _edit(cat),
          ),
          IconButton(
            icon: const Icon(Icons.delete, size: 20),
            onPressed: () => _delete(cat),
          ),
          if (_reorderable && dragIndex != null)
            ReorderableDragStartListener(
              index: dragIndex,
              child: Icon(
                Icons.drag_handle,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
        ],
      ),
      onTap: () => _edit(cat),
    );
  }
}

/// A display group of categories sharing a scope: `listId == null` for the
/// global ("All lists") section, or a list id for a per-list section.
class _CategoryGroup {
  final int? listId;
  final String title;
  final List<Category> categories;

  const _CategoryGroup({
    required this.listId,
    required this.title,
    required this.categories,
  });
}
