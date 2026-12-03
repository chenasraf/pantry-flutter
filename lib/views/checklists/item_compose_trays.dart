import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/category.dart' as models;
import 'package:pantry_core/models/store.dart' as models;
import 'package:pantry_core/models/label.dart' as models;
import 'package:pantry_core/models/checklist.dart';
import 'package:pantry_core/models/file_attach.dart';
import 'package:pantry_core/models/item_lifecycle.dart';
import 'package:pantry_core/utils/platform_info.dart';
import 'package:pantry_core/utils/checklist_icons.dart';
import 'package:pantry_core/utils/color.dart';
import 'package:pantry_core/widgets/avif_image.dart';
import 'package:pantry/theme/app_theme.dart';
import 'package:pantry/widgets/markdown_editor.dart';
import 'form_components.dart';
import 'item_draft.dart';
import 'item_form_image.dart';
import 'price_input.dart';
import 'package:pantry/views/checklists/item_form_pickers.dart';
import 'package:pantry/views/checklists/item_form_fields.dart';

class _TrayShell extends StatelessWidget {
  final String label;
  final Widget child;

  const _TrayShell({required this.label, required this.child});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 13),
      decoration: AppSurfaces.of(context).card(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label.toUpperCase(),
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.6,
              color: cs.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }
}

class TargetListTray extends StatelessWidget {
  final List<ChecklistList> lists;
  final int? selectedId;
  final ValueChanged<int> onSelected;

  const TargetListTray({
    super.key,
    required this.lists,
    required this.selectedId,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return _TrayShell(
      label: m.checklists.pickListTitle,
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final list in lists)
            _TargetListChip(
              list: list,
              selected: list.id == selectedId,
              accent: parseHexColor(list.color) ?? cs.primary,
              onTap: () => onSelected(list.id),
            ),
        ],
      ),
    );
  }
}

class _TargetListChip extends StatelessWidget {
  final ChecklistList list;
  final bool selected;
  final Color accent;
  final VoidCallback onTap;

  const _TargetListChip({
    required this.list,
    required this.selected,
    required this.accent,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final surfaces = AppSurfaces.of(context);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(SurfaceRadius.chip),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
        decoration: selected
            ? surfaces.chip(tint: accent, selected: true)
            : surfaces.chip(),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(checklistIcon(list.icon), size: 16, color: accent),
            const SizedBox(width: 8),
            Text(
              list.name,
              style: TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w700,
                color: selected ? accent : cs.onSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CategoryTray extends StatelessWidget {
  final List<models.Category> categories;
  final int? selectedId;
  final ValueChanged<int?> onSelected;
  final Future<void> Function()? onRequestCreate;

  const CategoryTray({
    super.key,
    required this.categories,
    required this.selectedId,
    required this.onSelected,
    this.onRequestCreate,
  });

  @override
  Widget build(BuildContext context) {
    return _TrayShell(
      label: m.checklists.compose.chipCategory,
      child: CategoryChoices(
        categories: categories,
        selectedId: selectedId,
        onSelect: onSelected,
        onCreate: onRequestCreate,
      ),
    );
  }
}

/// Multi-select store tray: tapping a swatch toggles membership and keeps the
/// tray open. No "None" swatch — an empty selection means no stores.
class StoreTray extends StatelessWidget {
  final List<models.Store> stores;
  final Set<int> selectedIds;
  final ValueChanged<int> onToggle;
  final Future<void> Function()? onRequestCreate;

  const StoreTray({
    super.key,
    required this.stores,
    required this.selectedIds,
    required this.onToggle,
    this.onRequestCreate,
  });

  @override
  Widget build(BuildContext context) {
    return _TrayShell(
      label: m.checklists.compose.chipStore,
      child: StoreChoices(
        stores: stores,
        selectedIds: selectedIds,
        onToggle: onToggle,
        onCreate: onRequestCreate,
      ),
    );
  }
}

/// Multi-select label tray: tapping a swatch toggles membership and keeps the
/// tray open. No "None" swatch — an empty selection means no labels. Mirrors
/// [StoreTray].
class LabelTray extends StatelessWidget {
  final List<models.Label> labels;
  final Set<int> selectedIds;
  final ValueChanged<int> onToggle;
  final Future<void> Function()? onRequestCreate;

  const LabelTray({
    super.key,
    required this.labels,
    required this.selectedIds,
    required this.onToggle,
    this.onRequestCreate,
  });

  @override
  Widget build(BuildContext context) {
    return _TrayShell(
      label: m.checklists.compose.chipLabel,
      child: LabelChoices(
        labels: labels,
        selectedIds: selectedIds,
        onToggle: onToggle,
        onCreate: onRequestCreate,
      ),
    );
  }
}

class QuantityTray extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onMinus;
  final VoidCallback onPlus;

  const QuantityTray({
    super.key,
    required this.controller,
    required this.onChanged,
    required this.onMinus,
    required this.onPlus,
  });

  @override
  Widget build(BuildContext context) {
    return _TrayShell(
      label: m.checklists.compose.chipQuantity,
      child: QuantityStepper(
        controller: controller,
        onChanged: onChanged,
        onMinus: onMinus,
        onPlus: onPlus,
      ),
    );
  }
}

class PriceTray extends StatelessWidget {
  final PricesDraft draft;
  final List<models.Store> stores;
  final bool perStoreEnabled;
  final VoidCallback onChanged;

  const PriceTray({
    super.key,
    required this.draft,
    required this.stores,
    required this.perStoreEnabled,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return _TrayShell(
      label: m.checklists.price.label,
      child: ItemPricesEditor(
        draft: draft,
        stores: stores,
        perStoreEnabled: perStoreEnabled,
        onChanged: onChanged,
      ),
    );
  }
}

class DescriptionTray extends StatelessWidget {
  final String initialValue;
  final ValueChanged<String> onChanged;

  const DescriptionTray({
    super.key,
    required this.initialValue,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return _TrayShell(
      label: m.checklists.compose.chipDescription,
      child: MarkdownEditor(
        initialValue: initialValue,
        onChanged: onChanged,
        placeholder: m.checklists.compose.descHint,
        minHeight: 84,
        maxHeight: 220,
      ),
    );
  }
}

class TypeTray extends StatelessWidget {
  final ItemDraft draft;
  final VoidCallback onChanged;

  const TypeTray({super.key, required this.draft, required this.onChanged});

  void _set(ItemLifecycle lc) {
    draft.lifecycle = lc;
    onChanged();
  }

  @override
  Widget build(BuildContext context) {
    return _TrayShell(
      label: m.checklists.itemTypes.label,
      child: Column(
        children: [
          LifecyclePicker(value: draft.lifecycle, onChanged: _set),
          if (draft.lifecycle == ItemLifecycle.recurring) ...[
            const SizedBox(height: 12),
            RecurrenceInline(state: draft.recurrence, onChanged: onChanged),
          ],
        ],
      ),
    );
  }
}

class ImageTray extends StatelessWidget {
  final Uint8List? bytes;
  final NextcloudImagePick? remote;
  final VoidCallback onPick;
  final VoidCallback? onTakePhoto;
  final VoidCallback? onFromNextcloud;

  /// Given the Replace button's context, so the sources open from it.
  final ValueChanged<BuildContext> onReplace;
  final VoidCallback onRemove;

  const ImageTray({
    super.key,
    required this.bytes,
    this.remote,
    required this.onPick,
    this.onTakePhoto,
    this.onFromNextcloud,
    required this.onReplace,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final f = m.checklists.itemForm;
    final remote = this.remote;
    final bytes = this.bytes;
    final onlyDevice = onTakePhoto == null && onFromNextcloud == null;
    return _TrayShell(
      label: m.checklists.compose.chipImage,
      child: bytes == null && remote == null
          ? onlyDevice
                ? OutlinedButton.icon(
                    onPressed: onPick,
                    icon: const Icon(Icons.add_photo_alternate_outlined),
                    label: Text(f.addImage),
                  )
                : Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      if (onTakePhoto != null)
                        OutlinedButton.icon(
                          onPressed: onTakePhoto,
                          icon: const Icon(Icons.photo_camera_outlined),
                          label: Text(f.takePhoto),
                        ),
                      OutlinedButton.icon(
                        onPressed: onPick,
                        icon: const Icon(Icons.add_photo_alternate_outlined),
                        label: Text(
                          PlatformInfo.isDesktop
                              ? f.fromComputer
                              : f.fromDevice,
                        ),
                      ),
                      if (onFromNextcloud != null)
                        OutlinedButton.icon(
                          onPressed: onFromNextcloud,
                          icon: const Icon(Icons.cloud_outlined),
                          label: Text(f.fromNextcloud),
                        ),
                    ],
                  )
          : Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(SurfaceRadius.tile),
                  child: remote != null
                      ? Image(
                          image: nextcloudPickImage(remote, size: 128),
                          width: 64,
                          height: 64,
                          fit: BoxFit.cover,
                        )
                      : AvifMemoryImage(
                          bytes!,
                          width: 64,
                          height: 64,
                          fit: BoxFit.cover,
                        ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Wrap(
                    spacing: 8,
                    children: [
                      Builder(
                        builder: (button) => OutlinedButton.icon(
                          onPressed: () => onReplace(button),
                          icon: const Icon(Icons.swap_horiz, size: 16),
                          label: Text(m.checklists.itemForm.replaceImage),
                        ),
                      ),
                      OutlinedButton.icon(
                        onPressed: onRemove,
                        icon: const Icon(Icons.close, size: 16),
                        label: Text(m.checklists.itemForm.removeImage),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
