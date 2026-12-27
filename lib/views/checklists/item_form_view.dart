import 'dart:io';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mime/mime.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/category.dart' as models;
import 'package:pantry_core/models/store.dart' as models;
import 'package:pantry_core/models/label.dart' as models;
import 'package:pantry_core/models/checklist.dart';
import 'package:pantry_core/models/custom_field.dart';
import 'package:pantry_core/services/custom_field_service.dart';
import 'package:pantry_core/models/file_attach.dart';
import 'package:pantry_core/services/auth_service.dart';
import 'package:pantry_core/services/checklist_service.dart';
import 'package:pantry_core/services/server_version_service.dart';
import 'package:pantry/utils/app_toast.dart';
import 'package:pantry/utils/item_modal_route.dart';
import 'package:pantry_core/utils/platform_info.dart';
import 'package:pantry/utils/apple_host_info.dart';
import 'package:pantry_core/utils/quantity.dart';
import 'package:pantry_core/utils/stock_rules.dart';
import 'package:pantry_core/utils/rrule.dart';
import 'package:pantry_core/utils/text_direction.dart';
import 'package:pantry/views/categories/category_form_view.dart';
import 'package:pantry/views/custom_fields/item_custom_fields_editor.dart';
import 'package:pantry/views/notes/nextcloud_file_picker.dart';
import 'package:pantry_core/widgets/avif_image.dart';
import 'package:pantry/views/labels/label_form_view.dart';
import 'package:pantry/widgets/catalog_form.dart';
import 'package:pantry/views/stores/store_form_view.dart';
import 'package:pantry/widgets/markdown_editor.dart';
import 'package:pantry_core/models/item_defaults.dart';
import 'package:pantry_core/models/item_lifecycle.dart';
import 'package:pantry_core/models/item_start_values.dart';
import 'package:pantry_core/models/list_recurrence.dart';
import 'checklists_controller.dart';
import 'form_components.dart';
import 'item_form_fields.dart';
import 'item_form_image.dart';
import 'item_form_pickers.dart';
import 'price_input.dart';
import 'stock_cards.dart';
import 'stock_link_parts.dart';
import 'update_template_view.dart';
import 'package:pantry/views/checklists/item_draft.dart';

class ItemFormView extends StatefulWidget {
  final ChecklistsController controller;

  /// If non-null, we're editing this item. Otherwise creating a new one.
  final ListItem? item;

  /// The add bar's draft, when the bar was expanded into this form. Saving
  /// writes the form back into it and closes with `true`; the bar then adds
  /// the item, the way it adds any other.
  final ExpandedDraft? expanded;

  const ItemFormView({
    super.key,
    required this.controller,
    this.item,
    this.expanded,
  });

  @override
  State<ItemFormView> createState() => _ItemFormViewState();
}

/// The parts of the item form shown only once they hold something or are
/// asked for from the "Add details" chips.
enum _Detail {
  description,
  expiry,
  price,
  stores,
  customFields,
  type,
  image,
  barcode,
}

class _ItemFormViewState extends State<ItemFormView> {
  /// The optional sections on show. Seeded with those the item already fills,
  /// its list's defaults included; the rest wait behind "Add details".
  final Set<_Detail> _shown = {};

  /// The custom fields on show: those holding a value, and those added from
  /// "Add details". Each empty one waits there on its own chip.
  final Set<int> _shownFieldIds = {};

  /// The custom fields this item can carry: house-wide ones and its list's.
  List<FieldDefinition> get _applicableFields => CustomFieldService.sortFields(
    widget.controller.customFieldDefs.where(
      (f) => f.listId == null || f.listId == _effectiveListId,
    ),
  );

  late final TextEditingController _nameController;
  late final TextEditingController _quantityController;
  late final TextEditingController _barcodeController;

  /// Item description as markdown, driven by the WYSIWYG editor.
  late String _description;
  int? _selectedCategoryId;
  final Set<int> _selectedStoreIds = {};
  final Set<int> _selectedLabelIds = {};
  late ItemLifecycle _lifecycle;
  late RecurrenceState _recurrence;
  late final bool _priceEnabled;
  late final PricesDraft _prices;
  late final bool _customFieldsEnabled;

  /// Composed custom-field values, kept up to date by the editor's `onChanged`
  /// (no rebuild needed — it's only read on save).
  late List<FieldValue> _customFields;

  /// Stock and expiry, on inventory and template items.
  StockDraft? _stock;

  /// What a new item started from, when its list has item defaults.
  ItemStartValues? _startValues;
  bool _saving = false;
  bool _deleting = false;
  bool _catPickerOpen = false;
  bool _storePickerOpen = false;
  bool _labelPickerOpen = false;
  TextDirection _nameDir = TextDirection.ltr;
  XFile? _pickedImage;
  NextcloudImagePick? _pickedRemote;
  bool _removeExistingImage = false;

  /// The templates attached to this item's list that it can update.
  List<TemplateItemUpdate> _templateUpdates = const [];
  String? _focusedField;
  bool _cameraSupported = !PlatformInfo.isDesktop;
  final _nameFocus = FocusNode();
  final _descFocus = FocusNode();
  final _qtyFocus = FocusNode();
  final _barcodeFocus = FocusNode();

  bool get _isEditing => widget.item != null;

  /// The barcode as typed, or null when the field is empty.
  String? get _barcodeText => _trimmedOrNull(_barcodeController.text);

  static String? _trimmedOrNull(String? value) {
    final text = value?.trim() ?? '';
    return text.isEmpty ? null : text;
  }

  bool get _hasExistingImage =>
      (widget.item?.imageFileId != null || _queuedImage != null) &&
      !_removeExistingImage;

  /// The image this item's edit form should show when the server has none yet:
  /// one the sync queue is still holding from an earlier offline session.
  File? get _queuedImage {
    final item = widget.item;
    return item == null ? null : widget.controller.pendingItemImage(item.id);
  }

  /// The list whose scope governs which categories are offered: the edited
  /// item's own list, or — when adding — the list in context (null in the
  /// All-lists meta view, where the target isn't chosen yet, so only globals
  /// apply).
  int? get _effectiveListId {
    final item = widget.item;
    if (item != null) return item.listId;
    if (widget.expanded case final expanded?) return expanded.listId;
    final current = widget.controller.currentList;
    if (current == null || isAllListsId(current.id)) return null;
    return current.id;
  }

  /// The item defaults a new item on the current list starts from, or `null`
  /// when editing, in the All-lists view, or without the server capability.
  ItemDefaults? get _itemDefaults {
    if (_isEditing || widget.expanded != null) return null;
    final current = widget.controller.currentList;
    if (current == null || isAllListsId(current.id)) return null;
    return current.activeItemDefaults;
  }

  /// Inventory items don't recur, so their form has no recurrence section.
  bool get _hasRecurrence => _kind.hasRecurrence;

  /// The kind of the list in context, or of the "All" view the item is added
  /// from.
  ListKind get _kind {
    final listId = _effectiveListId;
    return listId == null
        ? widget.controller.kind
        : ChecklistService.instance.kindOf(listId);
  }

  List<models.Category> get _categories =>
      widget.controller.categoriesForList(_effectiveListId);
  List<models.Store> get _stores => widget.controller.sortedStores;
  bool get _storesEnabled => ServerFeature.stores;
  List<models.Store> get _selectedStores => [
    for (final s in _stores)
      if (_selectedStoreIds.contains(s.id)) s,
  ];

  /// Labels offered for this item, scoped to its effective list (globals plus
  /// the list's own). An already-attached out-of-scope label still renders via
  /// [_selectedLabels], which resolves against the full set.
  List<models.Label> get _labels =>
      widget.controller.labelsForList(_effectiveListId);
  bool get _labelsEnabled => ServerFeature.labels;
  List<models.Label> get _selectedLabels => [
    for (final l in widget.controller.sortedLabels)
      if (_selectedLabelIds.contains(l.id)) l,
  ];

  @override
  void initState() {
    super.initState();
    final item = widget.item;
    _nameController = TextEditingController(text: item?.name ?? '');
    _description = item?.description ?? '';
    _quantityController = TextEditingController(text: item?.quantity ?? '');
    _barcodeController = TextEditingController(text: item?.barcode ?? '');
    _selectedCategoryId = item?.categoryId;
    _selectedStoreIds.addAll(item?.storeIds ?? const []);
    _selectedLabelIds.addAll(item?.labelIds ?? const []);
    if (item != null) {
      _recurrence = RecurrenceState.fromRrule(
        item.rrule,
        repeatFromCompletion: item.repeatFromCompletion,
      );
      _lifecycle = lifecycleOf(item);
    } else {
      final recurrenceDefault =
          widget.controller.currentList?.recurrenceDefault ??
          ListRecurrenceDefault.neutral;
      _recurrence = RecurrenceState.fromRrule(
        recurrenceDefault.effectiveRrule,
        repeatFromCompletion: recurrenceDefault.repeatFromCompletion,
      );
      _lifecycle = recurrenceDefault.kind.lifecycle;
      final defaults = _itemDefaults;
      if (defaults != null) {
        final start = ItemStartValues.resolve(
          defaults,
          widget.controller.customFieldDefs,
          _effectiveListId,
        );
        _quantityController.text = start.quantity;
        _selectedCategoryId = start.categoryId;
        _selectedStoreIds.addAll(start.storeIds);
        _selectedLabelIds.addAll(start.labelIds);
        _customFields = List.of(start.customFieldValues);
        _startValues = start;
      }
    }
    if (ServerFeature.inventoryStock && !_kind.isChecklist) {
      _stock = StockDraft.forItem(item, template: _kind == ListKind.template);
      final start = _startValues;
      if (item == null && start != null) _stock!.applyStart(start);
    }
    _priceEnabled = ServerFeature.itemPrice;
    _prices = widget.expanded != null
        ? widget.expanded!.draft.price.copy()
        : item != null
        ? PricesDraft.fromItem(
            item,
            fallbackCurrency: widget.controller.lastCurrency,
          )
        : PricesDraft.empty(widget.controller.lastCurrency);
    _customFieldsEnabled = ServerFeature.customFields;
    if (item != null || _itemDefaults == null) {
      _customFields = List.of(item?.customFields ?? const []);
    }
    if (widget.expanded case final expanded?) _seedFrom(expanded);
    _shownFieldIds.addAll([
      for (final value in _customFields)
        if (value.isSet) value.fieldId,
    ]);
    _shown.addAll([
      for (final detail in _Detail.values)
        if (_offers(detail) && _holdsData(detail)) detail,
    ]);
    _nameDir = detectTextDirection(item?.name);
    _nameController.addListener(() {
      final dir = detectTextDirection(_nameController.text);
      if (dir != _nameDir) setState(() => _nameDir = dir);
    });
    if (_cameraSupported) {
      isiOSAppOnMac().then((onMac) {
        if (!mounted || !onMac) return;
        setState(() => _cameraSupported = false);
      });
    }
    for (final entry in {
      _nameFocus: 'name',
      _descFocus: 'desc',
      _qtyFocus: 'qty',
      _barcodeFocus: 'barcode',
    }.entries) {
      entry.key.addListener(() {
        final hasFocus = entry.key.hasFocus;
        if (hasFocus && _focusedField != entry.value) {
          setState(() => _focusedField = entry.value);
        } else if (!hasFocus && _focusedField == entry.value) {
          setState(() => _focusedField = null);
        }
      });
    }
    _loadTemplateUpdates();
  }

  /// Finds the templates this item can update. The action stays hidden until
  /// one turns up, and when the lookup fails.
  Future<void> _loadTemplateUpdates() async {
    final item = widget.item;
    if (item == null || !widget.controller.canUpdateTemplatesFrom(item)) {
      return;
    }
    try {
      final updates = await widget.controller.loadTemplateItemUpdates(item);
      if (mounted) setState(() => _templateUpdates = updates);
    } catch (e) {
      debugPrint('[ItemForm] Failed to load template updates: $e');
    }
  }

  Future<void> _openUpdateTemplate() async {
    final updated = await showUpdateTemplate(
      context,
      widget.controller,
      widget.item!,
      _templateUpdates,
    );
    if (updated == true) _loadTemplateUpdates();
  }

  /// Whether [detail] applies to this item at all.
  bool _offers(_Detail detail) => switch (detail) {
    _Detail.description || _Detail.image || _Detail.barcode => true,
    _Detail.expiry => _stock != null,
    _Detail.price => _priceEnabled,
    _Detail.stores => _storesEnabled,
    _Detail.customFields =>
      _customFieldsEnabled && _applicableFields.isNotEmpty,
    _Detail.type => _hasRecurrence,
  };

  bool _holdsData(_Detail detail) => switch (detail) {
    _Detail.description => _description.trim().isNotEmpty,
    _Detail.expiry => _stock?.expiryMode != ExpiryMode.none,
    _Detail.price => _prices.hasAnyPrice,
    _Detail.stores => _selectedStoreIds.isNotEmpty,
    _Detail.customFields => _shownFieldIds.isNotEmpty,
    _Detail.type => _lifecycle != ItemLifecycle.staple,
    _Detail.image =>
      _hasExistingImage || _pickedImage != null || _pickedRemote != null,
    _Detail.barcode => _barcodeController.text.trim().isNotEmpty,
  };

  bool _showing(_Detail detail) => detail == _Detail.customFields
      ? _offers(detail) && _shownFieldIds.isNotEmpty
      : _offers(detail) && _shown.contains(detail);

  void _reveal(_Detail detail) {
    setState(() => _shown.add(detail));
    if (detail == _Detail.description) _descFocus.requestFocus();
    if (detail == _Detail.barcode) _barcodeFocus.requestFocus();
  }

  String _detailLabel(_Detail detail) => switch (detail) {
    _Detail.description => m.checklists.itemForm.description,
    _Detail.expiry => m.stock.expiry.title,
    _Detail.price => m.checklists.price.label,
    _Detail.stores => m.checklists.itemForm.stores,
    _Detail.customFields => m.customFields.manageTitle,
    _Detail.type => m.checklists.itemTypes.label,
    _Detail.image => m.checklists.itemForm.image,
    _Detail.barcode => m.checklists.itemForm.barcode,
  };

  /// The chips that add each optional section not on show yet.
  Widget _addDetails() {
    final hidden = [
      for (final detail in _Detail.values)
        if (detail != _Detail.customFields &&
            _offers(detail) &&
            !_shown.contains(detail))
          detail,
    ];
    final hiddenFields = [
      if (_offers(_Detail.customFields))
        for (final field in _applicableFields)
          if (!_shownFieldIds.contains(field.id)) field,
    ];
    if (hidden.isEmpty && hiddenFields.isEmpty) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionLabel(text: m.checklists.itemForm.addDetails),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final detail in hidden)
                ActionChip(
                  avatar: const Icon(Icons.add, size: 18),
                  label: Text(_detailLabel(detail)),
                  onPressed: () => _reveal(detail),
                ),
              for (final field in hiddenFields)
                ActionChip(
                  avatar: const Icon(Icons.add, size: 18),
                  label: Text(field.name),
                  onPressed: () => setState(() => _shownFieldIds.add(field.id)),
                ),
            ],
          ),
        ],
      ),
    );
  }

  /// Starts the form where the add bar left off. Every part is copied, so
  /// cancelling leaves the bar's draft as it was.
  void _seedFrom(ExpandedDraft expanded) {
    final draft = expanded.draft;
    _nameController.text = expanded.name;
    _description = draft.description;
    _quantityController.text = expanded.quantity ?? draft.quantity;
    _barcodeController.text = draft.barcode ?? '';
    _selectedCategoryId = draft.categoryId ?? expanded.categoryId;
    _selectedStoreIds
      ..clear()
      ..addAll(draft.storeIds);
    _selectedLabelIds
      ..clear()
      ..addAll(draft.labelIds);
    _lifecycle = draft.lifecycle;
    _recurrence = RecurrenceState.fromRrule(
      draft.recurrence.toRrule(),
      repeatFromCompletion: draft.recurrence.repeatFromCompletion,
    );
    _stock = draft.stock?.copy();
    if (expanded.quantity case final quantity?) {
      if (_stock?.template == false) _stock!.quantity = quantity;
    }
    _customFields = List.of(expanded.customFields);
    _pickedImage = draft.imageFile;
    _pickedRemote = draft.remoteImage;
  }

  /// Writes the form back into the add bar's draft, for the bar to add.
  Future<void> _saveToDraft(ExpandedDraft expanded) async {
    final draft = expanded.draft
      ..name = _nameController.text.trim()
      ..description = _description.trim()
      ..quantity = _quantityController.text.trim()
      ..barcode = _barcodeText
      ..categoryId = _selectedCategoryId
      ..storeIds = {..._selectedStoreIds}
      ..labelIds = {..._selectedLabelIds}
      ..lifecycle = _lifecycle
      ..recurrence = _recurrence
      ..stock = _stock
      ..price = _prices
      ..customFields = List.of(_customFields)
      ..remoteImage = _pickedRemote;
    final picked = _pickedImage;
    if (picked != draft.imageFile) {
      draft
        ..imageFile = picked
        ..imageBytes = picked == null ? null : await picked.readAsBytes();
    }
    if (picked == null && _pickedRemote == null) draft.clearImage();
    if (mounted) Navigator.of(context).pop(true);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _quantityController.dispose();
    _barcodeController.dispose();
    _nameFocus.dispose();
    _descFocus.dispose();
    _qtyFocus.dispose();
    _barcodeFocus.dispose();
    super.dispose();
  }

  void _setLifecycle(ItemLifecycle next) {
    if (next == _lifecycle) return;
    setState(() => _lifecycle = next);
  }

  void _stepQty(int dir) {
    final next = stepQuantity(_quantityController.text, dir);
    _quantityController.value = TextEditingValue(
      text: next,
      selection: TextSelection.collapsed(offset: next.length),
    );
  }

  Future<void> _save() async {
    final name = _nameController.text.trim();
    if (name.isEmpty) return;
    if (widget.expanded case final expanded?) return _saveToDraft(expanded);

    setState(() => _saving = true);
    try {
      // Lifecycle is the source of truth: only "recurring" carries an rrule
      // and only "one-time" sets deleteOnDone. Switching out of recurring
      // clears the schedule on save even if the inline panel still held one.
      final isRecurring = _lifecycle == ItemLifecycle.recurring;
      final isOnce = _lifecycle == ItemLifecycle.once;
      final effectiveRrule = isRecurring ? _recurrence.toRrule() : '';
      final effectiveRepeatFromCompletion =
          isRecurring && _recurrence.repeatFromCompletion;
      final stock = _stock;
      final inventory = stock != null && !stock.template;
      String? stockText(String? value, {required bool editing}) {
        final trimmed = value?.trim() ?? '';
        if (trimmed.isNotEmpty) return trimmed;
        return editing ? '' : null;
      }

      final quantity = inventory
          ? (stock.quantity?.trim() ?? '')
          : _quantityController.text.trim();
      ListItem savedItem;
      if (_isEditing) {
        final item = widget.item!;
        final expiry = stock?.expiryPatch(item);
        savedItem = await widget.controller.updateItem(
          item,
          name: name,
          description: _description.trim(),
          quantity: quantity,
          categoryId: _selectedCategoryId,
          clearCategory: _selectedCategoryId == null && item.categoryId != null,
          // null leaves stores unchanged; [] clears them. Only send when the
          // stores feature exists.
          storeIds: _storesEnabled ? _selectedStoreIds.toList() : null,
          // Labels mirror stores: null leaves them unchanged, [] clears.
          labelIds: _labelsEnabled ? _selectedLabelIds.toList() : null,
          rrule: effectiveRrule,
          repeatFromCompletion: effectiveRepeatFromCompletion,
          deleteOnDone: isOnce,
          // Sent only when changed; "" removes the barcode, as null would
          // leave it.
          barcode: _barcodeText == _trimmedOrNull(item.barcode)
              ? null
              : _barcodeText ?? '',
          // Always send the full price set on edit (an empty list clears).
          // Omitted entirely when the server lacks the capability.
          prices: _priceEnabled ? _prices.toItemPrices() : null,
          // Full value set on edit (empty clears); omitted without the feature.
          customFields: _customFieldsEnabled ? _customFields : null,
          stockMode: stock?.mode,
          stockLevel: inventory && stock.isLevel ? stock.level : null,
          target: stock == null ? null : stockText(stock.target, editing: true),
          reorderPoint: stock == null
              ? null
              : stockText(stock.reorderPoint, editing: true),
          expiresAt: expiry?.expiresAt,
          shelfLifeDays: expiry?.shelfLifeDays,
        );
      } else {
        final expiry = stock?.expiryPatch(null);
        savedItem = await widget.controller.addItem(
          name: name,
          description: _description.trim(),
          quantity: quantity,
          categoryId: _selectedCategoryId,
          storeIds: _storesEnabled && _selectedStoreIds.isNotEmpty
              ? _selectedStoreIds.toList()
              : null,
          labelIds: _labelsEnabled && _selectedLabelIds.isNotEmpty
              ? _selectedLabelIds.toList()
              : null,
          rrule: isRecurring ? effectiveRrule : null,
          repeatFromCompletion: effectiveRepeatFromCompletion,
          deleteOnDone: isOnce,
          barcode: _barcodeText,
          prices: _priceEnabled && _prices.hasAnyPrice
              ? _prices.toItemPrices()
              : null,
          customFields: _customFieldsEnabled && _customFields.isNotEmpty
              ? _customFields
              : null,
          stockMode: stock?.mode,
          stockLevel: inventory && stock.isLevel ? stock.level : null,
          target: stockText(stock?.target, editing: false),
          reorderPoint: stockText(stock?.reorderPoint, editing: false),
          expiresAt: expiry?.expiresAt,
          shelfLifeDays: expiry?.shelfLifeDays,
        );
        // Mirror the compose bar: a list that follows the last item added
        // starts the next one the way this item was made.
        final defaults = _itemDefaults;
        final listId = _effectiveListId;
        if (defaults != null && listId != null) {
          widget.controller.updateItemDefaults(
            listId,
            rememberPatch(
              defaults,
              recurrence: RecurrenceDefaultValue(
                kind: _lifecycle.recurrenceKind,
                rrule: isRecurring ? effectiveRrule : null,
                repeatFromCompletion: effectiveRepeatFromCompletion,
              ),
              categoryId: _selectedCategoryId,
              storeIds: _selectedStoreIds,
              labelIds: _selectedLabelIds,
              customFieldValues: _customFields,
              fieldDefs: widget.controller.customFieldDefs,
              stockMode: _stock?.template == false ? _stock?.mode : null,
            ),
          );
        } else {
          await widget.controller.setListRecurrenceDefault(
            kind: _lifecycle.recurrenceKind,
            rrule: isRecurring ? effectiveRrule : null,
            repeatFromCompletion: effectiveRepeatFromCompletion,
          );
        }
      }
      // Remember the currency only when the saved item actually has a price.
      if (_priceEnabled && _prices.hasAnyPrice) {
        final currency = _prices.rememberCurrency;
        if (currency != null) await widget.controller.setLastCurrency(currency);
      }

      final remote = _pickedRemote;
      if (_removeExistingImage && _pickedImage == null && remote == null) {
        await widget.controller.deleteItemImage(savedItem);
      }
      if (remote != null) {
        await widget.controller.attachItemImageFromFile(savedItem, remote);
      }
      if (_pickedImage != null) {
        final bytes = await _pickedImage!.readAsBytes();
        final mime =
            lookupMimeType(_pickedImage!.name) ?? 'application/octet-stream';
        await widget.controller.uploadItemImage(
          savedItem,
          bytes: bytes,
          fileName: _pickedImage!.name,
          mimeType: mime,
        );
      }

      if (mounted) Navigator.of(context).pop(true);
    } catch (_) {
      if (mounted) {
        showAppToast(
          message: m.checklists.itemForm.saveFailed,
          kind: ToastKind.error,
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _confirmDelete() async {
    final item = widget.item;
    if (item == null) return;
    final f = m.checklists.itemForm;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(f.deleteConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(m.common.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(ctx).colorScheme.error,
              foregroundColor: Theme.of(ctx).colorScheme.onError,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(m.common.delete),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    setState(() => _deleting = true);
    try {
      await widget.controller.deleteItem(item);
      if (mounted) Navigator.of(context).pop(true);
    } catch (_) {
      if (mounted) {
        showAppToast(message: f.deleteFailed, kind: ToastKind.error);
      }
    } finally {
      if (mounted) setState(() => _deleting = false);
    }
  }

  models.Category? get _selectedCategory {
    final id = _selectedCategoryId;
    if (id == null) return null;
    // Resolve against the full set, not the scoped list, so an already-assigned
    // category still renders even if it falls outside the current scope.
    return widget.controller.categories[id];
  }

  Color? _parseColor(String hex) {
    if (hex.isEmpty) return null;
    hex = hex.replaceFirst('#', '');
    if (hex.length == 6) hex = 'FF$hex';
    final value = int.tryParse(hex, radix: 16);
    return value != null ? Color(value) : null;
  }

  String _typeSummary() {
    final t = m.checklists.itemTypes;
    final f = m.checklists.itemForm;
    switch (_lifecycle) {
      case ItemLifecycle.staple:
        return f.typeStaple;
      case ItemLifecycle.once:
        return f.typeOnce;
      case ItemLifecycle.recurring:
        final rrule = _recurrence.toRrule();
        if (rrule.isEmpty) return t.recurring;
        return '${f.typeRecurring} · ${formatRrule(rrule)}';
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final f = m.checklists.itemForm;

    return Scaffold(
      backgroundColor: cs.surface,
      appBar: AppBar(
        // Opened as a dialog, the form closes rather than going back, since
        // a Back chevron would read as navigating away from a page that
        // isn't there.
        leading: presentedAsDialog(context)
            ? IconButton(
                icon: const Icon(Icons.close),
                tooltip: m.common.cancel,
                onPressed: () => Navigator.of(context).maybePop(),
              )
            : null,
        title: Text(_isEditing ? f.editTitle : f.addTitle),
        actions: [
          if (_templateUpdates.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.published_with_changes),
              tooltip: m.templates.updateTemplate,
              onPressed: _saving || _deleting ? null : _openUpdateTemplate,
            ),
          if (_isEditing)
            Padding(
              padding: const EdgeInsetsDirectional.only(end: 12),
              child: DeleteIconButton(
                onTap: _deleting ? null : _confirmDelete,
                busy: _deleting,
              ),
            ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
              children: [
                HeaderPreview(
                  name: _nameController.text.trim().isEmpty
                      ? f.untitledItem
                      : _nameController.text.trim(),
                  category: _selectedCategory,
                  parseColor: _parseColor,
                  typeSummary: _typeSummary(),
                ),
                const SizedBox(height: 16),
                LabeledField(
                  label: f.name,
                  focused: _focusedField == 'name',
                  child: TextField(
                    controller: _nameController,
                    focusNode: _nameFocus,
                    autofocus: !_isEditing,
                    textCapitalization: TextCapitalization.sentences,
                    textDirection: _nameDir,
                    textInputAction: TextInputAction.next,
                    onChanged: (_) => setState(() {}),
                    decoration: const InputDecoration(
                      isCollapsed: true,
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.zero,
                    ),
                    style: const TextStyle(
                      fontSize: 16.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                if (_showing(_Detail.description)) ...[
                  const SizedBox(height: 11),
                  LabeledField(
                    label: f.description,
                    focused: _focusedField == 'desc',
                    child: MarkdownEditor(
                      initialValue: _description,
                      onChanged: (md) => _description = md,
                      focusNode: _descFocus,
                      placeholder: f.descHint,
                      minHeight: 60,
                      maxHeight: 200,
                    ),
                  ),
                ],
                const SizedBox(height: 11),
                if (_stock == null || _stock!.template)
                  QuantityField(
                    controller: _quantityController,
                    focusNode: _qtyFocus,
                    focused: _focusedField == 'qty',
                    onMinus: () => _stepQty(-1),
                    onPlus: () => _stepQty(1),
                  ),
                if (_stock != null) ...[
                  if (_stock!.template) const SizedBox(height: 11),
                  StockCard(
                    draft: _stock!,
                    leadDays: _effectiveListId == null
                        ? defaultExpiryLeadDays
                        : widget.controller.expiryLeadDaysFor(
                            _effectiveListId!,
                          ),
                    onChanged: () => setState(() {}),
                  ),
                  if (_showing(_Detail.expiry)) ...[
                    const SizedBox(height: 11),
                    ExpiryCard(
                      draft: _stock!,
                      onChanged: () => setState(() {}),
                    ),
                  ],
                  if (_isEditing &&
                      !_stock!.template &&
                      widget.item!.id > 0) ...[
                    const SizedBox(height: 11),
                    _ShoppingListCard(
                      controller: widget.controller,
                      item: widget.item!,
                    ),
                  ],
                ],
                const SizedBox(height: 16),
                if (_showing(_Detail.price)) ...[
                  SectionLabel(text: m.checklists.price.label),
                  const SizedBox(height: 10),
                  ItemPricesEditor(
                    draft: _prices,
                    stores: _storesEnabled ? _stores : const [],
                    perStoreEnabled: ServerFeature.itemPricePerStore,
                    onChanged: () => setState(() {}),
                  ),
                  const SizedBox(height: 16),
                ],
                SectionLabel(text: f.category),
                const SizedBox(height: 8),
                CategoryDropdownRow(
                  category: _selectedCategory,
                  parseColor: _parseColor,
                  open: _catPickerOpen,
                  onTap: () => setState(() => _catPickerOpen = !_catPickerOpen),
                ),
                if (_catPickerOpen) ...[
                  const SizedBox(height: 11),
                  CategoryPickerPanel(
                    categories: _categories,
                    selectedId: _selectedCategoryId,
                    onSelect: (id) {
                      setState(() {
                        _selectedCategoryId = id;
                        _catPickerOpen = false;
                      });
                    },
                    onCreateRequest: _openCreateCategory,
                  ),
                ],
                if (_showing(_Detail.stores)) ...[
                  const SizedBox(height: 16),
                  SectionLabel(text: f.stores),
                  const SizedBox(height: 8),
                  StoreDropdownRow(
                    stores: _selectedStores,
                    parseColor: _parseColor,
                    open: _storePickerOpen,
                    onTap: () =>
                        setState(() => _storePickerOpen = !_storePickerOpen),
                  ),
                  if (_storePickerOpen) ...[
                    const SizedBox(height: 11),
                    StorePickerPanel(
                      stores: _stores,
                      selectedIds: _selectedStoreIds,
                      onToggle: (id) => setState(() {
                        if (!_selectedStoreIds.remove(id)) {
                          _selectedStoreIds.add(id);
                        }
                      }),
                      onCreateRequest: _openCreateStore,
                    ),
                  ],
                ],
                if (_labelsEnabled) ...[
                  const SizedBox(height: 16),
                  SectionLabel(text: f.labels),
                  const SizedBox(height: 8),
                  LabelDropdownRow(
                    labels: _selectedLabels,
                    parseColor: _parseColor,
                    open: _labelPickerOpen,
                    onTap: () =>
                        setState(() => _labelPickerOpen = !_labelPickerOpen),
                  ),
                  if (_labelPickerOpen) ...[
                    const SizedBox(height: 11),
                    LabelPickerPanel(
                      labels: _labels,
                      selectedIds: _selectedLabelIds,
                      onToggle: (id) => setState(() {
                        if (!_selectedLabelIds.remove(id)) {
                          _selectedLabelIds.add(id);
                        }
                      }),
                      onCreateRequest: _openCreateLabel,
                    ),
                  ],
                ],
                if (_showing(_Detail.customFields)) ...[
                  const SizedBox(height: 16),
                  SectionLabel(text: m.customFields.manageTitle),
                  const SizedBox(height: 10),
                  ItemCustomFieldsEditor(
                    // Rebuilt when a field is added, seeded from the values
                    // so far.
                    key: ValueKey(Object.hashAllUnordered(_shownFieldIds)),
                    houseId: widget.controller.houseId,
                    listId: _effectiveListId,
                    initial: _customFields,
                    onlyFieldIds: _shownFieldIds,
                    // The editor reports only the fields it shows; the rest
                    // keep what they hold.
                    onChanged: (values) => _customFields = [
                      ...values,
                      for (final value in _customFields)
                        if (!_shownFieldIds.contains(value.fieldId)) value,
                    ],
                  ),
                ],
                if (_showing(_Detail.type)) ...[
                  const SizedBox(height: 16),
                  SectionLabel(text: m.checklists.itemTypes.label),
                  const SizedBox(height: 10),
                  LifecyclePicker(value: _lifecycle, onChanged: _setLifecycle),
                  if (_lifecycle == ItemLifecycle.recurring) ...[
                    const SizedBox(height: 8),
                    RecurrenceInline(
                      state: _recurrence,
                      onChanged: () => setState(() {}),
                    ),
                  ],
                ],
                if (_showing(_Detail.image)) ...[
                  const SizedBox(height: 16),
                  SectionLabel(text: f.image),
                  const SizedBox(height: 10),
                  _buildImageSection(theme),
                ],
                if (_showing(_Detail.barcode)) ...[
                  const SizedBox(height: 16),
                  LabeledField(
                    label: f.barcode,
                    focused: _focusedField == 'barcode',
                    child: TextField(
                      controller: _barcodeController,
                      focusNode: _barcodeFocus,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      // Digits read left to right in every locale.
                      textDirection: TextDirection.ltr,
                      autocorrect: false,
                      enableSuggestions: false,
                      decoration: InputDecoration(
                        isCollapsed: true,
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.zero,
                        hintText: f.barcodeHint,
                      ),
                      style: const TextStyle(
                        fontFamily: 'monospace',
                        fontFamilyFallback: ['Menlo', 'Courier New'],
                        fontSize: 16,
                        letterSpacing: 0.6,
                      ),
                    ),
                  ),
                ],
                _addDetails(),
                const SizedBox(height: 8),
              ],
            ),
          ),
          DockedSaveBar(
            onCancel: _saving
                ? null
                : () => Navigator.of(context).maybePop(false),
            onSave: _saving ? null : _save,
            saving: _saving,
            label: _isEditing ? f.save : f.addTitle,
          ),
        ],
      ),
    );
  }

  Future<void> _openCreateCategory() async {
    final created = await Navigator.of(context).push<models.Category>(
      itemModalRoute(
        context,
        CategoryFormView(
          houseId: widget.controller.houseId,
          defaultListId: _effectiveListId,
        ),
      ),
    );
    if (created == null || !mounted) return;
    widget.controller.categories[created.id] = created;
    setState(() {
      _selectedCategoryId = created.id;
      _catPickerOpen = false;
    });
  }

  Future<void> _openCreateStore() async {
    final created = await openCatalogForm<models.Store>(
      context,
      StoreFormView(houseId: widget.controller.houseId),
    );
    if (created == null || !mounted) return;
    widget.controller.stores[created.id] = created;
    setState(() => _selectedStoreIds.add(created.id));
  }

  Future<void> _openCreateLabel() async {
    final created = await openCatalogForm<models.Label>(
      context,
      LabelFormView(
        houseId: widget.controller.houseId,
        defaultListId: _effectiveListId,
      ),
    );
    if (created == null || !mounted) return;
    widget.controller.labels[created.id] = created;
    setState(() => _selectedLabelIds.add(created.id));
  }

  Widget _buildImageSection(ThemeData theme) {
    final remote = _pickedRemote;
    if (remote != null) {
      return ImagePreviewTile(
        image: nextcloudPickImage(remote),
        onRemove: () => setState(() {
          _pickedRemote = null;
          if (!_isEditing) _removeExistingImage = false;
        }),
        onReplace: _replaceImage,
      );
    }

    if (_pickedImage != null) {
      return ImagePreviewTile(
        image: AvifAwareFileImage(File(_pickedImage!.path)),
        onRemove: () => setState(() {
          _pickedImage = null;
          if (!_isEditing) _removeExistingImage = false;
        }),
        onReplace: _replaceImage,
      );
    }

    if (_hasExistingImage) {
      final queued = _queuedImage;
      final ImageProvider image;
      if (queued != null) {
        image = AvifAwareFileImage(queued);
      } else {
        final uri = ChecklistService.instance.itemImagePreviewUri(
          widget.controller.houseId,
          widget.item!.imageFileId!,
          widget.item!.imageUploadedBy ?? '',
          size: 256,
        );
        final headers =
            AuthService.instance.credentials?.basicAuthHeaders ?? {};
        image = AvifAwareNetworkImage(uri.toString(), headers: headers);
      }
      return ImagePreviewTile(
        image: image,
        onRemove: () => setState(() {
          _removeExistingImage = true;
        }),
        onReplace: _replaceImage,
      );
    }

    return AddImageButtons(
      onChooseImage: () => _pickImage(ImageSource.gallery),
      onTakePhoto: _cameraSupported
          ? () => _pickImage(ImageSource.camera)
          : null,
      onFromNextcloud: ServerFeature.imagesFromFiles
          ? _pickFromNextcloud
          : null,
    );
  }

  Future<void> _replaceImage(BuildContext anchor) async {
    final source = await chooseImageSource(
      anchor,
      cameraSupported: _cameraSupported,
    );
    switch (source) {
      case ImagePickSource.camera:
        await _pickImage(ImageSource.camera);
      case ImagePickSource.device:
        await _pickImage(ImageSource.gallery);
      case ImagePickSource.nextcloud:
        await _pickFromNextcloud();
      case null:
        break;
    }
  }

  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final file = await picker.pickImage(source: source);
    if (file != null) {
      setState(() {
        _pickedImage = file;
        _pickedRemote = null;
        _removeExistingImage = true;
      });
    }
  }

  Future<void> _pickFromNextcloud() async {
    final pick = await pickNextcloudImage(context);
    if (pick == null || !mounted) return;
    setState(() {
      _pickedRemote = pick;
      _pickedImage = null;
      _removeExistingImage = true;
    });
  }
}

/// The Shopping list card of an inventory item being edited. Its controls act
/// at once rather than on save, so it follows the item as the list holds it.
class _ShoppingListCard extends StatelessWidget {
  const _ShoppingListCard({required this.controller, required this.item});

  final ChecklistsController controller;
  final ListItem item;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final live =
            controller.items.where((i) => i.id == item.id).firstOrNull ?? item;
        return StockLinkCard(
          item: live,
          restockChecklistName: controller
              .restockChecklistOf(live.listId)
              ?.name,
          actions: stockLinkActionsFor(context, controller, live),
        );
      },
    );
  }
}
