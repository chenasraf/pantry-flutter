import 'package:material_ui/material_ui.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/services/server_version_service.dart';
import 'package:pantry_core/utils/list_kind_strings.dart';

import 'checklists_controller.dart';

/// On a checklist or inventory: the templates whose items its add box
/// suggests. Templates attached to every list show in the hint, not as chips,
/// since they can't be detached here.
class ListTemplatesField extends StatelessWidget {
  final ChecklistsController controller;
  final List<int> templateIds;
  final List<int> everyListTemplateIds;
  final ValueChanged<List<int>> onChanged;

  const ListTemplatesField({
    super.key,
    required this.controller,
    required this.templateIds,
    required this.everyListTemplateIds,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final templates = [
      for (final t in controller.sortedListsOfKind(ListKind.template))
        if (t.id > 0) t,
    ];
    final everyListNames = [
      for (final t in templates)
        if (everyListTemplateIds.contains(t.id)) t.name,
    ].join(', ');
    return _AttachmentSection(
      label: m.templates.attachedLabel,
      hint: everyListNames.isEmpty
          ? m.templates.attachedHint
          : m.templates.attachedEveryListHint(everyListNames),
      placeholder: m.templates.attachedPlaceholder,
      options: [
        for (final t in templates)
          if (!everyListTemplateIds.contains(t.id)) (id: t.id, label: t.name),
      ],
      selected: templateIds,
      onChanged: onChanged,
    );
  }
}

/// On a template: the checklists and inventories whose add box suggests its
/// items, or every one of them.
class TemplateListsField extends StatelessWidget {
  final ChecklistsController controller;
  final TemplateLists value;
  final ValueChanged<TemplateLists> onChanged;

  const TemplateListsField({
    super.key,
    required this.controller,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    // Templates never attach to templates. Each option names its kind, since
    // a checklist and an inventory can share a name.
    final options = [
      for (final kind in [ListKind.checklist, ListKind.inventory])
        for (final l in controller.sortedListsOfKind(kind))
          if (l.id > 0)
            (
              id: l.id,
              label: m.templates.listWithKind(l.name, kind.strings.name),
            ),
    ];
    return _AttachmentSection(
      label: m.templates.suggestInLabel,
      hint: m.templates.suggestInHint,
      placeholder: m.templates.suggestInPlaceholder,
      leading: SwitchListTile(
        contentPadding: EdgeInsetsDirectional.zero,
        title: Text(m.templates.everyList),
        value: value.everyList,
        onChanged: (on) => onChanged(value.copyWith(everyList: on)),
      ),
      trailing: ServerFeature.templateUpdateItems
          ? _LearnModeSection(value: value, onChanged: onChanged)
          : ServerFeature.templateLearnItems
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                SwitchListTile(
                  contentPadding: EdgeInsetsDirectional.zero,
                  title: Text(m.templates.learnItems),
                  value: value.learnItems,
                  onChanged: (on) => onChanged(value.copyWith(learnItems: on)),
                ),
                Text(
                  m.templates.learnItemsHint,
                  style: TextStyle(
                    fontSize: 12,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            )
          : null,
      options: value.everyList ? null : options,
      selected: value.listIds,
      onChanged: (ids) => onChanged(value.copyWith(listIds: ids)),
    );
  }
}

/// Whether the template takes items from its lists: never, new ones only, or
/// new ones and later edits to them, with the details those edits may change.
class _LearnModeSection extends StatelessWidget {
  final TemplateLists value;
  final ValueChanged<TemplateLists> onChanged;

  const _LearnModeSection({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final hintStyle = TextStyle(fontSize: 12, color: cs.onSurfaceVariant);
    final mode = value.learnMode;
    final hint = switch (mode) {
      TemplateLearnMode.off => null,
      TemplateLearnMode.add => m.templates.learnItemsHint,
      TemplateLearnMode.update => m.templates.updateItemsHint,
    };
    final updated = TemplateUpdateField.values.where(value.updates).length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: 16),
        Text(
          m.templates.learnLabel.toUpperCase(),
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.6,
            color: cs.onSurfaceVariant,
          ),
        ),
        RadioGroup<TemplateLearnMode>(
          groupValue: mode,
          onChanged: (v) {
            if (v != null) onChanged(value.withLearnMode(v));
          },
          child: Column(
            children: [
              for (final option in TemplateLearnMode.values)
                RadioListTile<TemplateLearnMode>(
                  contentPadding: EdgeInsetsDirectional.zero,
                  value: option,
                  title: Text(switch (option) {
                    TemplateLearnMode.off => m.templates.learnOff,
                    TemplateLearnMode.add => m.templates.learnItems,
                    TemplateLearnMode.update => m.templates.updateItems,
                  }),
                ),
            ],
          ),
        ),
        if (hint != null) Text(hint, style: hintStyle),
        if (mode == TemplateLearnMode.update)
          ExpansionTile(
            tilePadding: EdgeInsetsDirectional.zero,
            childrenPadding: EdgeInsetsDirectional.zero,
            shape: const Border(),
            collapsedShape: const Border(),
            title: Text(m.templates.updateFieldsLabel),
            subtitle: Text(
              updated == TemplateUpdateField.values.length
                  ? m.templates.updateFieldsAll
                  : m.templates.updateFieldsSome(updated),
              style: hintStyle,
            ),
            children: [
              for (final field in TemplateUpdateField.values)
                CheckboxListTile(
                  contentPadding: EdgeInsetsDirectional.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                  dense: true,
                  title: Text(_fieldLabel(field)),
                  value: value.updates(field),
                  onChanged: (on) =>
                      onChanged(value.withUpdated(field, on ?? false)),
                ),
            ],
          ),
      ],
    );
  }

  static String _fieldLabel(TemplateUpdateField field) {
    final f = m.templates.updateFields;
    return switch (field) {
      TemplateUpdateField.quantity => f.quantity,
      TemplateUpdateField.category => f.category,
      TemplateUpdateField.description => f.description,
      TemplateUpdateField.stores => f.stores,
      TemplateUpdateField.prices => f.prices,
      TemplateUpdateField.labels => f.labels,
      TemplateUpdateField.barcode => f.barcode,
      TemplateUpdateField.image => f.image,
      TemplateUpdateField.customFields => f.customFields,
      TemplateUpdateField.recurrence => f.recurrence,
      TemplateUpdateField.stock => f.stock,
    };
  }
}

class _AttachmentSection extends StatelessWidget {
  final String label;
  final String hint;
  final String placeholder;
  final Widget? leading;
  final Widget? trailing;

  /// Null hides the chips.
  final List<({int id, String label})>? options;
  final List<int> selected;
  final ValueChanged<List<int>> onChanged;

  const _AttachmentSection({
    required this.label,
    required this.hint,
    required this.placeholder,
    this.leading,
    this.trailing,
    required this.options,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final options = this.options;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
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
        ?leading,
        if (options != null) ...[
          const SizedBox(height: 10),
          if (options.isEmpty)
            Text(placeholder, style: TextStyle(color: cs.onSurfaceVariant))
          else
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final o in options)
                  FilterChip(
                    label: Text(o.label),
                    selected: selected.contains(o.id),
                    onSelected: (on) => onChanged([
                      for (final id in selected)
                        if (id != o.id) id,
                      if (on) o.id,
                    ]),
                  ),
              ],
            ),
        ],
        const SizedBox(height: 8),
        Text(hint, style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant)),
        ?trailing,
      ],
    );
  }
}
