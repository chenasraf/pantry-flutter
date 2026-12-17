import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:fuzzywuzzy/fuzzywuzzy.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mime/mime.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/category.dart' as models;
import 'package:pantry_core/models/store.dart' as models;
import 'package:pantry_core/models/label.dart' as models;
import 'package:pantry_core/models/checklist.dart';
import 'package:pantry_core/models/custom_field.dart';
import 'package:pantry_core/models/item_defaults.dart';
import 'package:pantry_core/models/item_start_values.dart';
import 'package:pantry_core/models/list_template.dart';
import 'package:pantry_core/models/suggestion_rejected.dart';
import 'package:pantry_core/services/prefs_service.dart';
import 'package:pantry_core/services/server_version_service.dart';
import 'package:pantry/services/barcode_service.dart';
import 'package:pantry_core/utils/name_key.dart';
import 'package:pantry_core/utils/platform_info.dart';
import 'package:pantry_core/utils/quantity.dart';
import 'package:pantry/theme/app_theme.dart';
import 'package:pantry/utils/app_toast.dart';
import 'package:pantry/utils/apple_host_info.dart';
import 'package:pantry/views/checklists/barcode_scan_view.dart';
import 'package:pantry/views/custom_fields/item_custom_fields_editor.dart';
import 'package:pantry/views/notes/nextcloud_file_picker.dart';
import 'package:pantry/views/onboarding/app_tour.dart';
import 'package:pantry/widgets/bottom_edge_switcher.dart';
import 'package:pantry_core/models/item_lifecycle.dart';
import 'package:pantry_core/models/list_kind.dart';
import 'package:pantry_core/models/list_recurrence.dart';
import 'package:pantry_core/utils/stock_rules.dart';
import 'item_compose_chips.dart';
import 'item_compose_trays.dart';
import 'item_draft.dart';
import 'item_guess.dart';
import 'item_form_image.dart';
import 'price_input.dart';
import 'stock_cards.dart';

export 'item_draft.dart' show ComposeSubmission;

class ItemComposeBar extends StatefulWidget {
  final String listName;

  /// House the item is added to, for loading custom-field definitions.
  final int houseId;

  /// The concrete list an item lands in when not in All-lists mode; `null` in
  /// All-lists mode (the target is chosen via [selectedTargetListId]). Governs
  /// which list-scoped custom fields apply.
  final int? listId;

  /// The recurrence new items start with, resolved from the target list's
  /// default. [ListRecurrenceDefault.neutral] in All-lists mode, where no
  /// single list owns the item.
  final ListRecurrenceDefault recurrenceDefault;

  /// Reports the recurrence a submitted item used, so a list that follows the
  /// last item added starts the next one the same way. Only fired while
  /// [ListRecurrenceDefault.remembers] is set.
  final void Function({
    required ListRecurrenceKind kind,
    String? rrule,
    required bool repeatFromCompletion,
  })?
  onRecurrenceUsed;

  /// The target list's item defaults, when the server manages them. Replaces
  /// [recurrenceDefault]: every chip a list can pre-fill starts from these.
  final ItemDefaults? itemDefaults;

  /// Reports what list [listId] should remember after an add: the keys in
  /// "remember" mode whose value the item changed. Never fired with an empty
  /// patch.
  final void Function(int listId, ItemDefaultsPatch patch)? onItemDefaultsUsed;

  /// Opens list [listId]'s item defaults from the end of the chip row.
  final ValueChanged<int>? onEditItemDefaults;
  final List<models.Category> categories;

  /// Stores offered in the store tray. Empty (and the store chip hidden) when
  /// the server lacks the `stores` capability.
  final List<models.Store> stores;

  /// Labels offered in the label tray. Empty (and the label chip hidden) when
  /// the server lacks the `labels` capability.
  final List<models.Label> labels;

  /// Custom-field definitions for the house; empty (and the chip hidden) when
  /// the server lacks `custom-fields`. Drives the custom-fields tray and the
  /// default seeding.
  final List<FieldDefinition> customFieldDefs;
  final Future<bool> Function(ComposeSubmission submission) onSubmit;

  /// Opens the full item form on the draft, resolving to whether it was
  /// saved. Null hides the expand button.
  final Future<bool> Function(ExpandedDraft draft)? onExpand;
  final bool initiallyFocused;
  final bool dimmedListBackground;

  /// Whether the server advertises `item-price`. Hides the price chip + tray
  /// entirely when false.
  final bool priceEnabled;

  /// Whether the server advertises `item-price-per-store`. When false the price
  /// tray shows only the single store-less price (legacy single-price UI).
  final bool perStorePriceEnabled;

  /// House's last-used currency, preselected when the price tray first opens.
  final String lastCurrency;

  /// Fires whenever the bar becomes active (chip row + trays visible) or
  /// returns to its resting state. Lets the parent reclaim vertical space —
  /// e.g. hide the progress hero + filter row while composing so the trays
  /// can grow taller.
  final ValueChanged<bool>? onActiveChanged;

  /// Optional hook for the "+ New" chip in the category tray. The callback
  /// should drive the create-category UI (e.g. open the dialog), refresh the
  /// parent's categories list, and return the new Category — which compose
  /// bar then auto-selects on the current draft.
  final Future<models.Category?> Function()? onRequestCreateCategory;

  /// Optional hook for the "+ New" chip in the store tray. Mirrors
  /// [onRequestCreateCategory]: drive the create-store UI, refresh the parent's
  /// store list, and return the new Store — compose bar then selects it.
  final Future<models.Store?> Function()? onRequestCreateStore;

  /// Optional hook for the "+ New" chip in the label tray. Mirrors
  /// [onRequestCreateStore]: drive the create-label UI, refresh the parent's
  /// label list, and return the new Label — compose bar then selects it.
  final Future<models.Label?> Function()? onRequestCreateLabel;

  /// When non-null, switches the bar into All-lists mode: the user must pick
  /// which list the new item lands in before submit. The selected target
  /// survives between submissions so rapid same-list adds are one-tap.
  ///
  /// Pass the real (non-meta) lists; the picker filters out the synthetic
  /// "All lists" entry automatically.
  final List<ChecklistList>? targetLists;

  /// Pre-selected target list id in All-lists mode. The host owns this so the
  /// last-used target persists across rebuilds. Required when [targetLists]
  /// is provided.
  final int? selectedTargetListId;

  /// Notifies the host when the user picks a different target list, so the
  /// host can persist it and feed it back via [selectedTargetListId].
  final ValueChanged<int>? onTargetListChanged;

  /// Existing items on the current target list. While composing a single item,
  /// the bar fuzzy-matches the typed name against these and offers matches so
  /// the user can reuse one instead of creating a duplicate.
  /// Empty disables the suggestions UI.
  final List<ListItem> reuseCandidates;

  /// Builds a read-only suggestion tile for [item]. Provided by the host so the
  /// tile resolves categories/stores through the controller; tapping the tile
  /// runs [onTap]. [fromTemplates] names the templates a template row comes
  /// from, and is null on the list's own items.
  final Widget Function(
    ListItem item,
    VoidCallback onTap,
    List<String>? fromTemplates,
  )?
  buildReuseSuggestion;

  /// Runs the host's confirm-then-reuse flow for a tapped suggestion. Returns
  /// true when the item was reused, so the bar clears its input afterwards.
  final Future<bool> Function(ListItem item)? onReuseExisting;

  /// Archived items on the current target list, folded into the same fuzzy
  /// reuse pool as [reuseCandidates] (each carries a non-null `archivedAt`).
  /// The host keeps this live; the bar signals when to populate it via
  /// [onArchivedSearchStarted]. Empty when archived suggestions are disabled.
  final List<ListItem> archivedReuseCandidates;

  /// Called the first time the user searches a resolved target list, so the
  /// host can lazily load that list's archived items (fed back through
  /// [archivedReuseCandidates]). Null disables archived suggestions.
  final ValueChanged<int>? onArchivedSearchStarted;

  /// Items of the templates attached to the current target list, offered after
  /// the list's own matches. The host keeps this live, loading it when
  /// [onTemplateSearchStarted] fires.
  final List<TemplateSuggestion> templateSuggestions;

  /// Called whenever the user searches a resolved target list, so the host can
  /// lazily load its template suggestions. Null disables them.
  final ValueChanged<int>? onTemplateSearchStarted;

  /// Draws a picked template row onto the target list. Returns true when the
  /// item landed, so the bar clears its input afterwards.
  final Future<bool> Function(ListItem templateItem, int targetListId)?
  onPickTemplateItem;

  /// Mirrors the bar for a host that anchors it to the top of the list: the
  /// input sits above the chip row and trays, which grow downward, and the
  /// separating border moves to the bottom edge.
  final bool onTop;

  /// Whether items here recur. Inventory items don't, so their bar has no
  /// recurrence chip.
  final bool recurrenceEnabled;

  /// An inventory or template: the bar adds Stock and Expiry chips. Null on
  /// checklists.
  final ListKind? stockKind;

  /// The expiry warning of the inventory the bar adds to.
  final int expiryLeadDays;

  const ItemComposeBar({
    super.key,
    required this.listName,
    required this.houseId,
    this.listId,
    this.recurrenceEnabled = true,
    this.stockKind,
    this.expiryLeadDays = defaultExpiryLeadDays,
    this.recurrenceDefault = ListRecurrenceDefault.neutral,
    this.onRecurrenceUsed,
    this.itemDefaults,
    this.onItemDefaultsUsed,
    this.onEditItemDefaults,
    required this.categories,
    this.stores = const [],
    this.labels = const [],
    this.customFieldDefs = const [],
    required this.onSubmit,
    this.onExpand,
    this.initiallyFocused = false,
    this.dimmedListBackground = false,
    this.priceEnabled = false,
    this.perStorePriceEnabled = false,
    this.lastCurrency = 'USD',
    this.onActiveChanged,
    this.onRequestCreateCategory,
    this.onRequestCreateStore,
    this.onRequestCreateLabel,
    this.targetLists,
    this.selectedTargetListId,
    this.onTargetListChanged,
    this.reuseCandidates = const [],
    this.buildReuseSuggestion,
    this.onReuseExisting,
    this.archivedReuseCandidates = const [],
    this.onArchivedSearchStarted,
    this.templateSuggestions = const [],
    this.onTemplateSearchStarted,
    this.onPickTemplateItem,
    this.onTop = false,
  });

  bool get _allListsMode => targetLists != null;

  @override
  State<ItemComposeBar> createState() => ItemComposeBarState();
}

enum Tray {
  targetList,
  category,
  store,
  label,
  quantity,
  stock,
  expiry,
  price,
  customFields,
  description,
  type,
  image,
}

class ItemComposeBarState extends State<ItemComposeBar> {
  late final ItemDraft _draft = ItemDraft()
    ..stock = _stockDraftFor(widget.stockKind)
    ..start(_startValues)
    ..price = PricesDraft.empty(widget.lastCurrency);
  static StockDraft? _stockDraftFor(ListKind? kind) => kind == null
      ? null
      : StockDraft.forItem(null, template: kind == ListKind.template);

  final _nameCtrl = TextEditingController();
  final _qtyCtrl = TextEditingController();
  final _focusNode = FocusNode();
  bool _active = false;
  Tray? _openTray;
  bool _submitting = false;
  bool _multiple = false;
  bool _cameraSupported = !PlatformInfo.isDesktop;

  /// True once the user touches the custom-fields tray. Until then the item
  /// falls back to the fields' default seeds, recomputed from the live target.
  bool _customFieldsEdited = false;

  /// Guesses dropped for the single item being typed, and for each line in
  /// multiple mode.
  final _drops = ItemGuessDrops();
  final Map<String, ItemGuessDrops> _lineDrops = {};

  /// Set once the user sets the quantity or category themselves, after which
  /// no guess replaces what they chose — even an empty choice.
  bool _quantityChosen = false;
  bool _categoryChosen = false;

  /// The list the item will land in: the picked target in All-lists mode, else
  /// the bar's concrete list. Governs which list-scoped fields apply.
  int? get _targetListId =>
      widget._allListsMode ? widget.selectedTargetListId : widget.listId;

  /// Custom fields applicable to the current target (house-wide ∪ the list).
  List<FieldDefinition> get _applicableCustomFields => [
    for (final f in widget.customFieldDefs)
      if (f.listId == null || f.listId == _targetListId) f,
  ];

  /// The values to carry: the user's edits once they've touched the tray,
  /// otherwise the defaults seeded for the target.
  List<FieldValue> get _effectiveCustomFields => _customFieldsEdited
      ? _draft.customFields
      : _startValues.customFieldValues;

  /// What a new item on the target starts with: the list's item defaults, or
  /// without them just its recurrence default and each field's own default.
  ItemStartValues get _startValues => _startValuesFor(widget.itemDefaults);

  ItemStartValues _startValuesFor(ItemDefaults? defaults) {
    if (defaults != null) {
      return ItemStartValues.resolve(
        defaults,
        widget.customFieldDefs,
        _targetListId,
      );
    }
    final recurrence = widget.recurrenceDefault;
    return ItemStartValues(
      recurrence: RecurrenceDefaultValue(
        kind: recurrence.kind,
        rrule: recurrence.effectiveRrule,
        repeatFromCompletion: recurrence.repeatFromCompletion,
      ),
      customFieldValues: seedFieldValues(widget.customFieldDefs, _targetListId),
    );
  }

  /// Put the draft back on [start], keeping the quantity field in step.
  void _resetDraft(ItemStartValues start) {
    _draft.reset(start);
    _qtyCtrl.text = _draft.quantity;
    _drops.clear();
    _lineDrops.clear();
    _quantityChosen = false;
    _categoryChosen = false;
  }

  bool get _inventory => _draft.stock != null && !_draft.stock!.template;

  /// The quantity the draft carries of its own: picked, or a list default.
  String get _draftQuantity =>
      (_inventory ? _draft.stock!.quantity ?? '' : _draft.quantity).trim();

  ItemGuess _guessFor(String text, ItemGuessDrops drops) => ItemGuess.of(
    text,
    houseId: widget.houseId,
    listId: _targetListId,
    usableCategoryIds: [for (final c in widget.categories) c.id],
    templateQuantities: _templateQuantities,
    drops: drops,
  );

  /// The amount of each template item the target list suggests, by name key;
  /// the first suggestion of a name is the one its templates rank highest.
  /// Only checklists take it: an inventory's amount is how much is on hand,
  /// which a template never knows.
  Map<String, String> get _templateQuantities {
    if (widget.stockKind != null) return const {};
    final quantities = <String, String>{};
    for (final s in widget.templateSuggestions) {
      final amount = s.item.quantity?.trim() ?? '';
      if (amount.isNotEmpty) {
        quantities.putIfAbsent(nameKey(s.item.name), () => amount);
      }
    }
    return quantities;
  }

  /// The quantity [guess] puts on the item, or null when the draft's own
  /// stands. A quantity typed into the name beats a list default but not one
  /// the user set; a remembered one only fills a draft that has none. On an
  /// inventory, anything already on hand stands.
  String? _quantityGuess(ItemGuess guess, {required bool lineTyped}) {
    final quantity = guess.quantity;
    if (quantity == null) return null;
    if (_inventory) return _draftQuantity.isEmpty ? quantity : null;
    if (guess.quantityRemembered) {
      return _draftQuantity.isEmpty && !_quantityChosen ? quantity : null;
    }
    // A line of a batch carries its own amount, which beats the one shared
    // by every line.
    return lineTyped || !_quantityChosen ? quantity : null;
  }

  int? _categoryGuess(ItemGuess guess) =>
      _draft.categoryId == null && !_categoryChosen ? guess.categoryId : null;

  /// Picking a category other than the one guessed tells the memory the guess
  /// was wrong.
  void _chooseCategory(int? id, int? guessed) {
    if (guessed != null && id != guessed) _drops.categoryId = guessed;
    _categoryChosen = true;
    _draft.categoryId = id;
  }

  @override
  void initState() {
    super.initState();
    _qtyCtrl.text = _draft.quantity;
    if (widget.initiallyFocused) {
      _active = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _focusNode.requestFocus();
        widget.onActiveChanged?.call(true);
      });
    }
    _focusNode.addListener(() {
      if (_focusNode.hasFocus && !_active) {
        _activate();
      }
    });
    _nameCtrl.addListener(_onNameChanged);
    if (_cameraSupported) {
      isiOSAppOnMac().then((onMac) {
        if (!mounted || !onMac) return;
        setState(() => _cameraSupported = false);
      });
    }
  }

  @override
  void didUpdateWidget(ItemComposeBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Switching the target list changes which fields apply, so drop any
    // in-progress custom-field edits and fall back to the new list's defaults.
    final targetChanged =
        oldWidget.listId != widget.listId ||
        oldWidget.selectedTargetListId != widget.selectedTargetListId;
    if (targetChanged) {
      _customFieldsEdited = false;
      _draft.customFields = const [];
    }
    // The bar keeps its state across list switches, and the server version
    // that gates stock can resolve after it mounts, so the list kind can change
    // under it.
    final stockKindChanged = oldWidget.stockKind != widget.stockKind;
    if (stockKindChanged) {
      _draft.stock = _stockDraftFor(widget.stockKind)
        ?..applyStart(_startValues);
      if (_openTray == Tray.quantity ||
          _openTray == Tray.stock ||
          _openTray == Tray.expiry) {
        _openTray = null;
      }
    }
    final defaults = widget.itemDefaults;
    if (defaults != null) {
      // Re-seed only when the target or what an editor configured changes. A
      // remembered value landing — this bar's own write-back coming home —
      // must not clobber chips the user is already setting for the next item.
      final configChanged =
          oldWidget.itemDefaults?.configSignature != defaults.configSignature;
      if (targetChanged || configChanged) {
        _draft.start(_startValues);
        _qtyCtrl.text = _draft.quantity;
      }
      return;
    }
    // The list (and so its recurrence default) can resolve after the bar mounts,
    // or change under it in All-lists mode. A bar at rest re-seeds; one being
    // composed in keeps whatever the user picked.
    if (!_active && !_hasContent) {
      _draft.applyRecurrence(_startValues.recurrence);
    }
  }

  void _onNameChanged() {
    _maybeLoadSuggestions();
    // Rebuild so the bulk-add hint tracks input in multiple mode, the
    // single-mode reuse suggestions re-filter, and guesses follow the text.
    if (_multiple ||
        PrefsService.instance.smartItemInput ||
        widget.reuseCandidates.isNotEmpty ||
        widget.archivedReuseCandidates.isNotEmpty ||
        widget.templateSuggestions.isNotEmpty ||
        widget.onArchivedSearchStarted != null ||
        widget.onTemplateSearchStarted != null) {
      setState(() {});
    }
  }

  /// Ask the host to lazily load the current target list's archived items and
  /// template suggestions the first time the user searches it. Gated to a
  /// resolved target and a non-empty query, so nothing loads on screen open.
  /// In bulk mode only a checklist's templates load, for the amounts they
  /// guess. The host de-dupes the actual fetch.
  void _maybeLoadSuggestions() {
    final listId = _targetListId;
    if (listId == null) return;
    if (_nameCtrl.text.trim().isEmpty) return;
    if (_multiple) {
      if (widget.stockKind == null) {
        widget.onTemplateSearchStarted?.call(listId);
      }
      return;
    }
    widget.onArchivedSearchStarted?.call(listId);
    widget.onTemplateSearchStarted?.call(listId);
  }

  /// Max reuse suggestions surfaced at once — enough to catch the near matches
  /// without turning the compose bar into a full second list.
  static const _maxReuseSuggestions = 6;

  /// Minimum fuzzy score (0–100) a candidate must clear to be offered. Set so
  /// per-word matches ("Organic milk" → "Milk", ~90 via partial ratio) and
  /// light typos survive, while unrelated names are filtered out.
  static const _reuseMatchCutoff = 60;

  /// Minimum fuzzy score (0–100) for a barcode provider's category hint to
  /// prefill one of the house's categories. Higher than [_reuseMatchCutoff] —
  /// a wrong auto-category is more annoying than none, so only match when it's
  /// clearly the same category.
  static const _categoryMatchCutoff = 65;

  /// Single-mode fuzzy matches of the typed name, best-ranked first: the
  /// list's active items, then its archived ones, then its template items,
  /// under one shared limit. A template item the list already has is never
  /// offered over the list's own copy. fuzzywuzzy's weighted ratio blends token
  /// and partial matching, so a longer query ("Organic milk") still matches a
  /// shorter name ("Milk"). Empty in multiple mode, with no query, or when
  /// unwired. [query] is the name the typed text reads as.
  List<_Suggestion> _reuseMatches(String query) {
    if (_multiple || widget.buildReuseSuggestion == null) return const [];
    if (query.isEmpty) return const [];
    final active = widget.reuseCandidates;
    final activeIds = {for (final i in active) i.id};
    final archived = [
      for (final a in widget.archivedReuseCandidates)
        if (!activeIds.contains(a.id)) a,
    ];
    final ownNames = {
      for (final i in [...active, ...archived]) itemNameKey(i.name),
    };
    final templates = widget.onPickTemplateItem == null
        ? const <TemplateSuggestion>[]
        : [
            for (final s in widget.templateSuggestions)
              if (!ownNames.contains(itemNameKey(s.item.name))) s,
          ];

    final rows = <_Suggestion>[];
    void take<T>(
      List<T> candidates,
      ListItem Function(T) itemOf,
      _Suggestion Function(T) toRow,
    ) {
      final room = _maxReuseSuggestions - rows.length;
      if (room <= 0 || candidates.isEmpty) return;
      final results = extractTop<T>(
        query: query,
        choices: candidates,
        getter: (c) => itemOf(c).name,
        limit: room,
        cutoff: _reuseMatchCutoff,
      );
      rows.addAll([for (final r in results) toRow(r.choice)]);
    }

    _Suggestion own(ListItem i) => _Suggestion(i);
    take<ListItem>(active, (i) => i, own);
    take<ListItem>(archived, (i) => i, own);
    take<TemplateSuggestion>(
      templates,
      (s) => s.item,
      (s) => _Suggestion(s.item, fromTemplates: s.templateNames),
    );
    return rows;
  }

  Future<void> _onSuggestionTap(_Suggestion suggestion) async {
    if (_submitting) return;
    final bool landed;
    if (suggestion.fromTemplates != null) {
      final handler = widget.onPickTemplateItem;
      final listId = _targetListId;
      if (handler == null || listId == null) return;
      landed = await handler(suggestion.item, listId);
    } else {
      final handler = widget.onReuseExisting;
      if (handler == null) return;
      landed = await handler(suggestion.item);
    }
    if (!mounted || !landed) return;
    // Reuse means we're not creating a new item — clear the draft and keep the
    // bar active/focused so the user can carry on adding.
    setState(() {
      _resetDraft(_startValues);
      _nameCtrl.clear();
      _openTray = null;
    });
    _focusNode.requestFocus();
  }

  /// A review row for each typed line that carries a guess, so each one can be
  /// dropped before the batch is added.
  List<Widget> _lineGuessRows() {
    final categories = {for (final c in widget.categories) c.id: c};
    final rows = <Widget>[];
    for (final line in _bulkNames()) {
      final guess = _guessFor(line, _lineDrops[line] ?? ItemGuessDrops());
      final quantity = _quantityGuess(guess, lineTyped: true);
      final category = categories[_categoryGuess(guess)];
      if (quantity == null && category == null) continue;
      ItemGuessDrops drops() =>
          _lineDrops.putIfAbsent(line, ItemGuessDrops.new);
      rows.add(
        ItemGuessRow(
          name: guess.name,
          quantityGuess: quantity,
          onDropQuantity: () => setState(() => guess.dropQuantity(drops())),
          categoryGuess: category,
          onDropCategory: () =>
              setState(() => drops().categoryId = category?.id),
        ),
      );
    }
    return rows;
  }

  List<String> _bulkNames() {
    return _nameCtrl.text
        .split('\n')
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .toList();
  }

  void _toggleMultiple() {
    setState(() {
      _multiple = !_multiple;
      if (_multiple) {
        _draft.clearImage();
        // Image, price + custom fields are single-item concerns; close their
        // trays when switching to bulk entry.
        if (_openTray == Tray.image ||
            _openTray == Tray.price ||
            _openTray == Tray.customFields) {
          _openTray = null;
        }
      }
    });
  }

  void _activate() {
    if (_active) return;
    setState(() => _active = true);
    widget.onActiveChanged?.call(true);
  }

  @override
  void dispose() {
    _nameCtrl.removeListener(_onNameChanged);
    _nameCtrl.dispose();
    _qtyCtrl.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  /// What the next composed item starts with, and the write-back for the item
  /// just added. A pinned default wins back every item; a key that follows the
  /// last one added keeps what was just used, so a run of matching items needs
  /// picking it once.
  (ItemStartValues, ItemDefaultsPatch?) _afterAdd() {
    final defaults = widget.itemDefaults;
    if (defaults == null) {
      final start = _startValues;
      if (!widget.recurrenceDefault.remembers) return (start, null);
      return (
        ItemStartValues(
          recurrence: _draft.usedRecurrence,
          customFieldValues: start.customFieldValues,
        ),
        null,
      );
    }
    final patch = rememberPatch(
      defaults,
      recurrence: _draft.usedRecurrence,
      categoryId: _draft.categoryId,
      storeIds: _draft.storeIds,
      labelIds: _draft.labelIds,
      customFieldValues: _effectiveCustomFields,
      // Bulk items carry no custom fields, so there is nothing to remember.
      fieldDefs: _multiple ? const [] : widget.customFieldDefs,
      stockMode: _draft.stock?.template == false ? _draft.stock?.mode : null,
    );
    return (_startValuesFor(defaults.applyPatch(patch)), patch);
  }

  void _cancel() {
    setState(() {
      _active = false;
      _openTray = null;
      _resetDraft(_startValues);
      _nameCtrl.clear();
    });
    _focusNode.unfocus();
    widget.onActiveChanged?.call(false);
  }

  /// Soft-dismiss: collapse the chip row + tray and unfocus, but preserve
  /// the current draft (name, quantity, category, type, image) so the user
  /// can pick up where they left off. Used by the scrim's tap handler so a
  /// misclick on the dimmed area doesn't throw away in-progress input.
  void dismissKeepingDraft() {
    if (!_active) return;
    setState(() {
      _active = false;
      _openTray = null;
    });
    _focusNode.unfocus();
    widget.onActiveChanged?.call(false);
  }

  void _toggleTray(Tray t) {
    final opening = _openTray != t;
    setState(() {
      _openTray = opening ? t : null;
      // Opening the quantity to edit it takes the guessed one as the start.
      if (opening && (t == Tray.quantity || t == Tray.stock) && !_multiple) {
        final guessed = _quantityGuess(
          _guessFor(_nameCtrl.text, _drops),
          lineTyped: false,
        );
        if (guessed != null) {
          if (_inventory) {
            _draft.stock!.quantity = guessed;
          } else {
            _draft.quantity = guessed;
          }
          _quantityChosen = true;
        }
      }
    });
    if (t == Tray.quantity) {
      _qtyCtrl.text = _draft.quantity;
    }
    // The description tray's editor seeds itself from _draft.description when it
    // mounts, so there's nothing to sync here.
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
    final f = await picker.pickImage(source: source);
    if (f == null || !mounted) return;
    final bytes = await f.readAsBytes();
    setState(() {
      _draft.clearImage();
      _draft.imageFile = f;
      _draft.imageBytes = bytes;
    });
  }

  Future<void> _pickFromNextcloud() async {
    final pick = await pickNextcloudImage(context);
    if (pick == null || !mounted) return;
    setState(() {
      _draft.clearImage();
      _draft.remoteImage = pick;
    });
  }

  void _removeImage() {
    setState(_draft.clearImage);
  }

  /// Scan (or manually enter) a barcode, then prefill the draft. Checks the
  /// shared server cache first, resolving against Open Food Facts (and caching
  /// the result for the house) only on a miss. Prefills never clobber existing
  /// input; a total miss leaves the draft untouched and shows a toast.
  Future<void> _scanBarcode() async {
    if (_multiple) return;
    if (!_active) _activate();
    final ean = await BarcodeScanView.scan(context);
    if (ean == null || !mounted) return;

    final svc = BarcodeService.instance;
    BarcodeResult? result;
    try {
      result = await svc.lookup(ean);
    } catch (_) {
      // Cache lookup failed (offline / server error). Fall through to an
      // external resolve.
    }
    if (result == null) {
      result = await svc.resolveExternally(ean);
      // Write a freshly-resolved product back into the shared cache so repeat
      // scans across the house are free. Best-effort — don't block on it.
      if (result != null) {
        unawaited(svc.save(result).catchError((_) => result!));
      }
    }
    if (!mounted) return;

    // Not found anywhere: leave the form as it was and just tell the user, so
    // an unrecognized code never lands in the name field.
    if (result == null) {
      showAppToast(
        message: m.checklists.barcode.notFound,
        kind: ToastKind.error,
      );
      return;
    }

    // Prefill from the resolved product, never overwriting input the user has
    // already made, and only the details the account lets a scan fill. The
    // code itself is always kept, so a later scan still finds the item.
    final prefs = PrefsService.instance;
    final matchedCategory = prefs.barcodeFillCategory
        ? _matchCategory(result.category)
        : null;
    setState(() {
      _draft.barcode = ean;
      if (prefs.barcodeFillName && _nameCtrl.text.trim().isEmpty) {
        _nameCtrl.text = result!.name;
        _draft.name = result.name;
      }
      if (_draft.categoryId == null && matchedCategory != null) {
        _draft.categoryId = matchedCategory.id;
      }
    });

    // Download the product image and stage it on the draft so the existing
    // create → uploadItemImage path attaches it after the item is created.
    final imageUrl = result.imageUrl;
    if (prefs.barcodeFillImage && imageUrl != null && !_draft.hasImage) {
      final bytes = await svc.downloadImage(imageUrl);
      if (bytes != null && mounted) {
        setState(() => _draft.imageBytes = Uint8List.fromList(bytes));
      }
    }
  }

  /// Fuzzy-match a provider category hint against the house's categories,
  /// returning the best match above a confidence cutoff (or null). Mirrors the
  /// reuse-suggestion matcher's use of fuzzywuzzy's weighted ratio.
  models.Category? _matchCategory(String? hint) {
    final query = hint?.trim() ?? '';
    if (query.isEmpty || widget.categories.isEmpty) return null;
    final results = extractTop<models.Category>(
      query: query,
      choices: widget.categories,
      getter: (c) => c.name,
      limit: 1,
      cutoff: _categoryMatchCutoff,
    );
    return results.isEmpty ? null : results.first.choice;
  }

  void _stepQty(int dir) {
    final next = stepQuantity(_draft.quantity, dir);
    setState(() {
      _quantityChosen = true;
      _draft.quantity = next;
      _qtyCtrl.text = next;
      _qtyCtrl.selection = TextSelection.collapsed(offset: next.length);
    });
  }

  bool get _hasTarget =>
      !widget._allListsMode || widget.selectedTargetListId != null;

  bool get _hasContent =>
      _multiple ? _bulkNames().isNotEmpty : _nameCtrl.text.trim().isNotEmpty;

  /// The item [text] adds: its name and quantity read through the guesses not
  /// in [drops], over what the draft carries.
  ComposeSubmission _submissionFor(
    String text,
    ItemGuessDrops drops, {
    required bool lineTyped,
  }) {
    final guess = _guessFor(text, drops);
    final quantity = _quantityGuess(guess, lineTyped: lineTyped);
    final submitted = quantity ?? _draftQuantity;
    return _buildSubmission(
      guess.name,
      quantity: quantity,
      categoryId: _categoryGuess(guess),
      suggestionRejected: drops.rejection(submittedQuantity: submitted),
    );
  }

  ComposeSubmission _buildSubmission(
    String name, {
    String? quantity,
    int? categoryId,
    SuggestionRejected? suggestionRejected,
  }) {
    final stock = _draft.stock;
    final inventory = stock != null && !stock.template;
    quantity ??= inventory ? (stock.quantity ?? '') : _draft.quantity;
    final expiry = stock?.expiryPatch(null);
    String? blankToNull(String? v) =>
        (v ?? '').trim().isEmpty ? null : v!.trim();
    return ComposeSubmission(
      name: name,
      description: _draft.description.trim().isEmpty
          ? null
          : _draft.description.trim(),
      quantity: quantity.trim().isEmpty ? null : quantity.trim(),
      stockMode: stock?.mode,
      stockLevel: inventory && stock.isLevel ? stock.level : null,
      target: blankToNull(stock?.target),
      reorderPoint: blankToNull(stock?.reorderPoint),
      expiresAt: expiry?.expiresAt,
      shelfLifeDays: expiry?.shelfLifeDays,
      categoryId: _draft.categoryId ?? categoryId,
      storeIds: _draft.storeIds.toList(),
      labelIds: _draft.labelIds.toList(),
      rrule: _draft.rrule,
      deleteOnDone: _draft.deleteOnDoneForCreate,
      repeatFromCompletion: _draft.repeatFromCompletion,
      imageBytes: _multiple ? null : _draft.imageBytes,
      imageName: _multiple ? null : _draft.imageFile?.name,
      imageMime: (!_multiple && _draft.imageFile != null)
          ? (lookupMimeType(_draft.imageFile!.name) ?? 'image/jpeg')
          : null,
      remoteImage: _multiple ? null : _draft.remoteImage,
      barcode: _multiple ? null : _draft.barcode,
      // Price is a single-item concern — omitted entirely in bulk mode or when
      // the server lacks the capability.
      prices: (!_multiple && widget.priceEnabled && _draft.price.hasAnyPrice)
          ? _draft.price.toItemPrices()
          : null,
      // Custom fields are single-item too; carry the fields' defaults plus any
      // tray edits. Omitted in bulk mode or when no fields apply.
      customFields: _composeCustomFields(),
      suggestionRejected: suggestionRejected,
    );
  }

  /// The custom-field values for the submission, or null when none apply or in
  /// bulk mode.
  List<FieldValue>? _composeCustomFields() {
    if (_multiple || _applicableCustomFields.isEmpty) return null;
    final values = _effectiveCustomFields;
    return values.isEmpty ? null : values;
  }

  Future<void> _submit() async {
    if (_submitting || !_hasTarget) return;
    final typed = _nameCtrl.text.trim();
    final submissions = _multiple
        ? [
            for (final line in _bulkNames())
              _submissionFor(
                line,
                _lineDrops[line] ?? ItemGuessDrops(),
                lineTyped: true,
              ),
          ]
        : [
            if (typed.isNotEmpty)
              _submissionFor(typed, _drops, lineTyped: false),
          ];
    if (submissions.isEmpty) return;
    await _submitAll(submissions);
  }

  /// Opens the full form on the draft. Saved, the form has written it back
  /// into the draft, already read from the typed text, so it is added as it
  /// stands rather than read a second time.
  Future<void> _expand() async {
    final open = widget.onExpand;
    if (open == null || _submitting || _multiple || !_hasTarget) return;
    final typed = _nameCtrl.text.trim();
    final guess = typed.isEmpty ? null : _guessFor(typed, _drops);
    final saved = await open(
      ExpandedDraft(
        draft: _draft,
        name: guess?.name ?? '',
        quantity: guess == null
            ? null
            : _quantityGuess(guess, lineTyped: false),
        categoryId: guess == null ? null : _categoryGuess(guess),
        customFields: _effectiveCustomFields,
        listId: _targetListId,
      ),
    );
    if (!mounted || !saved) return;
    setState(() {
      _customFieldsEdited = true;
      _qtyCtrl.text = _draft.quantity;
    });
    await _submitAll([_buildSubmission(_draft.name)]);
  }

  Future<void> _submitAll(List<ComposeSubmission> submissions) async {
    setState(() => _submitting = true);
    bool allOk = true;
    for (final submission in submissions) {
      final ok = await widget.onSubmit(submission);
      if (!mounted) return;
      if (!ok) {
        allOk = false;
        break;
      }
    }
    if (allOk) {
      final (next, patch) = _afterAdd();
      final target = _targetListId;
      if (patch != null) {
        if (patch.isNotEmpty && target != null) {
          widget.onItemDefaultsUsed?.call(target, patch);
        }
      } else if (widget.recurrenceDefault.remembers) {
        widget.onRecurrenceUsed?.call(
          kind: _draft.lifecycle.recurrenceKind,
          rrule: _draft.rrule,
          repeatFromCompletion: _draft.repeatFromCompletion,
        );
      }
      setState(() {
        _resetDraft(next);
        _customFieldsEdited = false;
        _nameCtrl.clear();
        _openTray = null;
      });
      _focusNode.requestFocus();
    }
    setState(() => _submitting = false);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    final guess = _multiple ? null : _guessFor(_nameCtrl.text, _drops);
    final quantityGuess = guess == null
        ? null
        : _quantityGuess(guess, lineTyped: false);
    final categoryGuess = guess == null ? null : _categoryGuess(guess);

    // Reuse suggestions share the Flexible slot with the trays, so they only
    // surface while no tray is open (i.e. while the user is typing the name).
    final reuseMatches = _openTray == null && guess != null
        ? _reuseMatches(guess.name)
        : const <_Suggestion>[];
    final lineGuesses = _openTray == null && _multiple
        ? _lineGuessRows()
        : const <Widget>[];

    Widget? trayChild;
    switch (_openTray) {
      case Tray.targetList:
        trayChild = widget._allListsMode
            ? TargetListTray(
                lists: widget.targetLists!,
                selectedId: widget.selectedTargetListId,
                onSelected: (id) {
                  widget.onTargetListChanged?.call(id);
                  setState(() => _openTray = null);
                },
              )
            : null;
      case Tray.category:
        trayChild = CategoryTray(
          categories: widget.categories,
          selectedId: _draft.categoryId ?? categoryGuess,
          onSelected: (id) {
            setState(() {
              _chooseCategory(id, categoryGuess);
              _openTray = null;
            });
          },
          onRequestCreate: widget.onRequestCreateCategory == null
              ? null
              : () async {
                  final created = await widget.onRequestCreateCategory!();
                  if (created == null || !mounted) return;
                  setState(() {
                    _chooseCategory(created.id, categoryGuess);
                    _openTray = null;
                  });
                },
        );
      case Tray.store:
        trayChild = StoreTray(
          stores: widget.stores,
          selectedIds: _draft.storeIds,
          onToggle: (id) {
            setState(() {
              if (!_draft.storeIds.remove(id)) _draft.storeIds.add(id);
            });
          },
          onRequestCreate: widget.onRequestCreateStore == null
              ? null
              : () async {
                  final created = await widget.onRequestCreateStore!();
                  if (created == null || !mounted) return;
                  setState(() => _draft.storeIds.add(created.id));
                },
        );
      case Tray.label:
        trayChild = LabelTray(
          labels: widget.labels,
          selectedIds: _draft.labelIds,
          onToggle: (id) {
            setState(() {
              if (!_draft.labelIds.remove(id)) _draft.labelIds.add(id);
            });
          },
          onRequestCreate: widget.onRequestCreateLabel == null
              ? null
              : () async {
                  final created = await widget.onRequestCreateLabel!();
                  if (created == null || !mounted) return;
                  setState(() => _draft.labelIds.add(created.id));
                },
        );
      case Tray.quantity:
        trayChild = QuantityTray(
          controller: _qtyCtrl,
          // setState so the chip row above rebuilds live as the user types
          // (e.g. the label flips back to "Quantity" when the field clears).
          onChanged: (v) => setState(() {
            _quantityChosen = true;
            _draft.quantity = v;
          }),
          onMinus: () => _stepQty(-1),
          onPlus: () => _stepQty(1),
        );
      case Tray.stock:
        trayChild = StockCard(
          key: ObjectKey(_draft.stock),
          draft: _draft.stock!,
          leadDays: widget.expiryLeadDays,
          compose: true,
          onChanged: () => setState(() {}),
        );
      case Tray.expiry:
        trayChild = ExpiryCard(
          key: ObjectKey(_draft.stock),
          draft: _draft.stock!,
          onChanged: () => setState(() {}),
        );
      case Tray.price:
        trayChild = PriceTray(
          draft: _draft.price,
          stores: widget.stores,
          perStoreEnabled: widget.perStorePriceEnabled,
          onChanged: () => setState(() {}),
        );
      case Tray.customFields:
        // Keyed by the target list so switching lists rebuilds with that list's
        // applicable fields (and their re-seeded defaults).
        trayChild = ItemCustomFieldsEditor(
          key: ValueKey('compose-cf-${_targetListId ?? 0}'),
          houseId: widget.houseId,
          listId: _targetListId,
          initial: _effectiveCustomFields,
          onChanged: (values) {
            _draft.customFields = values;
            _customFieldsEdited = true;
            // Rebuild so the chip's accent reflects the newly-set values.
            setState(() {});
          },
        );
      case Tray.description:
        trayChild = DescriptionTray(
          initialValue: _draft.description,
          onChanged: (v) => setState(() => _draft.description = v),
        );
      case Tray.type:
        trayChild = TypeTray(draft: _draft, onChanged: () => setState(() {}));
      case Tray.image:
        trayChild = ImageTray(
          bytes: _draft.imageBytes,
          remote: _draft.remoteImage,
          onPick: () => _pickImage(ImageSource.gallery),
          onTakePhoto: _cameraSupported
              ? () => _pickImage(ImageSource.camera)
              : null,
          onFromNextcloud: ServerFeature.imagesFromFiles
              ? _pickFromNextcloud
              : null,
          onReplace: _replaceImage,
          onRemove: _removeImage,
        );
      case null:
        trayChild = null;
    }

    // Everything the input expands into, ordered for a bottom-anchored bar
    // (furthest from the input first). Reversed wholesale when the bar is
    // anchored to the top, which keeps the trays adjacent to the input and the
    // chip row against the list in both anchorings.
    final expansion = <Widget>[
      if (_active) ...[
        ChipRow(
          draft: _draft,
          categories: widget.categories,
          stores: widget.stores,
          labels: widget.labels,
          showStoreChip:
              widget.stores.isNotEmpty || widget.onRequestCreateStore != null,
          showLabelChip:
              widget.labels.isNotEmpty || widget.onRequestCreateLabel != null,
          showPriceChip: widget.priceEnabled && !_multiple,
          showCustomFieldsChip:
              _applicableCustomFields.isNotEmpty && !_multiple,
          customFieldsSet: _effectiveCustomFields.isNotEmpty,
          openTray: _openTray,
          onOpen: _toggleTray,
          showImageChip: !_multiple,
          showTypeChip: widget.recurrenceEnabled,
          showQuantityChip: _draft.stock == null || _draft.stock!.template,
          multiple: _multiple,
          onToggleMultiple: _toggleMultiple,
          onEditDefaults:
              widget.itemDefaults != null &&
                  widget.onEditItemDefaults != null &&
                  _targetListId != null
              ? () => widget.onEditItemDefaults!(_targetListId!)
              : null,
          guessedCategoryId: categoryGuess,
          onDropCategoryGuess: () =>
              setState(() => _drops.categoryId = categoryGuess),
          quantityGuess: quantityGuess,
          onDropQuantityGuess: () =>
              setState(() => guess!.dropQuantity(_drops)),
        ),
        const SizedBox(height: 10),
        if (trayChild != null) ...[
          // Tray takes whatever vertical room is left between the chip row and
          // the input bar. Content scrolls internally if it doesn't fit (e.g.
          // with the keyboard up).
          Flexible(
            fit: FlexFit.loose,
            child: SingleChildScrollView(child: trayChild),
          ),
          const SizedBox(height: 10),
        ] else if (reuseMatches.isNotEmpty) ...[
          Flexible(
            fit: FlexFit.loose,
            child: SingleChildScrollView(
              child: _ReuseSuggestions(
                suggestions: reuseMatches,
                buildTile: widget.buildReuseSuggestion!,
                onTap: _onSuggestionTap,
              ),
            ),
          ),
          const SizedBox(height: 10),
        ] else if (lineGuesses.isNotEmpty) ...[
          Flexible(
            fit: FlexFit.loose,
            child: SingleChildScrollView(
              child: _LineGuesses(rows: lineGuesses),
            ),
          ),
          const SizedBox(height: 10),
        ],
      ],
    ];

    // The separator divides the bar from the list it has expanded over. A
    // resting bar is floating above that list rather than cutting across it,
    // and a line along its edge reads as a seam to nothing.
    final border = _active
        ? BorderSide(color: cs.outlineVariant.withValues(alpha: 0.4))
        : BorderSide.none;

    // An expanded bar is its own layer as far as the user is concerned, so the
    // platform's "go back" gestures collapse it instead of leaving the route.
    return PopScope(
      canPop: !_active,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) dismissKeepingDraft();
      },
      child: CallbackShortcuts(
        bindings: {
          if (_active)
            const SingleActivator(LogicalKeyboardKey.escape):
                dismissKeepingDraft,
        },
        child: Material(
          // The input carries its own filled pill, so a resting bar needs no
          // backdrop of its own — it floats over the list like everything else
          // anchored to the bottom edge. Expanding turns it into a layer, and
          // a layer has to be opaque over what it covers.
          color: _active ? cs.surface : Colors.transparent,
          child: Container(
            decoration: BoxDecoration(
              border: widget.onTop
                  ? Border(bottom: border)
                  : Border(top: border),
            ),
            padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
            // The trays grow out of the bar and fold back into it, from the
            // edge it is anchored to.
            child: AnimatedSize(
              duration: bottomEdgeMotion(context),
              curve: Curves.easeOutCubic,
              alignment: widget.onTop
                  ? Alignment.topCenter
                  : Alignment.bottomCenter,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (!widget.onTop) ...expansion,
                  _Bar(
                    focusNode: _focusNode,
                    nameController: _nameCtrl,
                    active: _active,
                    placeholder: widget._allListsMode
                        ? m.checklists.addToAnyList
                        : m.checklists.addToList(widget.listName),
                    onCancel: _cancel,
                    onSubmit: _submit,
                    submitting: _submitting,
                    submitEnabled: _hasTarget && (!_multiple || _hasContent),
                    onActivate: _activate,
                    multiple: _multiple,
                    onScan: _multiple ? null : _scanBarcode,
                    onExpand: _multiple || widget.onExpand == null
                        ? null
                        : _expand,
                    targetListLeading: widget._allListsMode
                        ? BarTargetChip(
                            list: widget.targetLists
                                ?.cast<ChecklistList?>()
                                .firstWhere(
                                  (l) => l!.id == widget.selectedTargetListId,
                                  orElse: () => null,
                                ),
                            highlighted: _openTray == Tray.targetList,
                            onTap: () {
                              if (!_active) _activate();
                              _toggleTray(Tray.targetList);
                            },
                          )
                        : null,
                  ),
                  // Caption for the input, so it stays under the field either way.
                  if (_active && _multiple) ...[
                    const SizedBox(height: 6),
                    Padding(
                      padding: const EdgeInsetsDirectional.only(start: 4),
                      child: Text(
                        m.checklists.compose.multipleHint,
                        style: TextStyle(
                          fontSize: 12,
                          color: cs.onSurfaceVariant,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                  if (widget.onTop) ...expansion.reversed,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Bar extends StatelessWidget {
  final FocusNode focusNode;
  final TextEditingController nameController;
  final bool active;
  final String placeholder;
  final VoidCallback onCancel;
  final VoidCallback onSubmit;
  final VoidCallback onActivate;
  final bool submitting;
  final bool submitEnabled;
  final bool multiple;

  /// Opens the barcode scanner to prefill the draft. Null hides the scan
  /// button (e.g. in multi-add mode, where a scan can't map to one item).
  final VoidCallback? onScan;

  /// Opens the full item form on the draft. Null hides the button.
  final VoidCallback? onExpand;

  /// In All-lists mode the host passes a target-list chip here that replaces
  /// the resting "+" icon on the leading edge of the input. Tapping it opens
  /// the target-list picker tray. Outside All-lists mode this is null and
  /// the default "+" tile renders.
  final Widget? targetListLeading;

  const _Bar({
    required this.focusNode,
    required this.nameController,
    required this.active,
    required this.placeholder,
    required this.onCancel,
    required this.onSubmit,
    required this.onActivate,
    required this.submitting,
    required this.multiple,
    this.onScan,
    this.onExpand,
    this.submitEnabled = true,
    this.targetListLeading,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final surfaces = AppSurfaces.of(context);
    return Container(
      decoration: surfaces.card(focused: active),
      padding: const EdgeInsetsDirectional.fromSTEB(12, 6, 6, 6),
      child: Row(
        crossAxisAlignment: multiple
            ? CrossAxisAlignment.start
            : CrossAxisAlignment.center,
        children: [
          Padding(
            padding: EdgeInsetsDirectional.only(top: multiple ? 4 : 0),
            child:
                targetListLeading ??
                Container(
                  width: 30,
                  height: 30,
                  decoration: surfaces.iconTile(cs.primary),
                  child: Icon(Icons.add, color: cs.primary, size: 18),
                ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Padding(
              padding: EdgeInsetsDirectional.only(top: multiple ? 8 : 0),
              child: TextField(
                controller: nameController,
                focusNode: focusNode,
                textCapitalization: TextCapitalization.sentences,
                textInputAction: multiple
                    ? TextInputAction.newline
                    : TextInputAction.send,
                onSubmitted: multiple ? null : (_) => onSubmit(),
                onTap: onActivate,
                keyboardType: multiple
                    ? TextInputType.multiline
                    : TextInputType.text,
                minLines: multiple ? 3 : 1,
                maxLines: multiple ? 6 : 1,
                decoration: InputDecoration.collapsed(
                  hintText: placeholder,
                  hintStyle: TextStyle(color: cs.onSurfaceVariant),
                ),
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: cs.onSurface,
                ),
              ),
            ),
          ),
          // Scan first, clear last: the clear (✕) always sits closest to the
          // submit button so its position is predictable. Plain tappables
          // rather than IconButtons — the latter reserve a 48px tap target that
          // leaves a big visual gap between two adjacent icons.
          //
          // Desktop/web have no camera scanning path, so the button opens
          // manual barcode entry — labelled and iconned to match.
          if (onScan != null)
            Padding(
              padding: EdgeInsetsDirectional.only(top: multiple ? 4 : 0),
              child: _BarIconAction(
                icon: PlatformInfo.isMobile
                    ? Icons.qr_code_scanner
                    : Icons.keyboard,
                tooltip: PlatformInfo.isMobile
                    ? m.checklists.barcode.scan
                    : m.checklists.barcode.manualTitle,
                color: cs.primary,
                onTap: onScan!,
              ),
            ),
          if (active && onExpand != null)
            Padding(
              padding: EdgeInsetsDirectional.only(top: multiple ? 4 : 0),
              child: TourTarget(
                step: TourStep.composeExpand,
                completesOnTap: true,
                child: _BarIconAction(
                  icon: Icons.open_in_full,
                  tooltip: m.checklists.compose.expand,
                  color: cs.primary,
                  onTap: onExpand!,
                ),
              ),
            ),
          if (active)
            Padding(
              padding: EdgeInsetsDirectional.only(top: multiple ? 4 : 0),
              child: _BarIconAction(
                icon: Icons.close,
                tooltip: m.common.cancel,
                color: cs.onSurfaceVariant,
                onTap: onCancel,
              ),
            ),
          const SizedBox(width: 4),
          Padding(
            padding: EdgeInsetsDirectional.only(top: multiple ? 4 : 0),
            child: GestureDetector(
              onTap: (submitting || !submitEnabled) ? null : onSubmit,
              child: Opacity(
                opacity: submitEnabled ? 1.0 : 0.45,
                child: Container(
                  width: 34,
                  height: 34,
                  decoration: surfaces.primaryButton(),
                  child: submitting
                      ? Padding(
                          padding: const EdgeInsets.all(8),
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: surfaces.onAccent,
                          ),
                        )
                      : Icon(
                          Icons.arrow_forward,
                          color: surfaces.onAccent,
                          size: 18,
                        ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Compact 32×32 icon action for the input bar's trailing row. Unlike
/// [IconButton] it reserves no oversized tap target, so adjacent actions
/// (scan, clear) sit snugly together.
class _BarIconAction extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final Color color;
  final VoidCallback onTap;

  const _BarIconAction({
    required this.icon,
    required this.tooltip,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      waitDuration: const Duration(milliseconds: 600),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(SurfaceRadius.chip),
        child: SizedBox(
          width: 32,
          height: 32,
          child: Icon(icon, size: 20, color: color),
        ),
      ),
    );
  }
}

class MultipleToggle extends StatelessWidget {
  final bool active;
  final VoidCallback onTap;

  const MultipleToggle({super.key, required this.active, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final accent = active ? cs.primary : cs.onSurfaceVariant;
    return Tooltip(
      message: m.checklists.compose.multiple,
      waitDuration: const Duration(milliseconds: 600),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(SurfaceRadius.chip),
        child: Container(
          height: 30,
          padding: const EdgeInsetsDirectional.symmetric(horizontal: 8),
          decoration: active
              ? AppSurfaces.of(context).chip(tint: accent)
              : AppSurfaces.of(context).chip(),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.format_list_bulleted, size: 14, color: accent),
              const SizedBox(width: 5),
              Text(
                m.checklists.compose.multiple,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: active ? FontWeight.w700 : FontWeight.w600,
                  color: accent,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// One row of the suggestions panel: an item of the list, or of one of its
/// templates.
class _Suggestion {
  final ListItem item;

  /// Set on a template row: the names of the templates it comes from.
  final List<String>? fromTemplates;

  const _Suggestion(this.item, {this.fromTemplates});
}

/// What each line of a multiple-items add reads as, shown above the input.
class _LineGuesses extends StatelessWidget {
  final List<Widget> rows;

  const _LineGuesses({required this.rows});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      decoration: AppSurfaces.of(context).card(),
      clipBehavior: Clip.antiAlias,
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (i, row) in rows.indexed) ...[
            if (i > 0)
              Divider(
                height: 1,
                thickness: 1,
                color: cs.outlineVariant.withValues(alpha: 0.5),
              ),
            row,
          ],
        ],
      ),
    );
  }
}

/// Panel of fuzzy-matched items shown above the input while composing a single
/// item. Each row is a read-only [ChecklistItemTile.suggestion] built by the
/// host; tapping one reuses the list's item or draws the template's.
class _ReuseSuggestions extends StatelessWidget {
  final List<_Suggestion> suggestions;
  final Widget Function(
    ListItem item,
    VoidCallback onTap,
    List<String>? fromTemplates,
  )
  buildTile;
  final ValueChanged<_Suggestion> onTap;

  const _ReuseSuggestions({
    required this.suggestions,
    required this.buildTile,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      decoration: AppSurfaces.of(context).card(),
      clipBehavior: Clip.antiAlias,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(14, 11, 14, 9),
            child: Text(
              (ServerFeature.templates
                      ? m.templates.suggestionsHeader
                      : m.checklists.reuse.suggestionsHeader)
                  .toUpperCase(),
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.6,
                color: cs.onSurfaceVariant,
              ),
            ),
          ),
          for (final (i, s) in suggestions.indexed) ...[
            if (i > 0)
              Divider(
                height: 1,
                thickness: 1,
                color: cs.outlineVariant.withValues(alpha: 0.5),
              ),
            buildTile(s.item, () => onTap(s), s.fromTemplates),
          ],
        ],
      ),
    );
  }
}
