import 'package:pantry_core/models/stock.dart';
import 'package:pantry_core/models/category.dart';
import 'package:pantry_core/models/checklist.dart';
import 'package:pantry_core/models/custom_field.dart';
import 'package:pantry_core/models/file_attach.dart';
import 'package:pantry_core/models/item_defaults.dart';
import 'package:pantry_core/models/list_kind.dart';
import 'package:pantry_core/models/list_recurrence.dart';
import 'package:pantry_core/models/label.dart';
import 'package:pantry_core/models/note.dart';
import 'package:pantry_core/models/photo.dart';
import 'package:pantry_core/models/store.dart';
import 'package:pantry_core/models/suggestion_rejected.dart';
import 'package:pantry_core/services/api_client.dart';
import 'package:pantry_core/services/category_service.dart';
import 'package:pantry_core/services/checklist_service.dart';
import 'package:pantry_core/services/custom_field_service.dart';
import 'package:pantry_core/services/label_service.dart';
import 'package:pantry_core/services/note_service.dart';
import 'package:pantry_core/services/pending_upload_store.dart';
import 'package:pantry_core/services/photo_service.dart';
import 'package:pantry_core/services/server_version_service.dart';
import 'package:pantry_core/services/shopping_service.dart';
import 'package:pantry_core/services/store_service.dart';
import 'package:pantry_core/sync/sync_op.dart';
import 'package:pantry_core/utils/markdown_list.dart';

/// Result of executing a single op.
///
/// [entity] is the canonical server record (the response of the create/
/// update/restore/toggle call). Null for ops that don't return an entity
/// (delete, permanentDelete, emptyTrash, reorder). For a [SyncOpKind.batch]
/// op it holds the [PantryBatchResult] envelope so the controller can
/// reconcile the affected items.
class SyncResult {
  final Object? entity;
  const SyncResult(this.entity);
  static const empty = SyncResult(null);
}

/// Maps a [SyncOp] to the appropriate service call. The only place that
/// knows the REST shapes for sync.
class SyncExecutor {
  const SyncExecutor();

  Future<SyncResult> execute(SyncOp op) async {
    switch (op.entity) {
      case SyncEntity.checklistList:
        return _executeChecklistList(op);
      case SyncEntity.checklistItem:
        return _executeChecklistItem(op);
      case SyncEntity.category:
        return _executeCategory(op);
      case SyncEntity.store:
        return _executeStore(op);
      case SyncEntity.label:
        return _executeLabel(op);
      case SyncEntity.note:
        return _executeNote(op);
      case SyncEntity.customField:
        return _executeCustomField(op);
      case SyncEntity.photo:
        return _executePhoto(op);
      case SyncEntity.shoppingCheck:
        return _executeShoppingCheck(op);
      case SyncEntity.shoppingSkip:
        return _executeShoppingSkip(op);
      case SyncEntity.shoppingSession:
        return _executeShoppingSession(op);
      case SyncEntity.storeCategoryOrder:
        return _executeStoreCategoryOrder(op);
      case SyncEntity.userPrefs:
        return _executeUserPrefs(op);
    }
  }

  Future<SyncResult> _executeUserPrefs(SyncOp op) async {
    if (op.op != SyncOpKind.update || op.body.isEmpty) {
      return SyncResult.empty;
    }
    await ApiClient.instance.put<Map<String, dynamic>, void>(
      '/prefs',
      body: op.body,
      fromJson: (_) {},
    );
    return SyncResult.empty;
  }

  /// A store's aisle order. `entityId` names the store; the category ids ride
  /// in `body['order']`, in the order they are walked. `reorder` arranges the
  /// store, `delete` returns it to the house-wide order.
  Future<SyncResult> _executeStoreCategoryOrder(SyncOp op) async {
    final svc = CategoryService.instance;
    final storeId = op.entityId;
    if (storeId == null) return SyncResult.empty;
    switch (op.op) {
      case SyncOpKind.reorder:
        final order = (op.body['order'] as List?)?.cast<int>() ?? const <int>[];
        await svc.setStoreCategoryOrder(op.houseId, storeId, order);
        return SyncResult.empty;
      case SyncOpKind.delete:
        await svc.clearStoreCategoryOrder(op.houseId, storeId);
        return SyncResult.empty;
      default:
        return SyncResult.empty;
    }
  }

  /// A billed total, absolute and per-store. `entityId` names the store whose
  /// till it was paid at; null is the storeless fallback the session itself
  /// carries. Both endpoints answer with the whole session.
  Future<SyncResult> _executeShoppingSession(SyncOp op) async {
    final svc = ShoppingService.instance;
    final sessionId = op.parentId;
    if (sessionId == null || op.op != SyncOpKind.update) {
      return SyncResult.empty;
    }
    final total = (op.body['billedTotal'] as num?)?.toDouble();
    final currency = op.body['billedCurrency'] as String?;
    final storeId = op.entityId;
    final session = storeId == null
        ? await svc.setSessionBilled(
            op.houseId,
            sessionId,
            billedTotal: total,
            billedCurrency: currency,
          )
        : await svc.setStoreBilled(
            op.houseId,
            sessionId,
            storeId,
            billedTotal: total,
            billedCurrency: currency,
          );
    return SyncResult(session);
  }

  /// A Shopping Mode check-log write: `create` checks the item off, `delete`
  /// reverses it. `parentId` is the session id, `entityId` the item id. Both
  /// endpoints return only `{success:true}`, so there's no entity to bind.
  Future<SyncResult> _executeShoppingCheck(SyncOp op) async {
    final svc = ShoppingService.instance;
    final sessionId = op.parentId;
    final itemId = op.entityId;
    if (sessionId == null || itemId == null) return SyncResult.empty;
    switch (op.op) {
      case SyncOpKind.create:
        return SyncResult(await svc.checkItem(op.houseId, sessionId, itemId));
      case SyncOpKind.delete:
        return SyncResult(await svc.uncheckItem(op.houseId, sessionId, itemId));
      default:
        return SyncResult.empty;
    }
  }

  /// A Shopping Mode "remove from this trip" write: `create` skips the item off
  /// the trip, `delete` unskips it. `parentId` is the session id, `entityId`
  /// the item id. Both endpoints return only `{success:true}`, so there's no
  /// entity to bind.
  Future<SyncResult> _executeShoppingSkip(SyncOp op) async {
    final svc = ShoppingService.instance;
    final sessionId = op.parentId;
    final itemId = op.entityId;
    if (sessionId == null || itemId == null) return SyncResult.empty;
    switch (op.op) {
      case SyncOpKind.create:
        await svc.skipItem(op.houseId, sessionId, itemId);
        return SyncResult.empty;
      case SyncOpKind.delete:
        await svc.unskipItem(op.houseId, sessionId, itemId);
        return SyncResult.empty;
      default:
        return SyncResult.empty;
    }
  }

  /// A queued photo upload, or the board's stored order.
  ///
  /// An upload's bytes sit in [PendingUploadStore] under the op's uuid; if they
  /// are gone there is nothing left to send, so the op resolves empty and
  /// drains rather than wedging the queue behind a file that will never come
  /// back. A reorder carries the whole house's order in `body['order']`.
  Future<SyncResult> _executePhoto(SyncOp op) async {
    if (op.op == SyncOpKind.reorder) {
      final raw = (op.body['order'] as List).cast<Map>();
      await PhotoService.instance.reorderPhotos(op.houseId, [
        for (final e in raw)
          (id: e['id'] as int, sortOrder: e['sortOrder'] as int),
      ]);
      return SyncResult.empty;
    }
    if (op.op != SyncOpKind.create) return SyncResult.empty;
    final bytes = await PendingUploadStore.instance.read(op.uuid);
    if (bytes == null) return SyncResult.empty;
    final photo = await PhotoService.instance.uploadPhoto(
      op.houseId,
      bytes: bytes,
      fileName: op.body['fileName'] as String? ?? 'photo.jpg',
      mimeType: op.body['mimeType'] as String? ?? 'image/jpeg',
      folderId: op.body['folderId'] as int?,
      caption: op.body['caption'] as String?,
    );
    await PendingUploadStore.instance.delete(op.uuid);
    return SyncResult(photo);
  }

  Future<SyncResult> _executeChecklistList(SyncOp op) async {
    final svc = ChecklistService.instance;
    final houseId = op.houseId;
    final id = op.entityId;
    switch (op.op) {
      case SyncOpKind.create:
        final list = await svc.createList(
          houseId,
          kind: ListKind.parse(op.body['kind']),
          name: op.body['name'] as String,
          description: op.body['description'] as String?,
          icon: op.body['icon'] as String?,
          color: op.body['color'] as String?,
          defaultRecurrenceMode: op.body.containsKey('defaultRecurrenceMode')
              ? ListRecurrenceMode.parse(op.body['defaultRecurrenceMode'])
              : null,
          defaultRrule: op.body['defaultRrule'] as String?,
          defaultRepeatFromCompletion:
              op.body['defaultRepeatFromCompletion'] as bool?,
          isPrivate: op.body['private'] as bool? ?? false,
        );
        return SyncResult(list);
      case SyncOpKind.update:
        if (id == null) return SyncResult.empty;
        final list = await svc.updateList(
          houseId,
          id,
          name: op.body['name'] as String?,
          description: op.body['description'] as String?,
          icon: op.body['icon'] as String?,
          color: op.body['color'] as String?,
          sortOrder: op.body['sortOrder'] as int?,
          deleteOnDoneDefault: op.body['deleteOnDoneDefault'] as bool?,
          defaultRecurrenceMode: op.body.containsKey('defaultRecurrenceMode')
              ? ListRecurrenceMode.parse(op.body['defaultRecurrenceMode'])
              : null,
          defaultRecurrenceKind: op.body.containsKey('defaultRecurrenceKind')
              ? ListRecurrenceKind.parse(op.body['defaultRecurrenceKind'])
              : null,
          defaultRrule: op.body['defaultRrule'] as String?,
          defaultRepeatFromCompletion:
              op.body['defaultRepeatFromCompletion'] as bool?,
          expiryLeadDays: op.body['expiryLeadDays'] as int?,
          restockChecklistId: op.body['restockChecklistId'] as int?,
          stockSummary: op.body['stockSummary'] as bool?,
        );
        return SyncResult(list);
      case SyncOpKind.setItemDefaults:
        if (id == null) return SyncResult.empty;
        final list = await svc.updateItemDefaults(
          houseId,
          id,
          ItemDefaultsPatch.fromJson(op.body),
        );
        return SyncResult(list);
      case SyncOpKind.setItemSort:
        final sort = op.body['itemSort'] as String?;
        if (sort == null) return SyncResult.empty;
        if (id != null) {
          await svc.setListItemSort(houseId, id, sort);
        } else if (op.tempEntityId == null) {
          await svc.setItemSortPref(houseId, sort);
        }
        return SyncResult.empty;
      case SyncOpKind.delete:
        if (id == null) return SyncResult.empty;
        await svc.deleteList(houseId, id);
        return SyncResult.empty;
      case SyncOpKind.restore:
        if (id == null) return SyncResult.empty;
        final list = await svc.restoreList(houseId, id);
        return SyncResult(list);
      case SyncOpKind.permanentDelete:
        if (id == null) return SyncResult.empty;
        await svc.permanentlyDeleteList(houseId, id);
        return SyncResult.empty;
      case SyncOpKind.emptyTrash:
        await svc.emptyListsTrash(
          houseId,
          kind: ListKind.parse(op.body['kind']),
        );
        return SyncResult.empty;
      case SyncOpKind.reorder:
        final raw = (op.body['order'] as List).cast<Map>();
        final order = raw
            .map((e) => (id: e['id'] as int, sortOrder: e['sortOrder'] as int))
            .toList();
        await svc.reorderLists(houseId, order);
        return SyncResult.empty;
      case SyncOpKind.toggle:
      case SyncOpKind.archive:
      case SyncOpKind.unarchive:
      case SyncOpKind.setImage:
      case SyncOpKind.clearImage:
      case SyncOpKind.batch:
        return SyncResult.empty;
    }
  }

  Future<SyncResult> _executeChecklistItem(SyncOp op) async {
    final svc = ChecklistService.instance;
    final houseId = op.houseId;
    final listId = op.parentId;
    final id = op.entityId;
    switch (op.op) {
      case SyncOpKind.create:
        if (listId == null) return SyncResult.empty;
        final item = await svc.createItem(
          houseId,
          listId,
          name: op.body['name'] as String,
          description: op.body['description'] as String?,
          quantity: op.body['quantity'] as String?,
          categoryId: op.body['categoryId'] as int?,
          storeIds: (op.body['storeIds'] as List?)?.cast<int>(),
          labelIds: (op.body['labelIds'] as List?)?.cast<int>(),
          rrule: op.body['rrule'] as String?,
          repeatFromCompletion: op.body['repeatFromCompletion'] as bool?,
          deleteOnDone: op.body['deleteOnDone'] as bool?,
          barcode: op.body['barcode'] as String?,
          prices: _pricesFromBody(op.body['prices']),
          customFields: _customFieldsFromBody(op.body['customFields']),
          stockMode: StockMode.tryParse(op.body['stockMode']),
          stockLevel: StockLevel.tryParse(op.body['stockLevel']),
          target: op.body['target'] as String?,
          reorderPoint: op.body['reorderPoint'] as String?,
          expiresAt: op.body['expiresAt'] as int?,
          shelfLifeDays: op.body['shelfLifeDays'] as int?,
          suggestionRejected: SuggestionRejected.fromJson(
            op.body['suggestionRejected'],
          ),
        );
        return SyncResult(item);
      case SyncOpKind.update:
        if (listId == null || id == null) return SyncResult.empty;
        final patch = {...op.body}..remove(stockLinkTargetKey);
        if (patch.isEmpty && op.body.containsKey(stockLinkTargetKey)) {
          return SyncResult(await _applyStockLink(svc, op, listId, id));
        }
        var item = await svc.updateItem(
          houseId,
          listId,
          id,
          name: op.body['name'] as String?,
          description: op.body['description'] as String?,
          quantity: op.body['quantity'] as String?,
          categoryId: op.body['categoryId'] as int?,
          clearCategory: op.body['clearCategory'] as bool? ?? false,
          storeIds: (op.body['storeIds'] as List?)?.cast<int>(),
          labelIds: (op.body['labelIds'] as List?)?.cast<int>(),
          rrule: op.body['rrule'] as String?,
          repeatFromCompletion: op.body['repeatFromCompletion'] as bool?,
          deleteOnDone: op.body['deleteOnDone'] as bool?,
          barcode: op.body['barcode'] as String?,
          prices: _pricesFromBody(op.body['prices']),
          customFields: _customFieldsFromBody(op.body['customFields']),
          stockMode: StockMode.tryParse(op.body['stockMode']),
          stockLevel: StockLevel.tryParse(op.body['stockLevel']),
          target: op.body['target'] as String?,
          reorderPoint: op.body['reorderPoint'] as String?,
          expiresAt: op.body['expiresAt'] as int?,
          shelfLifeDays: op.body['shelfLifeDays'] as int?,
          autoLink: op.body['autoLink'] as bool?,
          quantityPinned: op.body['quantityPinned'] as bool?,
        );
        if (op.body.containsKey(stockLinkTargetKey)) {
          final linked = await _applyStockLink(svc, op, listId, id);
          // The patch's sync feedback belongs to the same member action.
          item = linked.withSyncFeedbackOf(item);
        }
        return SyncResult(item);
      case SyncOpKind.delete:
        if (listId == null || id == null) return SyncResult.empty;
        await svc.deleteItem(houseId, listId, id);
        return SyncResult.empty;
      case SyncOpKind.toggle:
        if (listId == null || id == null) return SyncResult.empty;
        // A toggle held over a timeout may already have landed, so a replayed
        // flip would undo it. Servers that take the target state make the
        // replay a no-op; older ones only flip.
        final done = op.body['done'] as bool?;
        final item = await svc.toggleItem(
          houseId,
          listId,
          id,
          done: ServerFeature.absoluteItemToggle ? done : null,
        );
        return SyncResult(item);
      case SyncOpKind.restore:
        if (listId == null || id == null) return SyncResult.empty;
        final item = await svc.restoreItem(houseId, listId, id);
        return SyncResult(item);
      case SyncOpKind.permanentDelete:
        if (listId == null || id == null) return SyncResult.empty;
        await svc.permanentlyDeleteItem(houseId, listId, id);
        return SyncResult.empty;
      case SyncOpKind.emptyTrash:
        if (listId == null) return SyncResult.empty;
        await svc.emptyTrash(houseId, listId);
        return SyncResult.empty;
      case SyncOpKind.archive:
        if (listId == null || id == null) return SyncResult.empty;
        final item = await svc.archiveItem(houseId, listId, id);
        return SyncResult(item);
      case SyncOpKind.unarchive:
        if (listId == null || id == null) return SyncResult.empty;
        final item = await svc.unarchiveItem(houseId, listId, id);
        return SyncResult(item);
      case SyncOpKind.reorder:
        if (listId == null) return SyncResult.empty;
        final raw = (op.body['order'] as List).cast<Map>();
        final order = raw
            .map((e) => (id: e['id'] as int, sortOrder: e['sortOrder'] as int))
            .toList();
        await svc.reorderItems(houseId, listId, order);
        return SyncResult.empty;
      case SyncOpKind.setImage:
        if (listId == null || id == null) return SyncResult.empty;
        return _executeItemImage(svc, houseId, listId, id, op);
      case SyncOpKind.clearImage:
        if (listId == null || id == null) return SyncResult.empty;
        await svc.deleteItemImage(houseId, listId, id);
        return SyncResult.empty;
      case SyncOpKind.setItemDefaults:
      case SyncOpKind.setItemSort:
        return SyncResult.empty;
      case SyncOpKind.batch:
        return _executeItemBatch(svc, houseId, op);
    }
  }

  /// Links an inventory item to the checklist item the op names, or unlinks it
  /// when that is 0. The link rides an item update so it queues, collapses and
  /// replays like every other item write, last choice winning.
  Future<ListItem> _applyStockLink(
    ChecklistService svc,
    SyncOp op,
    int listId,
    int itemId,
  ) async {
    final target = op.body[stockLinkTargetKey] as int;
    return target > 0
        ? svc.linkItem(op.houseId, listId, itemId, target)
        : svc.unlinkItem(op.houseId, listId, itemId);
  }

  /// Attach a queued image to an item: one of the caller's Nextcloud files when
  /// the op names a `fileId`, otherwise bytes that sit in [PendingUploadStore]
  /// under the op's uuid. If the bytes are gone there is nothing left to send,
  /// so the op resolves empty and drains rather than wedging the queue behind a
  /// file that will never come back.
  Future<SyncResult> _executeItemImage(
    ChecklistService svc,
    int houseId,
    int listId,
    int itemId,
    SyncOp op,
  ) async {
    final fileId = op.body[itemImageFileIdKey] as int?;
    if (fileId != null) {
      return SyncResult(
        await svc.attachItemImageFromFile(
          houseId,
          listId,
          itemId,
          fileId: fileId,
          mode: FileAttachMode.parse(op.body[itemImageModeKey]),
        ),
      );
    }
    final bytes = await PendingUploadStore.instance.read(op.uuid);
    if (bytes == null) return SyncResult.empty;
    final item = await svc.uploadItemImage(
      houseId,
      listId,
      itemId,
      bytes: bytes,
      fileName: op.body['fileName'] as String? ?? 'image.jpg',
      mimeType: op.body['mimeType'] as String? ?? 'image/jpeg',
    );
    await PendingUploadStore.instance.delete(op.uuid);
    return SyncResult(item);
  }

  /// House-scoped group action. `body['batchAction']` selects the operation;
  /// `body['itemIds']` are the (already id-remapped) target items.
  Future<SyncResult> _executeItemBatch(
    ChecklistService svc,
    int houseId,
    SyncOp op,
  ) async {
    final action = op.body['batchAction'] as String?;
    final itemIds = (op.body['itemIds'] as List?)?.cast<int>() ?? const [];
    if (itemIds.isEmpty) return SyncResult.empty;
    switch (action) {
      case 'move':
        return SyncResult(
          await svc.batchMoveItems(
            houseId,
            itemIds: itemIds,
            targetListId: op.body['targetListId'] as int,
          ),
        );
      case 'copy':
        return SyncResult(
          await svc.batchCopyItems(
            houseId,
            itemIds: itemIds,
            targetListId: op.body['targetListId'] as int,
          ),
        );
      case 'delete':
        return SyncResult(
          await svc.batchDeleteItems(
            houseId,
            itemIds: itemIds,
            permanent: op.body['permanent'] as bool? ?? false,
          ),
        );
      case 'category':
        return SyncResult(
          await svc.batchSetCategory(
            houseId,
            itemIds: itemIds,
            categoryId: op.body['categoryId'] as int?,
          ),
        );
      case 'stores':
        return SyncResult(
          await svc.batchSetStores(
            houseId,
            itemIds: itemIds,
            storeIds: (op.body['storeIds'] as List?)?.cast<int>() ?? const [],
          ),
        );
      case 'labels':
        return SyncResult(
          await svc.batchSetLabels(
            houseId,
            itemIds: itemIds,
            labelIds: (op.body['labelIds'] as List?)?.cast<int>() ?? const [],
          ),
        );
      case 'archive':
        return SyncResult(
          await svc.batchArchiveItems(
            houseId,
            itemIds: itemIds,
            archive: op.body['archive'] as bool? ?? true,
          ),
        );
      case 'uncheck':
        return SyncResult(
          await svc.batchUncheckItems(houseId, itemIds: itemIds),
        );
      default:
        return SyncResult.empty;
    }
  }

  Future<SyncResult> _executeCategory(SyncOp op) async {
    final svc = CategoryService.instance;
    final houseId = op.houseId;
    final id = op.entityId;
    switch (op.op) {
      case SyncOpKind.create:
        final cat = await svc.createCategory(
          houseId,
          name: op.body['name'] as String,
          icon: op.body['icon'] as String,
          color: op.body['color'] as String,
          listId: op.body['listId'] as int?,
        );
        return SyncResult(cat);
      case SyncOpKind.update:
        if (id == null) return SyncResult.empty;
        // Presence is significant: `listId` absent leaves the scope alone; a
        // key present with a value (including null → global) re-scopes it.
        final cat = await svc.updateCategory(
          houseId,
          id,
          name: op.body['name'] as String?,
          icon: op.body['icon'] as String?,
          color: op.body['color'] as String?,
          listId: op.body.containsKey('listId')
              ? op.body['listId']
              : categoryListIdUnset,
        );
        return SyncResult(cat);
      case SyncOpKind.delete:
        if (id == null) return SyncResult.empty;
        await svc.deleteCategory(houseId, id);
        return SyncResult.empty;
      case SyncOpKind.reorder:
        final raw = (op.body['order'] as List).cast<Map>();
        final order = raw
            .map((e) => (id: e['id'] as int, sortOrder: e['sortOrder'] as int))
            .toList();
        await svc.reorderCategories(houseId, order);
        return SyncResult.empty;
      case SyncOpKind.toggle:
      case SyncOpKind.restore:
      case SyncOpKind.permanentDelete:
      case SyncOpKind.emptyTrash:
      case SyncOpKind.archive:
      case SyncOpKind.unarchive:
      case SyncOpKind.setImage:
      case SyncOpKind.clearImage:
      case SyncOpKind.setItemDefaults:
      case SyncOpKind.setItemSort:
      case SyncOpKind.batch:
        return SyncResult.empty;
    }
  }

  Future<SyncResult> _executeCustomField(SyncOp op) async {
    final svc = CustomFieldService.instance;
    final houseId = op.houseId;
    final id = op.entityId;
    switch (op.op) {
      case SyncOpKind.create:
        final field = await svc.createField(
          houseId,
          name: op.body['name'] as String,
          type: FieldType.fromWire(op.body['type'] as String),
          listId: op.body['listId'] as int?,
          hint: op.body['hint'] as String?,
          multiline: op.body['multiline'] as bool?,
          defaultText: op.body['defaultText'] as String?,
          defaultNumber: (op.body['defaultNumber'] as num?)?.toDouble(),
          defaultBool: op.body['defaultBool'] as bool?,
          dateMode: op.body['dateMode'] as String?,
          defaultOffsetDays: op.body['defaultOffsetDays'] as int?,
          notifyDefault: op.body['notifyDefault'] as bool?,
          leadDays: op.body['leadDays'] as int?,
          overridePolicy: op.body['overridePolicy'] as String?,
          stopWhenDone: op.body['stopWhenDone'] as bool?,
          options: _fieldOptionsFromBody(op.body['options']),
        );
        return SyncResult(field);
      case SyncOpKind.update:
        if (id == null) return SyncResult.empty;
        // Presence is significant: `listId` absent leaves the scope alone; a
        // key present with a value (including null → house-wide) re-scopes it.
        final field = await svc.updateField(
          houseId,
          id,
          name: op.body['name'] as String?,
          listId: op.body.containsKey('listId')
              ? op.body['listId']
              : fieldListIdUnset,
          hint: op.body['hint'] as String?,
          multiline: op.body['multiline'] as bool?,
          defaultText: op.body['defaultText'] as String?,
          defaultNumber: (op.body['defaultNumber'] as num?)?.toDouble(),
          defaultBool: op.body['defaultBool'] as bool?,
          defaultOptionId: op.body['defaultOptionId'] as int?,
          dateMode: op.body['dateMode'] as String?,
          defaultOffsetDays: op.body['defaultOffsetDays'] as int?,
          notifyDefault: op.body['notifyDefault'] as bool?,
          leadDays: op.body['leadDays'] as int?,
          overridePolicy: op.body['overridePolicy'] as String?,
          stopWhenDone: op.body['stopWhenDone'] as bool?,
          options: _fieldOptionsFromBody(op.body['options']),
        );
        return SyncResult(field);
      case SyncOpKind.delete:
        if (id == null) return SyncResult.empty;
        await svc.deleteField(houseId, id);
        return SyncResult.empty;
      case SyncOpKind.reorder:
        final raw = (op.body['order'] as List).cast<Map>();
        final order = raw
            .map((e) => (id: e['id'] as int, sortOrder: e['sortOrder'] as int))
            .toList();
        await svc.reorderFields(houseId, order);
        return SyncResult.empty;
      case SyncOpKind.toggle:
      case SyncOpKind.restore:
      case SyncOpKind.permanentDelete:
      case SyncOpKind.emptyTrash:
      case SyncOpKind.archive:
      case SyncOpKind.unarchive:
      case SyncOpKind.setImage:
      case SyncOpKind.clearImage:
      case SyncOpKind.setItemDefaults:
      case SyncOpKind.setItemSort:
      case SyncOpKind.batch:
        return SyncResult.empty;
    }
  }

  Future<SyncResult> _executeStore(SyncOp op) async {
    final svc = StoreService.instance;
    final houseId = op.houseId;
    final id = op.entityId;
    switch (op.op) {
      case SyncOpKind.create:
        final store = await svc.createStore(
          houseId,
          name: op.body['name'] as String,
          icon: op.body['icon'] as String,
          color: op.body['color'] as String,
          brand: op.body['brand'] as String?,
          location: op.body['location'] as String?,
          openingHours: (op.body['openingHours'] as List?)
              ?.map(
                (e) => OpeningHoursInterval.fromJson(e as Map<String, dynamic>),
              )
              .toList(),
          contact: op.body['contact'] as String?,
          responsible: op.body['responsible'] as String?,
          notes: op.body['notes'] as String?,
        );
        return SyncResult(store);
      case SyncOpKind.update:
        if (id == null) return SyncResult.empty;
        final store = await svc.updateStore(
          houseId,
          id,
          name: op.body['name'] as String?,
          icon: op.body['icon'] as String?,
          color: op.body['color'] as String?,
          brand: op.body['brand'] as String?,
          location: op.body['location'] as String?,
          openingHours: (op.body['openingHours'] as List?)
              ?.map(
                (e) => OpeningHoursInterval.fromJson(e as Map<String, dynamic>),
              )
              .toList(),
          contact: op.body['contact'] as String?,
          responsible: op.body['responsible'] as String?,
          notes: op.body['notes'] as String?,
        );
        return SyncResult(store);
      case SyncOpKind.delete:
        if (id == null) return SyncResult.empty;
        await svc.deleteStore(houseId, id);
        return SyncResult.empty;
      case SyncOpKind.reorder:
        final raw = (op.body['order'] as List).cast<Map>();
        final order = raw
            .map((e) => (id: e['id'] as int, sortOrder: e['sortOrder'] as int))
            .toList();
        await svc.reorderStores(houseId, order);
        return SyncResult.empty;
      case SyncOpKind.toggle:
      case SyncOpKind.restore:
      case SyncOpKind.permanentDelete:
      case SyncOpKind.emptyTrash:
      case SyncOpKind.archive:
      case SyncOpKind.unarchive:
      case SyncOpKind.setImage:
      case SyncOpKind.clearImage:
      case SyncOpKind.setItemDefaults:
      case SyncOpKind.setItemSort:
      case SyncOpKind.batch:
        return SyncResult.empty;
    }
  }

  Future<SyncResult> _executeLabel(SyncOp op) async {
    final svc = LabelService.instance;
    final houseId = op.houseId;
    final id = op.entityId;
    switch (op.op) {
      case SyncOpKind.create:
        final label = await svc.createLabel(
          houseId,
          name: op.body['name'] as String,
          icon: op.body['icon'] as String,
          color: op.body['color'] as String,
          listId: op.body['listId'] as int?,
        );
        return SyncResult(label);
      case SyncOpKind.update:
        if (id == null) return SyncResult.empty;
        // Presence is significant: `listId` absent leaves the scope alone; a
        // key present with a value (including null → global) re-scopes it.
        final label = await svc.updateLabel(
          houseId,
          id,
          name: op.body['name'] as String?,
          icon: op.body['icon'] as String?,
          color: op.body['color'] as String?,
          listId: op.body.containsKey('listId')
              ? op.body['listId']
              : labelListIdUnset,
        );
        return SyncResult(label);
      case SyncOpKind.delete:
        if (id == null) return SyncResult.empty;
        await svc.deleteLabel(houseId, id);
        return SyncResult.empty;
      case SyncOpKind.reorder:
        final raw = (op.body['order'] as List).cast<Map>();
        final order = raw
            .map((e) => (id: e['id'] as int, sortOrder: e['sortOrder'] as int))
            .toList();
        await svc.reorderLabels(houseId, order);
        return SyncResult.empty;
      case SyncOpKind.toggle:
      case SyncOpKind.restore:
      case SyncOpKind.permanentDelete:
      case SyncOpKind.emptyTrash:
      case SyncOpKind.archive:
      case SyncOpKind.unarchive:
      case SyncOpKind.setImage:
      case SyncOpKind.clearImage:
      case SyncOpKind.setItemDefaults:
      case SyncOpKind.setItemSort:
      case SyncOpKind.batch:
        return SyncResult.empty;
    }
  }

  Future<SyncResult> _executeNote(SyncOp op) async {
    final svc = NoteService.instance;
    final houseId = op.houseId;
    final id = op.entityId;
    switch (op.op) {
      case SyncOpKind.create:
        final note = await svc.createNote(
          houseId,
          title: op.body['title'] as String,
          content: op.body['content'] as String?,
          color: op.body['color'] as String?,
        );
        return SyncResult(note);
      case SyncOpKind.update:
        if (id == null) return SyncResult.empty;
        final note = await svc.updateNote(
          houseId,
          id,
          title: op.body['title'] as String?,
          content: op.body['content'] as String?,
          color: op.body['color'] as String?,
          isPinned: op.body['isPinned'] as bool?,
        );
        return SyncResult(note);
      case SyncOpKind.delete:
        if (id == null) return SyncResult.empty;
        await svc.deleteNote(houseId, id);
        return SyncResult.empty;
      case SyncOpKind.restore:
        if (id == null) return SyncResult.empty;
        final note = await svc.restoreNote(houseId, id);
        return SyncResult(note);
      case SyncOpKind.permanentDelete:
        if (id == null) return SyncResult.empty;
        await svc.permanentlyDeleteNote(houseId, id);
        return SyncResult.empty;
      case SyncOpKind.emptyTrash:
        await svc.emptyNotesTrash(houseId);
        return SyncResult.empty;
      case SyncOpKind.reorder:
        final raw = (op.body['order'] as List).cast<Map>();
        final order = raw
            .map((e) => (id: e['id'] as int, sortOrder: e['sortOrder'] as int))
            .toList();
        await svc.reorderNotes(houseId, order);
        return SyncResult.empty;
      case SyncOpKind.toggle:
        if (id == null) return SyncResult.empty;
        return _executeNoteTaskLine(svc, houseId, id, op.body);
      case SyncOpKind.archive:
      case SyncOpKind.unarchive:
      case SyncOpKind.setImage:
      case SyncOpKind.clearImage:
      case SyncOpKind.setItemDefaults:
      case SyncOpKind.setItemSort:
      case SyncOpKind.batch:
        return SyncResult.empty;
    }
  }

  /// Land a queued task-line tick on the note's *current* body.
  ///
  /// The op carries `{ordinal, text, checked}` — the change, not the document.
  /// Rewriting the whole body from a cache the queue may have held for hours
  /// is a write the server cannot arbitrate: it answers 200 and silently
  /// reverts every phone or web edit made in the window. So the body is read
  /// fresh here and only the one line is written.
  ///
  /// There is no single-note read, so the note comes out of the house listing.
  Future<SyncResult> _executeNoteTaskLine(
    NoteService svc,
    int houseId,
    int id,
    Map<String, dynamic> body,
  ) async {
    final ordinal = body['ordinal'] as int?;
    final checked = body['checked'] as bool?;
    final text = body['text'] as String?;
    if (ordinal == null || checked == null || text == null) {
      return SyncResult.empty;
    }
    Note? note;
    for (final n in await svc.getNotes(houseId)) {
      if (n.id == id) note = n;
    }
    final content = note?.content;
    if (note == null || content == null) return SyncResult.empty;
    final updated = applyTaskLineWrite(
      content,
      ordinal: ordinal,
      text: text,
      checked: checked,
      sink: body['sink'] == true,
    );
    if (updated == content) return SyncResult(note);
    return SyncResult(await svc.updateNote(houseId, id, content: updated));
  }
}

/// Decode a queued `prices` payload back into [ItemPrice]s. Null (the key was
/// omitted) leaves prices unchanged, so it stays null; a list — even empty —
/// is passed through so an empty array can clear all prices on update.
List<ItemPrice>? _pricesFromBody(Object? raw) {
  if (raw == null) return null;
  return (raw as List)
      .map((e) => ItemPrice.fromJson(e as Map<String, dynamic>))
      .toList();
}

/// Decode a queued `customFields` payload back into [FieldValue]s. Null (the
/// key was omitted) leaves values unchanged; a list — even empty — is passed
/// through so an empty array can clear all values on update.
List<FieldValue>? _customFieldsFromBody(Object? raw) {
  if (raw == null) return null;
  return (raw as List)
      .map((e) => FieldValue.fromJson(e as Map<String, dynamic>))
      .toList();
}

/// Decode a queued `options` payload back into the option-input maps
/// [CustomFieldService] sends. Null (key omitted) leaves options unchanged; a
/// list — even empty — is passed through so an update can clear them.
List<Map<String, dynamic>>? _fieldOptionsFromBody(Object? raw) {
  if (raw == null) return null;
  return (raw as List).cast<Map<String, dynamic>>();
}

/// Helpers to extract the server id from a result, used by the manager to
/// bind temp ids after a create.
int? serverIdOf(Object? entity) {
  if (entity is ChecklistList) return entity.id;
  if (entity is ListItem) return entity.id;
  if (entity is Category) return entity.id;
  if (entity is Store) return entity.id;
  if (entity is Label) return entity.id;
  if (entity is Note) return entity.id;
  if (entity is Photo) return entity.id;
  if (entity is FieldDefinition) return entity.id;
  return null;
}
