import 'package:material_ui/material_ui.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/checklist.dart';
import 'package:pantry_core/utils/list_kind_strings.dart';
import 'package:pantry/theme/app_theme.dart';
import 'package:pantry/utils/item_modal_route.dart';
import 'package:pantry/views/checklists/item_form_fields.dart';

/// Opens a category, label, store or custom field form the way item forms
/// open: a page on a narrow window, a centred dialog on a wide one. Resolves
/// to what the form closes with.
Future<T?> openCatalogForm<T>(BuildContext context, Widget form) =>
    Navigator.of(context).push<T>(itemModalRoute(context, form));

/// The layout every catalog form shares: a title bar (with ✕ when shown as a
/// dialog, and Delete when [onDelete] is given), the [children] scrolling
/// above, and Cancel and Save docked at the foot.
class CatalogFormPage extends StatelessWidget {
  final String title;
  final List<Widget> children;

  /// Null while there's nothing valid to save, which disables Save.
  final VoidCallback? onSave;
  final bool saving;
  final VoidCallback? onDelete;

  const CatalogFormPage({
    super.key,
    required this.title,
    required this.children,
    required this.onSave,
    this.saving = false,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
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
        title: Text(title),
        actions: [
          if (onDelete case final delete?)
            IconButton(
              icon: Icon(Icons.delete_outline, color: cs.error),
              tooltip: m.common.delete,
              onPressed: saving ? null : delete,
            ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              children: children,
            ),
          ),
          DockedSaveBar(
            onCancel: saving ? null : () => Navigator.of(context).maybePop(),
            onSave: saving ? null : onSave,
            saving: saving,
            label: m.common.save,
          ),
        ],
      ),
    );
  }
}

/// A live preview of the entry's icon, colour and name as it is edited.
class CatalogFormPreview extends StatelessWidget {
  final String name;
  final IconData icon;
  final Color color;

  const CatalogFormPreview({
    super.key,
    required this.name,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        children: [
          Container(
            width: 54,
            height: 54,
            decoration: AppSurfaces.of(context).iconTile(color, bordered: true),
            child: Icon(icon, color: color, size: 26),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Text(
              name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w800,
                color: cs.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// A small caps heading over a group of form controls.
class CatalogFormSection extends StatelessWidget {
  final String text;

  const CatalogFormSection(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(2, 20, 0, 10),
      child: Text(
        text.toUpperCase(),
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.6,
          color: cs.onSurfaceVariant,
        ),
      ),
    );
  }
}

/// Picks one of [icons] by key.
class CatalogIconPicker extends StatelessWidget {
  final Map<String, IconData> icons;
  final String selected;
  final ValueChanged<String> onSelected;

  const CatalogIconPicker({
    super.key,
    required this.icons,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [
        for (final MapEntry(key: key, value: icon) in icons.entries)
          InkWell(
            onTap: () => onSelected(key),
            borderRadius: BorderRadius.circular(SurfaceRadius.chip),
            child: Container(
              width: 46,
              height: 46,
              decoration: key == selected
                  ? AppSurfaces.of(context).chip(selected: true)
                  : null,
              child: Icon(
                icon,
                size: 22,
                color: key == selected ? cs.primary : cs.onSurfaceVariant,
              ),
            ),
          ),
      ],
    );
  }
}

/// Picks one of [colors], given as `#rrggbb`.
class CatalogColorPicker extends StatelessWidget {
  final List<String> colors;
  final String selected;
  final ValueChanged<String> onSelected;

  const CatalogColorPicker({
    super.key,
    required this.colors,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        for (final hex in colors)
          GestureDetector(
            onTap: () => onSelected(hex),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: catalogColor(hex),
                shape: BoxShape.circle,
                border: hex == selected
                    ? Border.all(color: cs.primary, width: 3)
                    : Border.all(color: cs.outlineVariant),
              ),
              child: hex == selected
                  ? const Icon(Icons.check, size: 20, color: Colors.white)
                  : null,
            ),
          ),
      ],
    );
  }
}

/// [hex] (`#rrggbb`) as a colour.
Color catalogColor(String hex) =>
    Color(int.parse(hex.replaceFirst('#', ''), radix: 16) | 0xFF000000);

/// The scope picker of a category, label or custom field: every list, or
/// one. A scope whose list hasn't loaded shows as global until it does,
/// while [value] keeps the real scope for saving.
class CatalogScopeField extends StatelessWidget {
  final String label;
  final String globalLabel;
  final List<ChecklistList> lists;
  final int? value;
  final ValueChanged<int?> onChanged;

  const CatalogScopeField({
    super.key,
    required this.label,
    required this.globalLabel,
    required this.lists,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final shown = value == null || lists.any((l) => l.id == value)
        ? value
        : null;
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: DropdownButtonFormField<int?>(
        key: ValueKey(shown),
        initialValue: shown,
        isExpanded: true,
        decoration: InputDecoration(labelText: label),
        items: [
          DropdownMenuItem<int?>(value: null, child: Text(globalLabel)),
          for (final list in lists)
            DropdownMenuItem<int?>(
              value: list.id,
              child: Text(
                scopedListName(list, lists),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
        ],
        onChanged: onChanged,
      ),
    );
  }
}
