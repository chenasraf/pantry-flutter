part of 'checklists_controller.dart';

extension ChecklistsControllerListCrud on ChecklistsController {
  /// Moves a list within [kind]'s section. Sort order is shared by every kind,
  /// so the section's lists trade places among the slots they already hold and
  /// the other kinds keep theirs.
  Future<void> reorderLists(
    int oldIndex,
    int newIndex, {
    ListKind kind = ListKind.checklist,
  }) async {
    if (_listSort != 'custom') return;
    if (oldIndex == newIndex) return;

    final section = sortedListsOfKind(kind);
    final moved = section.removeAt(oldIndex);
    section.insert(newIndex, moved);
    final queue = section.iterator;
    final ordered = [
      for (final l in sortedLists)
        if (l.kind == kind && queue.moveNext()) queue.current else l,
    ];

    final order = <Map<String, int>>[];
    for (var i = 0; i < ordered.length; i++) {
      order.add({'id': ordered[i].id, 'sortOrder': i});
    }

    final byId = {for (final l in _lists) l.id: l};
    _lists = [
      for (var i = 0; i < ordered.length; i++)
        byId[ordered[i].id]!.copyWith(sortOrder: i),
    ];
    _checklistService.cacheListsOfEveryKind(houseId, _lists);
    notifyListeners();

    _sync.enqueue(
      SyncOp(
        uuid: SyncIds.newOpUuid(),
        entity: SyncEntity.checklistList,
        op: SyncOpKind.reorder,
        houseId: houseId,
        body: {'order': order},
        createdAt: _now(),
      ),
    );
  }

  Future<ChecklistList> createList({
    ListKind kind = ListKind.checklist,
    required String name,
    String? description,
    String? icon,
    String? color,
    ListRecurrenceMode? defaultRecurrenceMode,
    String? defaultRrule,
    bool defaultRepeatFromCompletion = false,
    bool isPrivate = false,
  }) async {
    isPrivate = isPrivate && ServerFeature.privateLists;
    final tempId = _sync.newTempId();
    final mode = defaultRecurrenceMode ?? ListRecurrenceMode.remember;
    final recurrence = normalizeRecurrenceDefault(
      mode: mode,
      currentKind: ListRecurrenceKind.none,
      rrule: defaultRrule,
      repeatFromCompletion: defaultRepeatFromCompletion,
    );
    final synthetic = ChecklistList(
      id: tempId,
      houseId: houseId,
      name: name,
      description: description,
      icon: icon ?? 'list',
      color: color,
      sortOrder: _lists.length,
      kind: kind,
      defaultRecurrenceMode: mode,
      defaultRecurrenceKind: recurrence.kind,
      defaultRrule: recurrence.rrule,
      defaultRepeatFromCompletion: recurrence.repeatFromCompletion,
      createdAt: _now(),
      updatedAt: _now(),
      isPrivate: isPrivate,
      ownerUid: isPrivate ? AuthService.instance.knownUserId : null,
    );
    _lists = [..._lists, synthetic];
    _checklistService.cacheListsOfEveryKind(houseId, _lists);
    notifyListeners();
    _sync.enqueue(
      SyncOp(
        uuid: SyncIds.newOpUuid(),
        entity: SyncEntity.checklistList,
        op: SyncOpKind.create,
        houseId: houseId,
        tempEntityId: tempId,
        body: {
          'kind': kind.wire,
          'name': name,
          if (isPrivate) 'private': true,
          'description': ?description,
          'icon': ?icon,
          'color': ?color,
          'defaultRecurrenceMode': ?defaultRecurrenceMode?.wire,
          'defaultRrule': ?recurrence.rrule,
          if (defaultRecurrenceMode != null)
            'defaultRepeatFromCompletion': recurrence.repeatFromCompletion,
        },
        createdAt: _now(),
      ),
    );
    return synthetic;
  }

  Future<void> updateList(
    ChecklistList list, {
    required String name,
    required String icon,
    String? color,
    ListRecurrenceMode? defaultRecurrenceMode,
    String? defaultRrule,
    bool defaultRepeatFromCompletion = false,
  }) async {
    if (isAllListsId(list.id)) return;
    final trimmed = name.trim();
    if (trimmed.isEmpty) return;
    final recurrence = defaultRecurrenceMode == null
        ? null
        : normalizeRecurrenceDefault(
            mode: defaultRecurrenceMode,
            currentKind: list.defaultRecurrenceKind,
            rrule: defaultRrule,
            repeatFromCompletion: defaultRepeatFromCompletion,
          );
    final recurrenceUnchanged =
        recurrence == null ||
        (defaultRecurrenceMode == list.defaultRecurrenceMode &&
            recurrence.kind == list.defaultRecurrenceKind &&
            recurrence.rrule == list.defaultRrule &&
            recurrence.repeatFromCompletion ==
                list.defaultRepeatFromCompletion);
    final unchanged =
        trimmed == list.name &&
        icon == list.icon &&
        color == list.color &&
        recurrenceUnchanged;
    if (unchanged) return;

    final optimistic = list.copyWith(
      name: trimmed,
      icon: icon,
      color: color,
      defaultRecurrenceMode: defaultRecurrenceMode,
      defaultRecurrenceKind: recurrence?.kind,
      defaultRrule: recurrence?.rrule,
      clearDefaultRrule: recurrence != null && recurrence.rrule == null,
      defaultRepeatFromCompletion: recurrence?.repeatFromCompletion,
      updatedAt: _now(),
    );
    _lists = [for (final l in _lists) l.id == list.id ? optimistic : l];
    if (_currentList?.id == list.id) _currentList = optimistic;
    _checklistService.cacheListsOfEveryKind(houseId, _lists);
    notifyListeners();

    _sync.enqueue(
      SyncOp(
        uuid: SyncIds.newOpUuid(),
        entity: SyncEntity.checklistList,
        op: SyncOpKind.update,
        houseId: houseId,
        entityId: list.id < 0 ? null : list.id,
        tempEntityId: list.id < 0 ? list.id : null,
        body: {
          'name': trimmed,
          'icon': icon,
          'color': ?color,
          'defaultRecurrenceMode': ?defaultRecurrenceMode?.wire,
          'defaultRecurrenceKind': ?recurrence?.kind.wire,
          'defaultRrule': ?recurrence?.rrule,
          if (recurrence != null)
            'defaultRepeatFromCompletion': recurrence.repeatFromCompletion,
        },
        createdAt: _now(),
      ),
    );
  }

  /// Report the recurrence an item was just added with, so a list that follows
  /// the last item added starts the next one the same way. A list pinned to a
  /// recurrence keeps it, and the All-lists view has no list to remember on.
  Future<void> setListRecurrenceDefault({
    required ListRecurrenceKind kind,
    String? rrule,
    bool repeatFromCompletion = false,
  }) async {
    final list = _currentList;
    if (list == null || isAllListsId(list.id)) return;
    if (!list.recurrenceDefault.remembers) return;

    final Map<String, dynamic> body;
    final ChecklistList optimistic;
    if (ServerFeature.listDefaultRecurrence) {
      final recurrence = normalizeRecurrenceDefault(
        mode: list.defaultRecurrenceMode,
        currentKind: kind,
        rrule: rrule,
        repeatFromCompletion: repeatFromCompletion,
      );
      if (list.recurrenceDefault.covers(
        kind: recurrence.kind,
        rrule: recurrence.rrule,
        repeatFromCompletion: recurrence.repeatFromCompletion,
      )) {
        return;
      }
      optimistic = list.copyWith(
        defaultRecurrenceKind: recurrence.kind,
        defaultRrule: recurrence.rrule,
        clearDefaultRrule: recurrence.rrule == null,
        defaultRepeatFromCompletion: recurrence.repeatFromCompletion,
        updatedAt: _now(),
      );
      body = {
        'defaultRecurrenceKind': recurrence.kind.wire,
        'defaultRrule': ?recurrence.rrule,
        'defaultRepeatFromCompletion': recurrence.repeatFromCompletion,
      };
    } else {
      // Older servers store the default only as the "one-time" flag, so a
      // recurring item lands on the same default as a staple one.
      final once = kind == ListRecurrenceKind.once;
      if (list.deleteOnDoneDefault == once) return;
      optimistic = list.copyWith(
        defaultRecurrenceKind: once
            ? ListRecurrenceKind.once
            : ListRecurrenceKind.none,
        updatedAt: _now(),
      );
      body = {'deleteOnDoneDefault': once};
    }

    _currentList = optimistic;
    _lists = [for (final l in _lists) l.id == optimistic.id ? optimistic : l];
    _checklistService.cacheListsOfEveryKind(houseId, _lists);
    notifyListeners();

    _sync.enqueue(
      SyncOp(
        uuid: SyncIds.newOpUuid(),
        entity: SyncEntity.checklistList,
        op: SyncOpKind.update,
        houseId: houseId,
        entityId: list.id < 0 ? null : list.id,
        tempEntityId: list.id < 0 ? list.id : null,
        body: body,
        createdAt: _now(),
      ),
    );
  }

  /// Merge [patch] into list [listId]'s item defaults: locally right away, so
  /// the next item starts from it, and on the server through the queue. Used
  /// both for an editor's changes and for the write-back after every add.
  void updateItemDefaults(int listId, ItemDefaultsPatch patch) {
    if (patch.isEmpty || isAllListsId(listId)) return;
    final list = _lists.where((l) => l.id == listId).firstOrNull;
    if (list == null) return;
    final optimistic = list.copyWith(
      itemDefaults: (list.itemDefaults ?? ItemDefaults.empty).applyPatch(patch),
      fillFromDefaults: patch.fillFromDefaults,
      updatedAt: _now(),
    );
    _lists = [for (final l in _lists) l.id == listId ? optimistic : l];
    if (_currentList?.id == listId) _currentList = optimistic;
    _checklistService.cacheListsOfEveryKind(houseId, _lists);
    notifyListeners();

    _sync.enqueue(
      SyncOp(
        uuid: SyncIds.newOpUuid(),
        entity: SyncEntity.checklistList,
        op: SyncOpKind.setItemDefaults,
        houseId: houseId,
        entityId: listId < 0 ? null : listId,
        tempEntityId: listId < 0 ? listId : null,
        body: patch.toJson(),
        createdAt: _now(),
      ),
    );
  }

  Future<void> setListHideProgressHero(bool value) async {
    final list = _currentList;
    if (list == null) return;
    if (list.hideProgressHero == value) return;

    // The All-lists view is synthetic — there's no server list to sync, so its
    // toggle lives in local prefs (keyed by id 0). Reflect it on the in-memory
    // sentinel so the card hides/shows immediately.
    if (isAllListsId(list.id)) {
      _currentList = list.copyWith(hideProgressHero: value, updatedAt: _now());
      await PrefsService.instance.setAllListsProgressHeroHidden(value);
      notifyListeners();
      return;
    }

    // Client-only: the server has no progress card, so persist the dismissal
    // in local prefs instead of syncing it. [_applyLocalListPrefs] re-applies
    // it after every refresh so the card stays hidden.
    await PrefsService.instance.setListProgressHeroHidden(list.id, value);

    final updated = list.copyWith(hideProgressHero: value);
    _currentList = updated;
    _lists = [for (final l in _lists) l.id == updated.id ? updated : l];
    _checklistService.cacheListsOfEveryKind(houseId, _lists);
    notifyListeners();
  }

  /// Whether [list] can be duplicated: the server copies the list itself, so it
  /// needs a list it already knows about — not the All-lists sentinel and not a
  /// list still waiting for its create to sync.
  bool canDuplicateList(ChecklistList list) =>
      ServerFeature.checklistDuplicate &&
      permissions.canCreateLists &&
      list.id > 0;

  /// Kinds [source] can be duplicated into: any kind on servers with
  /// [ServerFeature.listKinds], otherwise only its own.
  List<ListKind> duplicateKindsFor(ChecklistList source) =>
      ServerFeature.listKinds ? ListKind.values : [source.kind];

  /// Copies [source] server-side into a list of kind [as] (its own kind by
  /// default) and switches to the copy, in that kind's section. Online only:
  /// the server mints ids for the copied items and for any list-scoped
  /// categories, labels and custom fields it duplicates, so there is nothing to
  /// apply optimistically or replay from the sync queue.
  Future<ChecklistList> duplicateList(
    ChecklistList source, {
    required String name,
    required bool resetDone,
    ListKind? as,
  }) async {
    if (!canDuplicateList(source)) {
      throw StateError('List ${source.id} cannot be duplicated');
    }
    final target = as ?? source.kind;
    final created = _withLocalListPrefs(
      target == source.kind
          ? await _checklistService.duplicateList(
              houseId,
              source.id,
              name: name.trim(),
              resetDone: resetDone,
            )
          : await _checklistService.duplicateListAs(
              houseId,
              source.id,
              kind: target,
              name: name.trim(),
              resetDone: resetDone,
            ),
    );
    _lists = [..._lists, created];
    _checklistService.cacheListsOfEveryKind(houseId, _lists);
    notifyListeners();
    // The copied items point at the duplicated scoped rows, which none of the
    // caches have seen yet.
    await Future.wait([
      _refreshCategories(),
      if (ServerFeature.labels) _refreshLabels(),
      if (ServerFeature.customFields) _refreshCustomFields(),
    ]);
    await selectList(created);
    return created;
  }

  // -- Lists trash (the lists themselves) --

  /// Loads [kind]'s trash (the open section's by default) into [trashedLists].
  Future<void> loadTrashedLists({ListKind? kind}) async {
    try {
      _trashedLists = await _checklistService.getDeletedLists(
        houseId,
        kind: kind ?? this.kind,
      );
      notifyListeners();
    } catch (e) {
      debugPrint('[ChecklistsController] Failed to load trashed lists: $e');
      rethrow;
    }
  }

  Future<void> deleteList(ChecklistList list) async {
    _lists.removeWhere((l) => l.id == list.id);
    _checklistService.cacheListsOfEveryKind(houseId, _lists);
    if (_currentList?.id == list.id) {
      final next = _nextAfterRemoving(list);
      if (next != null) {
        await selectList(next);
      } else {
        _currentList = null;
        _items = [];
        notifyListeners();
      }
    } else {
      notifyListeners();
    }
    _sync.enqueue(
      SyncOp(
        uuid: SyncIds.newOpUuid(),
        entity: SyncEntity.checklistList,
        op: SyncOpKind.delete,
        houseId: houseId,
        entityId: list.id < 0 ? null : list.id,
        tempEntityId: list.id < 0 ? list.id : null,
        createdAt: _now(),
      ),
    );
  }

  Future<void> restoreList(ChecklistList list) async {
    _trashedLists.removeWhere((l) => l.id == list.id);
    // A list deleted from the archive goes back to the archive.
    if (list.archivedAt != null) {
      if (!_archivedLists.any((l) => l.id == list.id)) {
        _archivedLists = [list, ..._archivedLists];
      }
    } else if (!_lists.any((l) => l.id == list.id)) {
      _lists = [..._lists, list];
      _checklistService.cacheListsOfEveryKind(houseId, _lists);
    }
    notifyListeners();
    _sync.enqueue(
      SyncOp(
        uuid: SyncIds.newOpUuid(),
        entity: SyncEntity.checklistList,
        op: SyncOpKind.restore,
        houseId: houseId,
        entityId: list.id,
        body: {'kind': list.kind.wire},
        createdAt: _now(),
      ),
    );
  }

  /// Moves an archived list to the trash.
  Future<void> deleteArchivedList(ChecklistList list) async {
    _archivedLists.removeWhere((l) => l.id == list.id);
    notifyListeners();
    _sync.enqueue(
      SyncOp(
        uuid: SyncIds.newOpUuid(),
        entity: SyncEntity.checklistList,
        op: SyncOpKind.delete,
        houseId: houseId,
        entityId: list.id,
        createdAt: _now(),
      ),
    );
  }

  Future<void> permanentlyDeleteList(ChecklistList list) async {
    _trashedLists.removeWhere((l) => l.id == list.id);
    notifyListeners();
    _sync.enqueue(
      SyncOp(
        uuid: SyncIds.newOpUuid(),
        entity: SyncEntity.checklistList,
        op: SyncOpKind.permanentDelete,
        houseId: houseId,
        entityId: list.id,
        body: {'kind': list.kind.wire},
        createdAt: _now(),
      ),
    );
  }

  /// Empties [kind]'s trash (the open section's by default).
  Future<void> emptyListsTrash({ListKind? kind}) async {
    kind ??= this.kind;
    _trashedLists = [];
    notifyListeners();
    _sync.enqueue(
      SyncOp(
        uuid: SyncIds.newOpUuid(),
        entity: SyncEntity.checklistList,
        op: SyncOpKind.emptyTrash,
        houseId: houseId,
        body: {'kind': kind.wire},
        createdAt: _now(),
      ),
    );
  }

  // -- Lists archive (the lists themselves) --
  //
  // The archive is the whole-list mirror of the item-level archive: a hidden
  // second state that behaves like trash but is never bulk-emptied or
  // auto-purged. It's served by a dedicated online-only endpoint, so
  // archive/unarchive call the service directly (rather than the offline sync
  // queue the trash actions use) and reconcile the active index optimistically.

  /// Loads [kind]'s archive (the open section's by default) into
  /// [archivedLists].
  Future<void> loadArchivedLists({ListKind? kind}) async {
    try {
      _archivedLists = await _checklistService.getArchivedLists(
        houseId,
        kind: kind ?? this.kind,
      );
      notifyListeners();
    } catch (e) {
      debugPrint('[ChecklistsController] Failed to load archived lists: $e');
      rethrow;
    }
  }

  Future<void> archiveList(ChecklistList list) async {
    // Optimistically drop it from the active index and step off it if current.
    _lists.removeWhere((l) => l.id == list.id);
    _checklistService.cacheListsOfEveryKind(houseId, _lists);
    if (_currentList?.id == list.id) {
      final next = _nextAfterRemoving(list);
      if (next != null) {
        await selectList(next);
      } else {
        _currentList = null;
        _items = [];
        notifyListeners();
      }
    } else {
      notifyListeners();
    }
    try {
      await _checklistService.archiveList(houseId, list.id);
    } catch (e) {
      // Roll the list back onto the active index so it isn't lost on failure.
      if (!_lists.any((l) => l.id == list.id)) {
        _lists = [..._lists, _withLocalListPrefs(list)];
        _checklistService.cacheListsOfEveryKind(houseId, _lists);
        notifyListeners();
      }
      rethrow;
    }
  }

  Future<void> unarchiveList(ChecklistList list) async {
    _archivedLists.removeWhere((l) => l.id == list.id);
    final existed = _lists.any((l) => l.id == list.id);
    if (!existed) {
      _lists = [..._lists, _withLocalListPrefs(list)];
      _checklistService.cacheListsOfEveryKind(houseId, _lists);
    }
    notifyListeners();
    try {
      final restored = await _checklistService.unarchiveList(houseId, list.id);
      final reconciled = _withLocalListPrefs(restored);
      final i = _lists.indexWhere((l) => l.id == list.id);
      if (i != -1) {
        _lists[i] = reconciled;
        if (_currentList?.id == list.id) _currentList = reconciled;
        _checklistService.cacheListsOfEveryKind(houseId, _lists);
        notifyListeners();
      }
    } catch (e) {
      // Undo the optimistic re-add so the list stays put in the archive view.
      if (!existed) {
        _lists.removeWhere((l) => l.id == list.id);
        _checklistService.cacheListsOfEveryKind(houseId, _lists);
      }
      if (!_archivedLists.any((l) => l.id == list.id)) {
        _archivedLists = [..._archivedLists, list];
      }
      notifyListeners();
      rethrow;
    }
  }

  // -- Privacy and ownership --
  //
  // Online only: the server decides who ends up owning the list and drops the
  // restock, stock and template links that no longer join lists with the same
  // owner, so there is nothing to apply optimistically. A reload afterwards
  // picks up the links it dropped on other lists and items.

  /// Whether the signed-in user may switch [list] between private and shared
  /// with the house, or give it to another member.
  bool canManagePrivacy(ChecklistList list) => list.canManagePrivacy(
    uid: AuthService.instance.knownUserId,
    isAdmin: permissions.isAdmin,
  );

  bool canManageShares(ChecklistList list) => list.canManageShares(
    uid: AuthService.instance.knownUserId,
    isAdmin: permissions.isAdmin,
  );

  /// Makes [list] private to the signed-in user, or a house list again.
  Future<void> setListPrivacy(ChecklistList list, bool isPrivate) async {
    if (list.isPrivate == isPrivate) return;
    final updated = _withLocalListPrefs(
      await _checklistService.setListPrivacy(
        houseId,
        list.id,
        isPrivate: isPrivate,
      ),
    );
    _lists = [for (final l in _lists) l.id == list.id ? updated : l];
    if (_currentList?.id == list.id) _currentList = updated;
    _checklistService.cacheListsOfEveryKind(houseId, _lists);
    notifyListeners();
    await poll();
  }

  /// Gives [list] to [ownerUid] as their private list. The signed-in user
  /// loses access unless the new owner shares it back, so the list leaves
  /// every local view.
  Future<void> giveList(ChecklistList list, String ownerUid) async {
    await _checklistService.setListOwner(houseId, list.id, ownerUid: ownerUid);
    _lists.removeWhere((l) => l.id == list.id);
    _checklistService.cacheListsOfEveryKind(houseId, _lists);
    if (_currentList?.id == list.id) {
      final next = _nextAfterRemoving(list);
      if (next != null) {
        await selectList(next);
      } else {
        _currentList = null;
        _items = [];
        notifyListeners();
      }
    } else {
      notifyListeners();
    }
    await poll();
  }
}
