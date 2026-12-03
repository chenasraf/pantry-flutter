import 'package:material_ui/material_ui.dart';
import 'package:pantry_core/utils/color.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/category.dart' as models;
import 'package:pantry_core/models/store.dart' as models;
import 'package:pantry_core/models/label.dart' as models;
import 'package:pantry_core/models/item_lifecycle.dart';
import 'package:pantry_core/utils/category_icons.dart';
import 'package:pantry_core/utils/entity_icons.dart';
import 'package:pantry_core/utils/label_icons.dart';
import 'package:pantry_core/utils/store_icons.dart';
import 'package:pantry/theme/app_theme.dart';
import 'form_components.dart';

class CategoryDropdownRow extends StatelessWidget {
  final models.Category? category;
  final Color? Function(String hex) parseColor;
  final bool open;
  final VoidCallback onTap;

  const CategoryDropdownRow({
    super.key,
    required this.category,
    required this.parseColor,
    required this.open,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final f = m.checklists.itemForm;
    final catColor = category != null
        ? (parseColor(category!.color) ?? cs.primary)
        : cs.onSurfaceVariant;
    final label = category?.name ?? f.noCategory;
    final actionColor = open ? cs.primary : cs.onSurfaceVariant;
    final actionLabel = open ? f.categoryPick : f.categoryChange;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(SurfaceRadius.card),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 14),
        decoration: AppSurfaces.of(context).card(focused: open),
        child: Row(
          children: [
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: catColor,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: cs.onSurface,
                ),
              ),
            ),
            Text(
              actionLabel,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: actionColor,
              ),
            ),
            const SizedBox(width: 4),
            AnimatedRotation(
              duration: const Duration(milliseconds: 200),
              turns: open ? 0.5 : 0,
              child: Icon(
                Icons.keyboard_arrow_down,
                color: actionColor,
                size: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CategoryPickerPanel extends StatelessWidget {
  final List<models.Category> categories;
  final int? selectedId;
  final ValueChanged<int?> onSelect;
  final Future<void> Function() onCreateRequest;

  const CategoryPickerPanel({
    super.key,
    required this.categories,
    required this.selectedId,
    required this.onSelect,
    required this.onCreateRequest,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(13, 13, 13, 14),
      decoration: AppSurfaces.of(context).card(),
      child: CategoryChoices(
        categories: categories,
        selectedId: selectedId,
        onSelect: onSelect,
        onCreate: onCreateRequest,
      ),
    );
  }
}

/// Collapsed row for the multi-select store picker. Shows a summary of the
/// currently-selected stores (or "None") and toggles the panel open.
class StoreDropdownRow extends StatelessWidget {
  final List<models.Store> stores;
  final Color? Function(String hex) parseColor;
  final bool open;
  final VoidCallback onTap;

  const StoreDropdownRow({
    super.key,
    required this.stores,
    required this.parseColor,
    required this.open,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final f = m.checklists.itemForm;
    final label = stores.isEmpty
        ? f.noStores
        : stores.map((s) => s.name).join(', ');
    final actionColor = open ? cs.primary : cs.onSurfaceVariant;
    final actionLabel = open ? f.storesPick : f.storesChange;
    final leadColor = stores.isNotEmpty
        ? (parseColor(stores.first.color) ?? cs.primary)
        : cs.onSurfaceVariant;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(SurfaceRadius.card),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 14),
        decoration: AppSurfaces.of(context).card(focused: open),
        child: Row(
          children: [
            Icon(
              stores.isNotEmpty
                  ? storeIcon(stores.first.icon)
                  : EntityIcons.store,
              size: 18,
              color: leadColor,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: cs.onSurface,
                ),
              ),
            ),
            Text(
              actionLabel,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: actionColor,
              ),
            ),
            const SizedBox(width: 4),
            AnimatedRotation(
              duration: const Duration(milliseconds: 200),
              turns: open ? 0.5 : 0,
              child: Icon(
                Icons.keyboard_arrow_down,
                color: actionColor,
                size: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Multi-select swatch grid for stores. Tapping a swatch toggles membership
/// and keeps the panel open (unlike the single-select category picker); there
/// is no "None" swatch — an empty selection means no stores.
class StorePickerPanel extends StatelessWidget {
  final List<models.Store> stores;
  final Set<int> selectedIds;
  final ValueChanged<int> onToggle;
  final Future<void> Function() onCreateRequest;

  const StorePickerPanel({
    super.key,
    required this.stores,
    required this.selectedIds,
    required this.onToggle,
    required this.onCreateRequest,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(13, 13, 13, 14),
      decoration: AppSurfaces.of(context).card(),
      child: StoreChoices(
        stores: stores,
        selectedIds: selectedIds,
        onToggle: onToggle,
        onCreate: onCreateRequest,
      ),
    );
  }
}

/// Collapsed row for the multi-select label picker. Mirrors [StoreDropdownRow]:
/// shows a summary of the currently-selected labels (or "None") and toggles the
/// panel open.
class LabelDropdownRow extends StatelessWidget {
  final List<models.Label> labels;
  final Color? Function(String hex) parseColor;
  final bool open;
  final VoidCallback onTap;

  const LabelDropdownRow({
    super.key,
    required this.labels,
    required this.parseColor,
    required this.open,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final f = m.checklists.itemForm;
    final label = labels.isEmpty
        ? f.noLabels
        : labels.map((l) => l.name).join(', ');
    final actionColor = open ? cs.primary : cs.onSurfaceVariant;
    final actionLabel = open ? f.labelsPick : f.labelsChange;
    final leadColor = labels.isNotEmpty
        ? (parseColor(labels.first.color) ?? cs.primary)
        : cs.onSurfaceVariant;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(SurfaceRadius.card),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 14),
        decoration: AppSurfaces.of(context).card(focused: open),
        child: Row(
          children: [
            Icon(
              labels.isNotEmpty
                  ? labelIcon(labels.first.icon)
                  : EntityIcons.label,
              size: 18,
              color: leadColor,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: cs.onSurface,
                ),
              ),
            ),
            Text(
              actionLabel,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: actionColor,
              ),
            ),
            const SizedBox(width: 4),
            AnimatedRotation(
              duration: const Duration(milliseconds: 200),
              turns: open ? 0.5 : 0,
              child: Icon(
                Icons.keyboard_arrow_down,
                color: actionColor,
                size: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Multi-select swatch grid for labels. Mirrors [StorePickerPanel]: tapping a
/// swatch toggles membership and keeps the panel open; an empty selection means
/// no labels.
class LabelPickerPanel extends StatelessWidget {
  final List<models.Label> labels;
  final Set<int> selectedIds;
  final ValueChanged<int> onToggle;
  final Future<void> Function() onCreateRequest;

  const LabelPickerPanel({
    super.key,
    required this.labels,
    required this.selectedIds,
    required this.onToggle,
    required this.onCreateRequest,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(13, 13, 13, 14),
      decoration: AppSurfaces.of(context).card(),
      child: LabelChoices(
        labels: labels,
        selectedIds: selectedIds,
        onToggle: onToggle,
        onCreate: onCreateRequest,
      ),
    );
  }
}

class LifecyclePicker extends StatelessWidget {
  final ItemLifecycle value;
  final ValueChanged<ItemLifecycle> onChanged;

  const LifecyclePicker({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final t = m.checklists.itemTypes;
    return Column(
      children: [
        LifecycleRow(
          label: t.staple,
          body: t.stapleBody,
          selected: value == ItemLifecycle.staple,
          onTap: () => onChanged(ItemLifecycle.staple),
        ),
        const SizedBox(height: 7),
        LifecycleRow(
          label: t.onceTime,
          body: t.onceTimeBody,
          selected: value == ItemLifecycle.once,
          onTap: () => onChanged(ItemLifecycle.once),
        ),
        const SizedBox(height: 7),
        LifecycleRow(
          label: t.recurring,
          body: t.recurringBody,
          selected: value == ItemLifecycle.recurring,
          onTap: () => onChanged(ItemLifecycle.recurring),
        ),
      ],
    );
  }
}

/// The category chips the add bar's tray and the item form both offer: none,
/// each category, and a chip that creates one when [onCreate] is given.
class CategoryChoices extends StatelessWidget {
  final List<models.Category> categories;
  final int? selectedId;
  final ValueChanged<int?> onSelect;
  final Future<void> Function()? onCreate;

  const CategoryChoices({
    super.key,
    required this.categories,
    required this.selectedId,
    required this.onSelect,
    this.onCreate,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        CategorySwatch(
          label: m.checklists.itemForm.noCategory,
          color: cs.onSurfaceVariant,
          selected: selectedId == null,
          onTap: () => onSelect(null),
        ),
        for (final c in categories)
          CategorySwatch(
            icon: categoryIcon(c.icon),
            label: c.name,
            color: parseHexColor(c.color) ?? cs.primary,
            selected: selectedId == c.id,
            onTap: () => onSelect(c.id),
          ),
        if (onCreate case final create?)
          NewCategoryChipButton(
            color: cs.primary,
            label: m.checklists.itemForm.createCategory,
            onTap: create,
          ),
      ],
    );
  }
}

/// The store chips the add bar's tray and the item form both offer. Several
/// can be picked; none picked means no stores.
class StoreChoices extends StatelessWidget {
  final List<models.Store> stores;
  final Set<int> selectedIds;
  final ValueChanged<int> onToggle;
  final Future<void> Function()? onCreate;

  const StoreChoices({
    super.key,
    required this.stores,
    required this.selectedIds,
    required this.onToggle,
    this.onCreate,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final s in stores)
          CategorySwatch(
            icon: storeIcon(s.icon),
            label: s.name,
            color: parseHexColor(s.color) ?? cs.primary,
            selected: selectedIds.contains(s.id),
            onTap: () => onToggle(s.id),
          ),
        if (onCreate case final create?)
          NewCategoryChipButton(
            color: cs.primary,
            label: m.checklists.itemForm.createStore,
            onTap: create,
          ),
      ],
    );
  }
}

/// The label chips the add bar's tray and the item form both offer. Several
/// can be picked; none picked means no labels.
class LabelChoices extends StatelessWidget {
  final List<models.Label> labels;
  final Set<int> selectedIds;
  final ValueChanged<int> onToggle;
  final Future<void> Function()? onCreate;

  const LabelChoices({
    super.key,
    required this.labels,
    required this.selectedIds,
    required this.onToggle,
    this.onCreate,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final l in labels)
          CategorySwatch(
            icon: labelIcon(l.icon),
            label: l.name,
            color: parseHexColor(l.color) ?? cs.primary,
            selected: selectedIds.contains(l.id),
            onTap: () => onToggle(l.id),
          ),
        if (onCreate case final create?)
          NewCategoryChipButton(
            color: cs.primary,
            label: m.checklists.itemForm.createLabel,
            onTap: create,
          ),
      ],
    );
  }
}
