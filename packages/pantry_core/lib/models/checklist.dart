import 'package:pantry_core/models/custom_field.dart';
import 'package:pantry_core/models/item_defaults.dart';
import 'package:pantry_core/models/list_kind.dart';
import 'package:pantry_core/models/list_recurrence.dart';
import 'package:pantry_core/models/stock.dart';
import 'package:pantry_core/models/stock_links.dart';
import 'package:pantry_core/services/server_version_service.dart';

export 'package:pantry_core/models/stock_links.dart';

/// Sentinel id used by the synthetic "All lists" meta view. Real list ids on
/// the backend are always positive; temp ids minted by SyncManager are
/// negative. `0` is unused by both, which keeps the sentinel disjoint.
const int kAllListsId = 0;

/// Sentinel id of the synthetic "All inventories" meta view, the inventory
/// counterpart of [kAllListsId]. Temp ids count down from -1, so the far end
/// of the range stays out of their way.
const int kAllInventoriesId = -0x80000000;

/// Whether [id] names one of the synthetic "All" meta views rather than a
/// list.
bool isAllListsId(int? id) => id == kAllListsId || id == kAllInventoriesId;

/// The sentinel id of [kind]'s "All" meta view, or null for a kind without
/// one.
int? allListsIdOf(ListKind kind) => switch (kind) {
  ListKind.checklist => kAllListsId,
  ListKind.inventory => kAllInventoriesId,
  ListKind.template => null,
};

class ChecklistList {
  final int id;
  final int houseId;
  final String name;
  final String? description;
  final String icon;
  final String? color;
  final int sortOrder;

  /// What the list is for. Lists from servers without
  /// [ServerFeature.listKinds] are all checklists.
  final ListKind kind;

  /// The recurrence policy an editor picked for this list's new items. See
  /// [ChecklistRecurrence.recurrenceDefault] for what it resolves to.
  final ListRecurrenceMode defaultRecurrenceMode;

  /// The recurrence new items actually start with. Tracks the last item added
  /// while [defaultRecurrenceMode] is [ListRecurrenceMode.remember].
  final ListRecurrenceKind defaultRecurrenceKind;
  final String? defaultRrule;
  final bool defaultRepeatFromCompletion;
  final bool hideProgressHero;

  /// Whether new items are removed once completed. Derived, and the only shape
  /// of the recurrence default that servers without
  /// [ServerFeature.listDefaultRecurrence] understand.
  bool get deleteOnDoneDefault =>
      defaultRecurrenceKind == ListRecurrenceKind.once;
  final int createdAt;
  final int updatedAt;

  /// Epoch-ms the list was trashed / archived, or `null` when it's active.
  /// The trash/archive views are served by dedicated endpoints, so these aren't
  /// required for logic; they mirror the server shape (and the item model) and
  /// are handy for badging a list's lifecycle state. A list is in at most one of
  /// the three states (active / trash / archive).
  final int? deletedAt;
  final int? archivedAt;

  /// Epoch seconds of the check that last left this list with no open items.
  /// Never cleared — unchecking or adding items leaves it standing — so it
  /// records the last sign-off, not whether the list is complete right now.
  final int? lastCompletedAt;

  /// Whether the current user may edit this list's settings (name/icon/color).
  /// `null` on servers without the `share-users` capability, where gating falls
  /// back to house-level `canEditLists`. See [ChecklistSharing].
  final bool? canEdit;

  /// Whether the user reaches this list *only* via a share (rather than through
  /// house membership). Combined with [canEdit] this decides whether the whole
  /// list is read-only: a `sharedOnly` list without edit access disables every
  /// item write. `null` on servers without the `share-users` capability.
  final bool? sharedOnly;

  /// What new items on this list start with. `null` from servers without
  /// [ServerFeature.listItemDefaults], which describe only the recurrence, through
  /// the `defaultRecurrence*` fields.
  final ItemDefaults? itemDefaults;

  /// Whether a template item drawn into this list fills the details it leaves
  /// empty from [itemDefaults]. `null` on templates, which are never drawn
  /// into, and from servers without [ServerFeature.templates].
  final bool? fillFromDefaults;

  /// Inventories only: how many items are low, out, expiring or expired.
  final int? needsRestock;

  /// Inventories only: how many days before its date an item counts as
  /// expiring.
  final int? expiryLeadDays;

  /// Inventories only: the checklist items needing restock are put on. Null
  /// when unset, or when that checklist is archived or gone.
  final int? restockChecklistId;

  /// Inventories only: whether members get a daily summary of what newly ran
  /// low or started expiring here.
  final bool? stockSummary;

  /// Whether only [ownerUid] and the people they share it with can see the
  /// list, house admins included. False from servers without
  /// [ServerFeature.privateLists].
  final bool isPrivate;

  /// The account a private list belongs to; null for a house list.
  final String? ownerUid;

  const ChecklistList({
    required this.id,
    required this.houseId,
    required this.name,
    this.description,
    required this.icon,
    this.color,
    required this.sortOrder,
    this.kind = ListKind.checklist,
    this.defaultRecurrenceMode = ListRecurrenceMode.remember,
    this.defaultRecurrenceKind = ListRecurrenceKind.none,
    this.defaultRrule,
    this.defaultRepeatFromCompletion = false,
    this.hideProgressHero = false,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    this.archivedAt,
    this.lastCompletedAt,
    this.canEdit,
    this.sharedOnly,
    this.itemDefaults,
    this.fillFromDefaults,
    this.needsRestock,
    this.expiryLeadDays,
    this.restockChecklistId,
    this.stockSummary,
    this.isPrivate = false,
    this.ownerUid,
  });

  factory ChecklistList.fromJson(Map<String, dynamic> json) => ChecklistList(
    id: json['id'] as int,
    houseId: json['houseId'] as int,
    name: json['name'] as String,
    description: json['description'] as String?,
    icon: json['icon'] as String,
    color: json['color'] as String?,
    sortOrder: json['sortOrder'] as int,
    kind: ListKind.parse(json['kind']),
    defaultRecurrenceMode: ListRecurrenceMode.parse(
      json['defaultRecurrenceMode'],
    ),
    // Servers without the recurrence default describe it only as the "one-time"
    // flag, which lands on the same effective recurrence.
    defaultRecurrenceKind: json.containsKey('defaultRecurrenceKind')
        ? ListRecurrenceKind.parse(json['defaultRecurrenceKind'])
        : ((json['deleteOnDoneDefault'] as bool? ?? false)
              ? ListRecurrenceKind.once
              : ListRecurrenceKind.none),
    defaultRrule: json['defaultRrule'] as String?,
    defaultRepeatFromCompletion:
        json['defaultRepeatFromCompletion'] as bool? ?? false,
    hideProgressHero: json['hideProgressHero'] as bool? ?? false,
    createdAt: json['createdAt'] as int,
    updatedAt: json['updatedAt'] as int,
    deletedAt: json['deletedAt'] as int?,
    archivedAt: json['archivedAt'] as int?,
    lastCompletedAt: json['lastCompletedAt'] as int?,
    canEdit: json['canEdit'] as bool?,
    sharedOnly: json['sharedOnly'] as bool?,
    itemDefaults: json['itemDefaults'] is Map
        ? ItemDefaults.fromJson(
            Map<String, dynamic>.from(json['itemDefaults'] as Map),
          )
        : null,
    fillFromDefaults: json['fillFromDefaults'] as bool?,
    needsRestock: json['needsRestock'] as int?,
    expiryLeadDays: json['expiryLeadDays'] as int?,
    restockChecklistId: json['restockChecklistId'] as int?,
    stockSummary: json['stockSummary'] as bool?,
    isPrivate: json['isPrivate'] as bool? ?? false,
    ownerUid: json['ownerUid'] as String?,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'houseId': houseId,
    'name': name,
    'description': description,
    'icon': icon,
    'color': color,
    'sortOrder': sortOrder,
    'kind': kind.wire,
    'deleteOnDoneDefault': deleteOnDoneDefault,
    'defaultRecurrenceMode': defaultRecurrenceMode.wire,
    'defaultRecurrenceKind': defaultRecurrenceKind.wire,
    'defaultRrule': defaultRrule,
    'defaultRepeatFromCompletion': defaultRepeatFromCompletion,
    'hideProgressHero': hideProgressHero,
    'createdAt': createdAt,
    'updatedAt': updatedAt,
    'deletedAt': deletedAt,
    'archivedAt': archivedAt,
    'lastCompletedAt': lastCompletedAt,
    'canEdit': canEdit,
    'sharedOnly': sharedOnly,
    'itemDefaults': ?itemDefaults?.toJson(),
    'fillFromDefaults': ?fillFromDefaults,
    'needsRestock': ?needsRestock,
    'expiryLeadDays': ?expiryLeadDays,
    'restockChecklistId': ?restockChecklistId,
    'stockSummary': ?stockSummary,
    if (isPrivate) 'isPrivate': true,
    'ownerUid': ?ownerUid,
  };

  ChecklistList copyWith({
    int? id,
    String? name,
    String? description,
    String? icon,
    String? color,
    int? sortOrder,
    ListRecurrenceMode? defaultRecurrenceMode,
    ListRecurrenceKind? defaultRecurrenceKind,
    String? defaultRrule,
    bool clearDefaultRrule = false,
    bool? defaultRepeatFromCompletion,
    bool? hideProgressHero,
    int? updatedAt,
    int? deletedAt,
    bool clearDeletedAt = false,
    int? archivedAt,
    bool clearArchivedAt = false,
    int? lastCompletedAt,
    ItemDefaults? itemDefaults,
    bool? fillFromDefaults,
    int? needsRestock,
    int? expiryLeadDays,
    int? restockChecklistId,
    bool clearRestockChecklistId = false,
    bool? stockSummary,
  }) => ChecklistList(
    isPrivate: isPrivate,
    ownerUid: ownerUid,
    id: id ?? this.id,
    houseId: houseId,
    name: name ?? this.name,
    description: description ?? this.description,
    icon: icon ?? this.icon,
    color: color ?? this.color,
    sortOrder: sortOrder ?? this.sortOrder,
    kind: kind,
    defaultRecurrenceMode: defaultRecurrenceMode ?? this.defaultRecurrenceMode,
    defaultRecurrenceKind: defaultRecurrenceKind ?? this.defaultRecurrenceKind,
    defaultRrule: clearDefaultRrule
        ? null
        : (defaultRrule ?? this.defaultRrule),
    defaultRepeatFromCompletion:
        defaultRepeatFromCompletion ?? this.defaultRepeatFromCompletion,
    hideProgressHero: hideProgressHero ?? this.hideProgressHero,
    createdAt: createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: clearDeletedAt ? null : (deletedAt ?? this.deletedAt),
    archivedAt: clearArchivedAt ? null : (archivedAt ?? this.archivedAt),
    lastCompletedAt: lastCompletedAt ?? this.lastCompletedAt,
    canEdit: canEdit,
    sharedOnly: sharedOnly,
    itemDefaults: itemDefaults ?? this.itemDefaults,
    fillFromDefaults: fillFromDefaults ?? this.fillFromDefaults,
    needsRestock: needsRestock ?? this.needsRestock,
    expiryLeadDays: expiryLeadDays ?? this.expiryLeadDays,
    restockChecklistId: clearRestockChecklistId
        ? null
        : (restockChecklistId ?? this.restockChecklistId),
    stockSummary: stockSummary ?? this.stockSummary,
  );
}

extension ChecklistSharing on ChecklistList {
  /// Whether item-level writes (add / check-off / edit / move / copy / delete
  /// item, reorder) are permitted on this list based on its share level. A
  /// view-only shared list (`sharedOnly && !canEdit`) is fully read-only;
  /// everything else keeps the normal granular capabilities. Only consulted
  /// when the server advertises `share-users`; otherwise always writable.
  bool get isWritable {
    if (!ServerFeature.shareUsers) return true;
    return !((sharedOnly ?? false) && !(canEdit ?? true));
  }

  /// Whether this list's own settings (name/icon/color) may be edited. Honors
  /// the per-list [ChecklistList.canEdit] when the server advertises
  /// `share-users`; otherwise falls back to the house-level [houseCanEdit].
  bool canEditSettingsWith(bool houseCanEdit) =>
      ServerFeature.shareUsers ? (canEdit ?? houseCanEdit) : houseCanEdit;
}

extension ChecklistPrivacy on ChecklistList {
  /// Whether the list is marked private on a server that has private lists.
  bool get showsAsPrivate => ServerFeature.privateLists && isPrivate;

  /// Whether [uid] owns this private list.
  bool isOwnedBy(String? uid) => isPrivate && uid != null && ownerUid == uid;

  /// Whether this list and [other] may be linked (restock, stock and template
  /// links): both house lists, or both private to the same account.
  bool sharesOwnerWith(ChecklistList other) =>
      (isPrivate ? ownerUid : null) ==
      (other.isPrivate ? other.ownerUid : null);

  /// Whether [uid] may switch the list between private and shared with the
  /// house, or give it to another member: the owner of a private list, or an
  /// admin on a house list.
  bool canManagePrivacy({required String? uid, required bool isAdmin}) =>
      ServerFeature.privateLists &&
      id > 0 &&
      (isPrivate ? isOwnedBy(uid) : isAdmin);
}

extension ChecklistRecurrence on ChecklistList {
  /// The list's [ChecklistList.itemDefaults] when the server manages them,
  /// otherwise `null` and the `defaultRecurrence*` fields apply.
  ItemDefaults? get activeItemDefaults =>
      ServerFeature.listItemDefaults ? itemDefaults : null;

  /// The recurrence new items on this list start with. A pinned mode names it
  /// outright; [ListRecurrenceMode.remember] defers to whatever the last item
  /// added used, which the add-item form reports back.
  ///
  /// Servers without [ServerFeature.listDefaultRecurrence] only ever store the
  /// "one-time" flag, and the add-item form has always rewritten it — which is
  /// exactly the remembering policy, narrowed to two of the three recurrences.
  ///
  /// With [itemDefaults] the recurrence is one key among the others, and its
  /// write-back goes out with theirs, so it never [ListRecurrenceDefault.remembers]
  /// here.
  ListRecurrenceDefault get recurrenceDefault {
    final defaults = activeItemDefaults;
    if (defaults != null) {
      final value =
          (defaults.recurrence.prefill ?? RecurrenceDefaultValue.staple)
              .normalized();
      return ListRecurrenceDefault(
        kind: value.kind,
        rrule: value.rrule,
        repeatFromCompletion: value.repeatFromCompletion,
      );
    }
    if (!ServerFeature.listDefaultRecurrence) {
      return ListRecurrenceDefault(
        kind: defaultRecurrenceKind,
        remembers: true,
      );
    }
    final pinned = defaultRecurrenceMode.pinned;
    return ListRecurrenceDefault(
      kind: pinned ?? defaultRecurrenceKind,
      rrule: defaultRrule,
      repeatFromCompletion: defaultRepeatFromCompletion,
      remembers: pinned == null,
    );
  }
}

/// A single price entry for an item. [storeId] `null` is the store-less
/// (default) price — at most one per item; a non-null [storeId] scopes the
/// price to that store, at most one per store. [priceType] is `'set'` (single
/// amount in [priceMin]), `'range'` ([priceMin]–[priceMax]), or null for no
/// price. [priceCurrency] is an ISO 4217 code. Gated behind the `item-price`
/// capability.
class ItemPrice {
  final int? storeId;
  final String? priceType;
  final double? priceMin;
  final double? priceMax;
  final String? priceCurrency;

  const ItemPrice({
    this.storeId,
    this.priceType,
    this.priceMin,
    this.priceMax,
    this.priceCurrency,
  });

  factory ItemPrice.fromJson(Map<String, dynamic> json) => ItemPrice(
    storeId: json['storeId'] as int?,
    priceType: json['priceType'] as String?,
    priceMin: (json['priceMin'] as num?)?.toDouble(),
    priceMax: (json['priceMax'] as num?)?.toDouble(),
    priceCurrency: json['priceCurrency'] as String?,
  );

  Map<String, dynamic> toJson() => {
    'storeId': storeId,
    'priceType': priceType,
    'priceMin': priceMin,
    'priceMax': priceMax,
    'priceCurrency': priceCurrency,
  };
}

class ListItem {
  final int id;
  final int listId;
  final String name;
  final String? description;
  final int? categoryId;
  final List<int> storeIds;
  final List<int> labelIds;
  final String? quantity;
  final bool done;
  final int? doneAt;
  final String? doneBy;
  final String? rrule;
  final bool repeatFromCompletion;
  final bool deleteOnDone;
  final int? nextDueAt;
  final int? imageFileId;
  final String? imageUploadedBy;
  final String? addedBy;
  final String? barcode;

  /// Prices for this item, one per store plus an optional store-less default.
  /// Empty when the item carries no price. See [ItemPrice] and the resolution
  /// helpers in `utils/price.dart`. Gated behind the `item-price` capability.
  final List<ItemPrice> prices;

  /// Per-item custom-field values, one per filled field. Empty when the item
  /// carries none. Gated behind the `custom-fields` capability; mirrors
  /// [prices] in how it rides the item's create/update payload.
  final List<FieldValue> customFields;

  /// Inventory and template items. Null on checklist items, and on template
  /// items that leave it to the inventory's default.
  final StockMode? stockMode;

  /// Inventory items in [StockMode.level].
  final StockLevel? stockLevel;

  /// Free text; its first number is the value ("12 eggs").
  final String? target;
  final String? reorderPoint;

  /// Server-computed on inventory items; recomputed locally after an edit
  /// until the server's answer replaces it.
  final StockStatus? stockStatus;
  final String? shortfall;
  final ExpiryStatus? expiryStatus;

  /// Midnight, in epoch seconds, of the last day the item is good.
  final int? expiresAt;
  final int? shelfLifeDays;

  /// Inventory items: whether an unlinked item finds or adds a same-name item
  /// on the restock checklist when it needs restock. Null elsewhere.
  final bool? autoLink;

  /// Inventory items: the checklist item it is linked to.
  final StockLinkRow? stockLink;

  /// Inventory items: same-name checklist items to pick from, while several
  /// match and none is linked.
  final List<StockLinkRow> linkCandidates;

  /// Checklist items: the inventory items this one restocks, earliest linked
  /// first.
  final List<StockLinkSource> restocks;

  /// Checklist items: the quantity was set by hand, so the restock sync leaves
  /// it alone until the item is next done.
  final bool quantityPinned;

  /// Checklist items: what checking it off put into stock, until unchecked.
  final List<RestockEntry>? restock;

  /// Only on the response of the write that caused them, never cached: what
  /// the restock sync did, what a tick restocked, what an uncheck undid.
  final List<RestockSyncEvent> restockSync;
  final List<RestockEntry> restocked;
  final List<RestockEntry> restockUndone;

  final int sortOrder;
  final int createdAt;
  final int updatedAt;
  final int? deletedAt;
  final int? archivedAt;

  const ListItem({
    required this.id,
    required this.listId,
    required this.name,
    this.description,
    this.categoryId,
    this.storeIds = const [],
    this.labelIds = const [],
    this.quantity,
    required this.done,
    this.doneAt,
    this.doneBy,
    this.rrule,
    required this.repeatFromCompletion,
    required this.deleteOnDone,
    this.nextDueAt,
    this.imageFileId,
    this.imageUploadedBy,
    this.addedBy,
    this.barcode,
    this.prices = const [],
    this.customFields = const [],
    this.stockMode,
    this.stockLevel,
    this.target,
    this.reorderPoint,
    this.stockStatus,
    this.shortfall,
    this.expiryStatus,
    this.expiresAt,
    this.shelfLifeDays,
    this.autoLink,
    this.stockLink,
    this.linkCandidates = const [],
    this.restocks = const [],
    this.quantityPinned = false,
    this.restock,
    this.restockSync = const [],
    this.restocked = const [],
    this.restockUndone = const [],
    required this.sortOrder,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    this.archivedAt,
  });

  factory ListItem.fromJson(Map<String, dynamic> json) => ListItem(
    id: json['id'] as int,
    listId: json['listId'] as int,
    name: json['name'] as String,
    description: json['description'] as String?,
    categoryId: json['categoryId'] as int?,
    storeIds: ((json['storeIds'] as List?) ?? const [])
        .map((e) => e as int)
        .toList(),
    labelIds: ((json['labelIds'] as List?) ?? const [])
        .map((e) => e as int)
        .toList(),
    quantity: json['quantity'] as String?,
    // Template and inventory items are never checked off and carry no done
    // state; inventory items carry no recurrence either.
    done: json['done'] as bool? ?? false,
    doneAt: json['doneAt'] as int?,
    doneBy: json['doneBy'] as String?,
    rrule: json['rrule'] as String?,
    repeatFromCompletion: json['repeatFromCompletion'] as bool? ?? false,
    deleteOnDone: json['deleteOnDone'] as bool? ?? false,
    nextDueAt: json['nextDueAt'] as int?,
    imageFileId: json['imageFileId'] as int?,
    imageUploadedBy: json['imageUploadedBy'] as String?,
    addedBy: json['addedBy'] as String?,
    barcode: json['barcode'] as String?,
    prices: _pricesFromJson(json),
    customFields: _customFieldsFromJson(json),
    stockMode: StockMode.tryParse(json['stockMode']),
    stockLevel: StockLevel.tryParse(json['stockLevel']),
    target: json['target'] as String?,
    reorderPoint: json['reorderPoint'] as String?,
    stockStatus: StockStatus.tryParse(json['stockStatus']),
    shortfall: json['shortfall'] as String?,
    expiryStatus: ExpiryStatus.tryParse(json['expiryStatus']),
    expiresAt: json['expiresAt'] as int?,
    shelfLifeDays: json['shelfLifeDays'] as int?,
    autoLink: json['autoLink'] as bool?,
    stockLink: json['stockLink'] is Map
        ? StockLinkRow.fromJson(
            Map<String, dynamic>.from(json['stockLink'] as Map),
          )
        : null,
    linkCandidates: StockLinkRow.listFrom(json['linkCandidates']),
    restocks: StockLinkSource.listFrom(json['restocks']),
    quantityPinned: json['quantityPinned'] as bool? ?? false,
    restock: json['restock'] is List
        ? RestockEntry.listFrom(json['restock'])
        : null,
    restockSync: RestockSyncEvent.listFrom(json['restockSync']),
    restocked: RestockEntry.listFrom(json['restocked']),
    restockUndone: RestockEntry.listFrom(json['restockUndone']),
    sortOrder: json['sortOrder'] as int,
    createdAt: json['createdAt'] as int,
    updatedAt: json['updatedAt'] as int,
    deletedAt: json['deletedAt'] as int?,
    archivedAt: json['archivedAt'] as int?,
  );

  /// Read prices from either shape: the new `prices` array (servers advertising
  /// `item-price-per-store`, and our own cache) or the legacy flat
  /// `priceType/priceMin/priceMax/priceCurrency` fields (older servers), which
  /// collapse to a single store-less [ItemPrice].
  static List<ItemPrice> _pricesFromJson(Map<String, dynamic> json) {
    final raw = json['prices'];
    if (raw is List) {
      return raw
          .map((e) => ItemPrice.fromJson(e as Map<String, dynamic>))
          .toList();
    }
    final type = json['priceType'] as String?;
    final min = (json['priceMin'] as num?)?.toDouble();
    if ((type == 'set' || type == 'range') && min != null) {
      return [
        ItemPrice(
          priceType: type,
          priceMin: min,
          priceMax: (json['priceMax'] as num?)?.toDouble(),
          priceCurrency: json['priceCurrency'] as String?,
        ),
      ];
    }
    return const [];
  }

  /// Read custom-field values from the `customFields` array (present on servers
  /// advertising `custom-fields`, and our own cache); absent elsewhere.
  static List<FieldValue> _customFieldsFromJson(Map<String, dynamic> json) {
    final raw = json['customFields'];
    if (raw is List) {
      return raw
          .map((e) => FieldValue.fromJson(e as Map<String, dynamic>))
          .toList();
    }
    return const [];
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'listId': listId,
    'name': name,
    'description': description,
    'categoryId': categoryId,
    'storeIds': storeIds,
    'labelIds': labelIds,
    'quantity': quantity,
    'done': done,
    'doneAt': doneAt,
    'doneBy': doneBy,
    'rrule': rrule,
    'repeatFromCompletion': repeatFromCompletion,
    'deleteOnDone': deleteOnDone,
    'nextDueAt': nextDueAt,
    'imageFileId': imageFileId,
    'imageUploadedBy': imageUploadedBy,
    'addedBy': addedBy,
    'barcode': barcode,
    'prices': prices.map((p) => p.toJson()).toList(),
    'customFields': customFields.map((v) => v.toJson()).toList(),
    'stockMode': ?stockMode?.wire,
    'stockLevel': ?stockLevel?.wire,
    'target': ?target,
    'reorderPoint': ?reorderPoint,
    'stockStatus': ?stockStatus?.wire,
    'shortfall': ?shortfall,
    'expiryStatus': ?expiryStatus?.wire,
    'expiresAt': ?expiresAt,
    'shelfLifeDays': ?shelfLifeDays,
    'autoLink': ?autoLink,
    'stockLink': ?stockLink?.toJson(),
    if (linkCandidates.isNotEmpty)
      'linkCandidates': linkCandidates.map((r) => r.toJson()).toList(),
    if (restocks.isNotEmpty)
      'restocks': restocks.map((r) => r.toJson()).toList(),
    if (quantityPinned) 'quantityPinned': true,
    'restock': ?restock?.map((r) => r.toJson()).toList(),
    'sortOrder': sortOrder,
    'createdAt': createdAt,
    'updatedAt': updatedAt,
    'deletedAt': deletedAt,
    'archivedAt': archivedAt,
  };

  ListItem copyWith({
    int? id,
    String? name,
    String? description,
    int? categoryId,
    bool clearCategory = false,
    List<int>? storeIds,
    List<int>? labelIds,
    String? quantity,
    bool? done,
    int? doneAt,
    String? doneBy,
    String? rrule,
    bool? repeatFromCompletion,
    bool? deleteOnDone,
    int? nextDueAt,
    int? imageFileId,
    bool clearImage = false,
    String? imageUploadedBy,
    String? barcode,
    List<ItemPrice>? prices,
    List<FieldValue>? customFields,
    StockMode? stockMode,
    StockLevel? stockLevel,
    String? target,
    bool clearTarget = false,
    String? reorderPoint,
    bool clearReorderPoint = false,
    StockStatus? stockStatus,
    String? shortfall,
    bool clearShortfall = false,
    ExpiryStatus? expiryStatus,
    int? expiresAt,
    bool clearExpiresAt = false,
    int? shelfLifeDays,
    bool clearShelfLifeDays = false,
    bool? autoLink,
    StockLinkRow? stockLink,
    bool clearStockLink = false,
    List<StockLinkRow>? linkCandidates,
    bool? quantityPinned,
    List<RestockEntry>? restock,
    bool clearRestock = false,
    List<RestockSyncEvent> restockSync = const [],
    int? sortOrder,
    int? updatedAt,
    int? deletedAt,
    bool clearDeletedAt = false,
    int? archivedAt,
    bool clearArchivedAt = false,
  }) => ListItem(
    id: id ?? this.id,
    listId: listId,
    name: name ?? this.name,
    description: description ?? this.description,
    categoryId: clearCategory ? null : (categoryId ?? this.categoryId),
    storeIds: storeIds ?? this.storeIds,
    labelIds: labelIds ?? this.labelIds,
    quantity: quantity ?? this.quantity,
    done: done ?? this.done,
    doneAt: doneAt ?? this.doneAt,
    doneBy: doneBy ?? this.doneBy,
    rrule: rrule ?? this.rrule,
    repeatFromCompletion: repeatFromCompletion ?? this.repeatFromCompletion,
    deleteOnDone: deleteOnDone ?? this.deleteOnDone,
    nextDueAt: nextDueAt ?? this.nextDueAt,
    imageFileId: clearImage ? null : (imageFileId ?? this.imageFileId),
    imageUploadedBy: clearImage
        ? null
        : (imageUploadedBy ?? this.imageUploadedBy),
    addedBy: addedBy,
    barcode: barcode ?? this.barcode,
    prices: prices ?? this.prices,
    customFields: customFields ?? this.customFields,
    stockMode: stockMode ?? this.stockMode,
    stockLevel: stockLevel ?? this.stockLevel,
    target: clearTarget ? null : (target ?? this.target),
    reorderPoint: clearReorderPoint
        ? null
        : (reorderPoint ?? this.reorderPoint),
    stockStatus: stockStatus ?? this.stockStatus,
    shortfall: clearShortfall ? null : (shortfall ?? this.shortfall),
    expiryStatus: expiryStatus ?? this.expiryStatus,
    expiresAt: clearExpiresAt ? null : (expiresAt ?? this.expiresAt),
    shelfLifeDays: clearShelfLifeDays
        ? null
        : (shelfLifeDays ?? this.shelfLifeDays),
    autoLink: autoLink ?? this.autoLink,
    stockLink: clearStockLink ? null : (stockLink ?? this.stockLink),
    linkCandidates: linkCandidates ?? this.linkCandidates,
    restocks: restocks,
    quantityPinned: quantityPinned ?? this.quantityPinned,
    restock: clearRestock ? null : (restock ?? this.restock),
    restockSync: restockSync,
    sortOrder: sortOrder ?? this.sortOrder,
    createdAt: createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: clearDeletedAt ? null : (deletedAt ?? this.deletedAt),
    archivedAt: clearArchivedAt ? null : (archivedAt ?? this.archivedAt),
  );

  /// This answer, carrying the sync feedback of [earlier] — an answer to the
  /// same write — ahead of its own.
  ListItem withSyncFeedbackOf(ListItem earlier) => earlier.restockSync.isEmpty
      ? this
      : copyWith(restockSync: [...earlier.restockSync, ...restockSync]);
}

/// Envelope returned by the house-scoped batch item endpoints (move / copy /
/// delete / category). [items] are the affected items to reconcile against
/// local state (empty for delete); [skipped] are ids the server refused for
/// access reasons — not errors, the rest of the batch still succeeded.
class PantryBatchResult {
  final bool success;
  final List<ListItem> items;
  final List<int> skipped;

  /// On a copy of template items: ids among [items] that were already on the
  /// destination and were brought back rather than added.
  final List<int> reused;

  const PantryBatchResult({
    required this.success,
    required this.items,
    required this.skipped,
    this.reused = const [],
  });

  factory PantryBatchResult.fromJson(Map<String, dynamic> json) =>
      PantryBatchResult(
        success: json['success'] as bool? ?? true,
        items: ((json['items'] as List?) ?? const [])
            .map((e) => ListItem.fromJson(e as Map<String, dynamic>))
            .toList(),
        skipped: ((json['skipped'] as List?) ?? const [])
            .map((e) => e as int)
            .toList(),
        reused: ((json['reused'] as List?) ?? const [])
            .map((e) => e as int)
            .toList(),
      );
}
