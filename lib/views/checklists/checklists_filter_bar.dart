import 'package:material_ui/material_ui.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/category.dart' as models;
import 'package:pantry_core/models/store.dart' as models;
import 'package:pantry_core/models/label.dart' as models;
import 'package:pantry_core/models/checklist.dart';
import 'package:pantry_core/utils/category_icons.dart';
import 'package:pantry_core/utils/checklist_icons.dart';
import 'package:pantry_core/utils/color.dart';
import 'package:pantry_core/utils/entity_icons.dart';
import 'package:pantry_core/utils/label_icons.dart';
import 'package:pantry_core/utils/price.dart';
import 'package:pantry_core/utils/search_operators.dart';
import 'package:pantry_core/utils/store_icons.dart';
import 'package:pantry_core/utils/text_direction.dart';
import 'package:pantry/theme/app_theme.dart';
import 'package:pantry/utils/form_factor.dart';
import 'package:pantry/widgets/entity_icon.dart';
import 'checklists_price_filter.dart';

/// The list's search field. Once it holds text it offers a clear ✕, which
/// leaves the filter chips alone, and a menu of search options.
class ChecklistsSearchField extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final VoidCallback onChanged;
  final VoidCallback onClear;
  final bool includeArchived;

  /// Null hides the search options, where the archive is already what is
  /// being searched.
  final ValueChanged<bool>? onIncludeArchivedChanged;

  /// Completions for the operator at the end of the text, shown under the
  /// field as it is typed.
  final List<OperatorSuggestion> Function(String text) suggestionsFor;

  /// The search text once a suggestion has replaced its operator.
  final String Function(OperatorSuggestion suggestion) textAfterPicking;
  final ValueChanged<OperatorSuggestion> onPickSuggestion;

  /// Opens the suggestions above the field, for a field at the bottom of the
  /// screen.
  final bool suggestionsAbove;

  const ChecklistsSearchField({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.onChanged,
    required this.onClear,
    required this.includeArchived,
    this.onIncludeArchivedChanged,
    required this.suggestionsFor,
    required this.textAfterPicking,
    required this.onPickSuggestion,
    this.suggestionsAbove = false,
  });

  @override
  Widget build(BuildContext context) {
    return RawAutocomplete<OperatorSuggestion>(
      textEditingController: controller,
      focusNode: focusNode,
      optionsBuilder: (value) => suggestionsFor(value.text),
      optionsViewOpenDirection: suggestionsAbove
          ? OptionsViewOpenDirection.up
          : OptionsViewOpenDirection.down,
      displayStringForOption: textAfterPicking,
      onSelected: onPickSuggestion,
      optionsViewBuilder: (context, onSelected, options) => _SuggestionsView(
        options: options.toList(),
        onSelected: onSelected,
        above: suggestionsAbove,
      ),
      fieldViewBuilder: (context, controller, focusNode, onSubmitted) =>
          _field(context, onSubmitted),
    );
  }

  Widget _field(BuildContext context, VoidCallback onSubmitted) {
    return SizedBox(
      height: 40,
      child: ValueListenableBuilder<TextEditingValue>(
        valueListenable: controller,
        builder: (context, value, _) => TextField(
          controller: controller,
          focusNode: focusNode,
          // Enter takes the highlighted suggestion, as it does in any
          // autocomplete.
          onSubmitted: (_) => onSubmitted(),
          textDirection: detectTextDirection(value.text),
          textInputAction: TextInputAction.search,
          decoration: InputDecoration(
            hintText: m.checklists.searchHint,
            prefixIcon: const Icon(Icons.search, size: 20),
            suffixIcon: value.text.isEmpty
                ? null
                : Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (onIncludeArchivedChanged != null)
                        _optionsButton(context),
                      IconButton(
                        icon: const Icon(Icons.close, size: 20),
                        tooltip: m.checklists.search.clear,
                        visualDensity: VisualDensity.compact,
                        onPressed: onClear,
                      ),
                    ],
                  ),
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 10,
            ),
          ),
          onChanged: (_) => onChanged(),
        ),
      ),
    );
  }

  Widget _optionsButton(BuildContext context) => PopupMenuButton<String>(
    icon: Icon(
      Icons.tune,
      size: 20,
      // Lit while an option widens the search, so it isn't forgotten.
      color: includeArchived ? Theme.of(context).colorScheme.primary : null,
    ),
    tooltip: m.checklists.search.options,
    onSelected: (value) {
      if (value == 'archived') onIncludeArchivedChanged!(!includeArchived);
    },
    itemBuilder: (_) => [
      CheckedPopupMenuItem(
        value: 'archived',
        checked: includeArchived,
        child: Text(m.checklists.search.includeArchived),
      ),
    ],
  );
}

class _SuggestionsView extends StatelessWidget {
  final List<OperatorSuggestion> options;
  final ValueChanged<OperatorSuggestion> onSelected;

  /// Whether the list opens above the field, so it hangs from its bottom.
  final bool above;

  const _SuggestionsView({
    required this.options,
    required this.onSelected,
    required this.above,
  });

  @override
  Widget build(BuildContext context) {
    final highlighted = AutocompleteHighlightedOption.of(context);
    // Part of the field as far as taps go, so picking a suggestion doesn't
    // count as tapping away from the field and close the list mid-tap.
    return TextFieldTapRegion(
      child: Align(
        alignment: above
            ? AlignmentDirectional.bottomStart
            : AlignmentDirectional.topStart,
        child: Material(
          elevation: 6,
          borderRadius: BorderRadius.circular(SurfaceRadius.menu),
          clipBehavior: Clip.antiAlias,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 320, maxHeight: 280),
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 4),
              shrinkWrap: true,
              itemCount: options.length,
              itemBuilder: (context, i) {
                final option = options[i];
                return ListTile(
                  dense: true,
                  selected: i == highlighted,
                  title: Text(
                    option.label,
                    textDirection: detectTextDirection(option.label),
                  ),
                  onTap: () => onSelected(option),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

/// The search and filter header above the item list: the [search] field and one
/// dropdown per filter dimension. A wide window fits them on one row; a narrow
/// one gives the field a row of its own above the filters.
class ChecklistsFiltersSection extends StatefulWidget {
  final List<models.Category> categories;
  final Set<int> selectedCategoryIds;
  final ValueChanged<int> onToggleCategory;
  final VoidCallback onClearCategories;

  /// Whether the "No category" chip (items with no category) is offered.
  final bool showNoCategory;
  final bool noCategorySelected;
  final VoidCallback onToggleNoCategory;

  /// All-lists view only — when false, no list filter is shown at all.
  final bool showListFilter;
  final List<ChecklistList> lists;
  final Set<int> selectedListIds;
  final ValueChanged<int> onToggleList;
  final VoidCallback onClearLists;

  /// Store filter — gated on the `stores` capability and only shown when at
  /// least one item on the list carries (or lacks) a store.
  final bool showStoreFilter;
  final List<models.Store> stores;
  final Set<int> selectedStoreIds;
  final ValueChanged<int> onToggleStore;
  final VoidCallback onClearStores;
  final bool showNoStore;
  final bool noStoreSelected;
  final VoidCallback onToggleNoStore;

  /// Label filter — gated on the `labels` capability and only shown when at
  /// least one item on the list carries (or lacks) a label. OR semantics.
  final bool showLabelFilter;
  final List<models.Label> labels;
  final Set<int> selectedLabelIds;
  final ValueChanged<int> onToggleLabel;
  final VoidCallback onClearLabels;
  final bool showNoLabel;
  final bool noLabelSelected;
  final VoidCallback onToggleNoLabel;

  /// Price filter — gated on the `item-price` capability and only shown when at
  /// least one item on the list carries a price.
  final bool showPriceFilter;
  final PriceFilter priceFilter;
  final ValueChanged<PriceFilter> onPriceFilterChanged;

  /// Stock filter — inventories only. Counts are over the items on screen
  /// before any filter.
  final bool showStockFilter;
  final bool stockNeedsRestockSelected;
  final bool stockInStockSelected;
  final int stockNeedsRestockCount;
  final int stockInStockCount;
  final VoidCallback? onToggleStockNeedsRestock;
  final VoidCallback? onToggleStockInStock;
  final VoidCallback? onClearStock;

  final Widget? search;

  /// Custom-field filters a search created, each shown as a chip to remove.
  final List<FieldFilter> fieldFilters;
  final ValueChanged<FieldFilter>? onRemoveFieldFilter;

  /// Turns every filter off. Null while none is on, which hides the button.
  final VoidCallback? onClearFilters;

  const ChecklistsFiltersSection({
    super.key,
    required this.categories,
    required this.selectedCategoryIds,
    required this.onToggleCategory,
    required this.onClearCategories,
    required this.showNoCategory,
    required this.noCategorySelected,
    required this.onToggleNoCategory,
    required this.showListFilter,
    required this.lists,
    required this.selectedListIds,
    required this.onToggleList,
    required this.onClearLists,
    required this.showStoreFilter,
    required this.stores,
    required this.selectedStoreIds,
    required this.onToggleStore,
    required this.onClearStores,
    required this.showNoStore,
    required this.noStoreSelected,
    required this.onToggleNoStore,
    required this.showLabelFilter,
    required this.labels,
    required this.selectedLabelIds,
    required this.onToggleLabel,
    required this.onClearLabels,
    required this.showNoLabel,
    required this.noLabelSelected,
    required this.onToggleNoLabel,
    required this.showPriceFilter,
    required this.priceFilter,
    required this.onPriceFilterChanged,
    this.showStockFilter = false,
    this.stockNeedsRestockSelected = false,
    this.stockInStockSelected = false,
    this.stockNeedsRestockCount = 0,
    this.stockInStockCount = 0,
    this.onToggleStockNeedsRestock,
    this.onToggleStockInStock,
    this.onClearStock,
    this.search,
    this.fieldFilters = const [],
    this.onRemoveFieldFilter,
    this.onClearFilters,
  });

  @override
  State<ChecklistsFiltersSection> createState() =>
      _ChecklistsFiltersSectionState();
}

class _ChecklistsFiltersSectionState extends State<ChecklistsFiltersSection> {
  _FilterDropdown _listDropdown(ColorScheme cs) {
    return _FilterDropdown(
      label: m.checklists.filters.lists,
      icon: allListsIcon,
      selectedCount: widget.selectedListIds.length,
      entries: [
        _FilterMenuEntry(
          label: m.checklists.filters.allLists,
          color: cs.primary,
          icon: Icons.done_all,
          selected: widget.selectedListIds.isEmpty,
          onTap: widget.onClearLists,
        ),
        for (final l in widget.lists)
          _FilterMenuEntry(
            label: l.name,
            color: parseHexColor(l.color) ?? cs.primary,
            icon: checklistIcon(l.icon),
            selected: widget.selectedListIds.contains(l.id),
            onTap: () => widget.onToggleList(l.id),
          ),
      ],
    );
  }

  _FilterDropdown _categoryDropdown(ColorScheme cs) {
    final count =
        widget.selectedCategoryIds.length + (widget.noCategorySelected ? 1 : 0);
    return _FilterDropdown(
      label: m.checklists.filters.categories,
      icon: EntityIcons.category,
      selectedCount: count,
      entries: [
        _FilterMenuEntry(
          label: m.checklists.filters.allCategories,
          color: cs.primary,
          icon: Icons.done_all,
          selected: count == 0,
          onTap: widget.onClearCategories,
        ),
        for (final c in widget.categories)
          _FilterMenuEntry(
            label: c.name,
            color: parseHexColor(c.color) ?? cs.primary,
            icon: categoryIcon(c.icon),
            selected: widget.selectedCategoryIds.contains(c.id),
            onTap: () => widget.onToggleCategory(c.id),
          ),
        if (widget.showNoCategory)
          _FilterMenuEntry(
            label: m.checklists.filters.noCategory,
            color: cs.outline,
            icon: EntityIcons.category,
            off: true,
            selected: widget.noCategorySelected,
            onTap: widget.onToggleNoCategory,
          ),
      ],
    );
  }

  _FilterDropdown _storeDropdown(ColorScheme cs) {
    final count =
        widget.selectedStoreIds.length + (widget.noStoreSelected ? 1 : 0);
    return _FilterDropdown(
      label: m.checklists.filters.stores,
      icon: EntityIcons.store,
      selectedCount: count,
      entries: [
        _FilterMenuEntry(
          label: m.checklists.filters.allStores,
          color: cs.primary,
          icon: Icons.done_all,
          selected: count == 0,
          onTap: widget.onClearStores,
        ),
        for (final s in widget.stores)
          _FilterMenuEntry(
            label: s.name,
            color: parseHexColor(s.color) ?? cs.primary,
            icon: storeIcon(s.icon),
            selected: widget.selectedStoreIds.contains(s.id),
            onTap: () => widget.onToggleStore(s.id),
          ),
        if (widget.showNoStore)
          _FilterMenuEntry(
            label: m.checklists.filters.noStores,
            color: cs.outline,
            icon: EntityIcons.store,
            off: true,
            selected: widget.noStoreSelected,
            onTap: widget.onToggleNoStore,
          ),
      ],
    );
  }

  _FilterDropdown _stockDropdown(ColorScheme cs, AppSurfaces surfaces) {
    final count =
        (widget.stockNeedsRestockSelected ? 1 : 0) +
        (widget.stockInStockSelected ? 1 : 0);
    return _FilterDropdown(
      label: m.stock.filter,
      icon: Icons.inventory_2_outlined,
      selectedCount: count,
      entries: [
        _FilterMenuEntry(
          label: m.stock.filterAll,
          color: cs.primary,
          icon: Icons.done_all,
          selected: count == 0,
          count: widget.stockNeedsRestockCount + widget.stockInStockCount,
          onTap: widget.onClearStock ?? () {},
        ),
        _FilterMenuEntry(
          label: m.stock.filterNeedsRestock,
          color: surfaces.warning,
          icon: Icons.error_outline,
          selected: widget.stockNeedsRestockSelected,
          count: widget.stockNeedsRestockCount,
          onTap: widget.onToggleStockNeedsRestock ?? () {},
        ),
        _FilterMenuEntry(
          label: m.stock.filterInStock,
          color: surfaces.success,
          icon: Icons.check_circle_outline,
          selected: widget.stockInStockSelected,
          count: widget.stockInStockCount,
          onTap: widget.onToggleStockInStock ?? () {},
        ),
      ],
    );
  }

  _FilterDropdown _labelDropdown(ColorScheme cs) {
    final count =
        widget.selectedLabelIds.length + (widget.noLabelSelected ? 1 : 0);
    return _FilterDropdown(
      label: m.checklists.filters.labels,
      icon: EntityIcons.label,
      selectedCount: count,
      entries: [
        _FilterMenuEntry(
          label: m.checklists.filters.allLabels,
          color: cs.primary,
          icon: Icons.done_all,
          selected: count == 0,
          onTap: widget.onClearLabels,
        ),
        for (final l in widget.labels)
          _FilterMenuEntry(
            label: l.name,
            color: parseHexColor(l.color) ?? cs.primary,
            icon: labelIcon(l.icon),
            selected: widget.selectedLabelIds.contains(l.id),
            onTap: () => widget.onToggleLabel(l.id),
          ),
        if (widget.showNoLabel)
          _FilterMenuEntry(
            label: m.checklists.filters.noLabels,
            color: cs.outline,
            icon: EntityIcons.label,
            off: true,
            selected: widget.noLabelSelected,
            onTap: widget.onToggleNoLabel,
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final surfaces = AppSurfaces.of(context);

    // One multi-select dropdown per active filter dimension, laid out in a
    // horizontally-scrollable row so the same layout serves mobile and desktop
    // no matter how many dimensions are present.
    final buttons = <Widget>[
      for (final f in widget.fieldFilters)
        InputChip(
          label: Text(f.label),
          visualDensity: VisualDensity.compact,
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          selected: true,
          showCheckmark: false,
          onPressed: () {},
          onDeleted: widget.onRemoveFieldFilter == null
              ? null
              : () => widget.onRemoveFieldFilter!(f),
        ),
      if (widget.showListFilter) _listDropdown(cs),
      _categoryDropdown(cs),
      if (widget.showStoreFilter) _storeDropdown(cs),
      if (widget.showLabelFilter) _labelDropdown(cs),
      if (widget.showStockFilter) _stockDropdown(cs, surfaces),
      if (widget.showPriceFilter)
        ChecklistsPriceFilterDropdown(
          value: widget.priceFilter,
          onChanged: widget.onPriceFilterChanged,
        ),
    ];

    final search = widget.search;
    final wide = isWideWindow(context);
    final filterRow = Row(
      children: [
        if (search != null && wide) ...[
          SizedBox(width: 280, child: search),
          const SizedBox(width: 10),
        ],
        if (widget.onClearFilters case final onClear?) ...[
          // Outside the scrolling row, so it stays in reach however far the
          // filters have been scrolled.
          IconButton(
            icon: const Icon(Icons.filter_alt_off_outlined, size: 20),
            tooltip: m.checklists.filters.clear,
            visualDensity: VisualDensity.compact,
            onPressed: onClear,
          ),
          const SizedBox(width: 4),
        ],
        Expanded(
          child: SizedBox(
            height: 36,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  for (var i = 0; i < buttons.length; i++) ...[
                    if (i > 0) const SizedBox(width: 8),
                    buttons[i],
                  ],
                ],
              ),
            ),
          ),
        ),
      ],
    );

    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(20, 12, 20, 4),
      child: search == null || wide
          ? filterRow
          : Column(
              mainAxisSize: MainAxisSize.min,
              children: [search, const SizedBox(height: 8), filterRow],
            ),
    );
  }
}

/// A single option row inside a [_FilterDropdown] menu. [onTap] toggles the
/// value and — by design — does NOT close the menu, so several values can be
/// picked in one pass.
class _FilterMenuEntry {
  final String label;
  final Color color;
  final IconData icon;
  final bool off;
  final bool selected;
  final VoidCallback onTap;

  /// How many items the option matches, when the facet shows it.
  final int? count;

  const _FilterMenuEntry({
    required this.label,
    required this.color,
    required this.icon,
    this.off = false,
    required this.selected,
    required this.onTap,
    this.count,
  });
}

/// A filter dimension rendered as a dropdown button that opens a multi-select
/// menu. Selecting an option toggles it in place without dismissing the menu
/// (see [_FilterMenuEntry]); the menu closes on an outside tap. The button
/// summarises the current selection as "Label · N" when anything is chosen.
class _FilterDropdown extends StatelessWidget {
  final String label;
  final IconData icon;
  final int selectedCount;
  final List<_FilterMenuEntry> entries;

  const _FilterDropdown({
    required this.label,
    required this.icon,
    required this.selectedCount,
    required this.entries,
  });

  @override
  Widget build(BuildContext context) {
    final active = selectedCount > 0;
    return MenuAnchor(
      alignmentOffset: const Offset(0, 4),
      style: const MenuStyle(
        surfaceTintColor: WidgetStatePropertyAll(Colors.transparent),
        padding: WidgetStatePropertyAll(EdgeInsets.symmetric(vertical: 6)),
      ),
      menuChildren: [
        ConstrainedBox(
          constraints: const BoxConstraints(
            minWidth: 210,
            maxWidth: 300,
            maxHeight: 340,
          ),
          // Own controller (not the app's PrimaryScrollController): the menu
          // panel MenuAnchor wraps this in already claims the primary
          // controller, and a second primary ScrollPosition trips the menu's
          // Scrollbar assertion when the dropdown opens.
          child: SingleChildScrollView(
            primary: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [for (final e in entries) _FilterMenuRow(entry: e)],
            ),
          ),
        ),
      ],
      builder: (context, controller, _) => ChecklistsFilterButton(
        label: active ? '$label · $selectedCount' : label,
        icon: icon,
        active: active,
        open: controller.isOpen,
        onTap: () => controller.isOpen ? controller.close() : controller.open(),
      ),
    );
  }
}

class _FilterMenuRow extends StatelessWidget {
  final _FilterMenuEntry entry;

  const _FilterMenuRow({required this.entry});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return InkWell(
      onTap: entry.onTap,
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(14, 11, 14, 11),
        child: Row(
          children: [
            EntityIcon(
              entry.icon,
              off: entry.off,
              size: 17,
              color: entry.color,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                entry.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: cs.onSurface,
                ),
              ),
            ),
            if (entry.count != null) ...[
              const SizedBox(width: 10),
              Text(
                '${entry.count}',
                style: TextStyle(fontSize: 13, color: cs.onSurfaceVariant),
              ),
            ],
            const SizedBox(width: 14),
            Icon(
              entry.selected
                  ? Icons.check_circle
                  : Icons.radio_button_unchecked,
              size: 18,
              color: entry.selected ? cs.primary : cs.outlineVariant,
            ),
          ],
        ),
      ),
    );
  }
}

/// The tappable pill that opens a [_FilterDropdown]. Tinted with the accent
/// when a selection is applied.
class ChecklistsFilterButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool active;
  final bool open;
  final VoidCallback onTap;

  const ChecklistsFilterButton({
    super.key,
    required this.label,
    required this.icon,
    required this.active,
    required this.open,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final surfaces = AppSurfaces.of(context);
    final fg = active ? surfaces.onAccent : cs.onSurfaceVariant;
    final chip = surfaces.chip();
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(SurfaceRadius.chip),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        height: 36,
        padding: const EdgeInsetsDirectional.only(start: 12, end: 8),
        // An applied filter fills solid rather than tinting like a selected
        // chip: it narrows what the list shows, and has to read that way from
        // across the screen.
        decoration: active
            ? chip.copyWith(
                color: surfaces.accent,
                border: Border.all(color: surfaces.accent),
              )
            : chip,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: fg),
            const SizedBox(width: 7),
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: fg,
              ),
            ),
            const SizedBox(width: 1),
            AnimatedRotation(
              turns: open ? 0.5 : 0,
              duration: const Duration(milliseconds: 200),
              child: Icon(Icons.keyboard_arrow_down, size: 18, color: fg),
            ),
          ],
        ),
      ),
    );
  }
}
