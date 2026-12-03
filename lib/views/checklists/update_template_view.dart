import 'package:material_ui/material_ui.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/checklist.dart';
import 'package:pantry_core/models/custom_field.dart';
import 'package:pantry_core/models/stock.dart';
import 'package:pantry_core/utils/price.dart';
import 'package:pantry_core/utils/rrule.dart';
import 'package:pantry_core/utils/template_update_strings.dart';
import 'package:pantry_core/utils/text_direction.dart';
import 'package:pantry/utils/app_toast.dart';
import 'package:pantry/views/custom_fields/item_custom_fields_display.dart';
import 'package:pantry/widgets/adaptive_panel.dart';

import 'checklists_controller.dart';

/// Copies details of a list item onto the item of the same name in one of
/// its list's templates. [updates] are the templates the member can update,
/// as the server previewed them; the member picks one when there are several,
/// then ticks the details to copy. Resolves to whether a template changed.
/// A dialog on a wide window, a bottom sheet on a narrow one.
Future<bool?> showUpdateTemplate(
  BuildContext context,
  ChecklistsController controller,
  ListItem item,
  List<TemplateItemUpdate> updates,
) {
  final view = UpdateTemplateView(
    controller: controller,
    item: item,
    updates: updates,
  );
  return showSheetOrDialog<bool>(
    context,
    maxWidth: 520,
    maxHeight: 640,
    builder: (_) => view,
  );
}

class UpdateTemplateView extends StatefulWidget {
  final ChecklistsController controller;
  final ListItem item;
  final List<TemplateItemUpdate> updates;

  const UpdateTemplateView({
    super.key,
    required this.controller,
    required this.item,
    required this.updates,
  });

  @override
  State<UpdateTemplateView> createState() => _UpdateTemplateViewState();
}

class _UpdateTemplateViewState extends State<UpdateTemplateView> {
  TemplateItemUpdate? _chosen;
  final Set<TemplateUpdateField> _selected = {};
  bool _submitting = false;

  bool get _canGoBack => widget.updates.length > 1 && _chosen != null;

  @override
  void initState() {
    super.initState();
    if (widget.updates.length == 1) _choose(widget.updates.single);
  }

  void _choose(TemplateItemUpdate update) {
    _chosen = update;
    _selected
      ..clear()
      ..addAll(update.fields);
  }

  Future<void> _submit() async {
    final chosen = _chosen;
    if (chosen == null || _selected.isEmpty || _submitting) return;
    setState(() => _submitting = true);
    try {
      await widget.controller.updateTemplateItemFrom(
        widget.item,
        templateId: chosen.template.id,
        fields: [
          for (final f in chosen.fields)
            if (_selected.contains(f)) f,
        ],
      );
      showAppToast(message: m.templates.updated(chosen.template.name));
      if (mounted) Navigator.of(context).pop(true);
    } catch (e) {
      debugPrint('[UpdateTemplate] Failed to update: $e');
      showAppToast(message: m.templates.updateFailed, kind: ToastKind.error);
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final chosen = _chosen;
    return Material(
      color: Colors.transparent,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(8, 8, 16, 4),
            child: Row(
              children: [
                if (_canGoBack)
                  IconButton(
                    icon: const Icon(Icons.arrow_back),
                    tooltip: m.templates.back,
                    onPressed: _submitting
                        ? null
                        : () => setState(() => _chosen = null),
                  )
                else
                  const SizedBox(width: 12),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    m.templates.updateTemplate,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: cs.onSurface,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Flexible(
            child: chosen == null
                ? _buildPick(context)
                : _buildReview(context, chosen),
          ),
          if (chosen != null && chosen.fields.isNotEmpty)
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 16, 16),
              child: FilledButton(
                onPressed: _submitting || _selected.isEmpty ? null : _submit,
                child: _submitting
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2.4),
                      )
                    : Text(m.templates.updateDetails(_selected.length)),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildPick(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return ListView(
      shrinkWrap: true,
      padding: const EdgeInsetsDirectional.only(bottom: 16),
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(24, 4, 24, 8),
          child: Text(
            m.templates.updatePickHint(widget.item.name),
            style: TextStyle(color: cs.onSurfaceVariant),
          ),
        ),
        for (final update in widget.updates)
          ListTile(
            contentPadding: const EdgeInsetsDirectional.symmetric(
              horizontal: 24,
            ),
            title: Text(update.template.name),
            subtitle: Text(
              update.fields.isEmpty
                  ? m.templates.updateNothing
                  : m.templates.updateDiffering(update.fields.length),
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => setState(() => _choose(update)),
          ),
      ],
    );
  }

  Widget _buildReview(BuildContext context, TemplateItemUpdate chosen) {
    final cs = Theme.of(context).colorScheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(24, 4, 24, 8),
          child: Text(
            chosen.fields.isEmpty
                ? m.templates.updateNothingIn(chosen.template.name)
                : m.templates.updateSummary(chosen.template.name),
            style: TextStyle(color: cs.onSurfaceVariant),
          ),
        ),
        if (chosen.fields.isNotEmpty)
          Flexible(
            child: ListView(
              shrinkWrap: true,
              children: [
                for (final field in chosen.fields)
                  CheckboxListTile(
                    value: _selected.contains(field),
                    onChanged: _submitting
                        ? null
                        : (on) => setState(() {
                            if (on ?? false) {
                              _selected.add(field);
                            } else {
                              _selected.remove(field);
                            }
                          }),
                    controlAffinity: ListTileControlAffinity.leading,
                    contentPadding: const EdgeInsetsDirectional.symmetric(
                      horizontal: 16,
                    ),
                    title: Text(field.label),
                    subtitle: _Change(
                      before: _describe(context, field, chosen.item),
                      after: _describe(context, field, widget.item),
                    ),
                  ),
              ],
            ),
          )
        else
          const SizedBox(height: 16),
      ],
    );
  }

  /// [field] of [item] as a short line of text, or `null` when it is empty.
  String? _describe(
    BuildContext context,
    TemplateUpdateField field,
    ListItem item,
  ) {
    final controller = widget.controller;
    String? joined(Iterable<String> parts) {
      final list = [
        for (final p in parts)
          if (p.trim().isNotEmpty) p.trim(),
      ];
      return list.isEmpty ? null : list.join(', ');
    }

    return switch (field) {
      TemplateUpdateField.quantity => joined([item.quantity ?? '']),
      TemplateUpdateField.category =>
        controller.categories[item.categoryId]?.name,
      TemplateUpdateField.description => joined([
        (item.description ?? '').replaceAll(RegExp(r'\s+'), ' '),
      ]),
      TemplateUpdateField.stores => joined([
        for (final s in controller.storesFor(item)) s.name,
      ]),
      TemplateUpdateField.prices => joined([
        for (final p in item.prices) p.formatted ?? '',
      ]),
      TemplateUpdateField.labels => joined([
        for (final l in controller.labelsFor(item)) l.name,
      ]),
      TemplateUpdateField.barcode => joined([item.barcode ?? '']),
      TemplateUpdateField.image =>
        item.imageFileId == null ? null : m.templates.updateHasImage,
      TemplateUpdateField.customFields => _describeFields(context, item),
      TemplateUpdateField.recurrence => _describeRecurrence(item),
      TemplateUpdateField.stock => _describeStock(item),
    };
  }

  String? _describeFields(BuildContext context, ListItem item) {
    final defs = {for (final d in widget.controller.customFieldDefs) d.id: d};
    final localizations = MaterialLocalizations.of(context);
    final parts = <String>[];
    for (final v in item.customFields) {
      final def = defs[v.fieldId];
      if (def == null) continue;
      if (def.type == FieldType.checkbox) {
        if (v.valueBool) parts.add(def.name);
      } else if (formatFieldValue(def, v, localizations) case final value?) {
        parts.add(m.templates.updateFieldValue(def.name, value));
      }
    }
    return parts.isEmpty ? null : parts.join(', ');
  }

  String _describeRecurrence(ListItem item) {
    final f = m.checklists.itemForm;
    final rrule = item.rrule ?? '';
    if (rrule.isNotEmpty) return '${f.typeRecurring} · ${formatRrule(rrule)}';
    return item.deleteOnDone ? f.typeOnce : f.typeStaple;
  }

  String? _describeStock(ListItem item) {
    final target = item.target?.trim() ?? '';
    final reorderPoint = item.reorderPoint?.trim() ?? '';
    final shelfLife = item.shelfLifeDays;
    final parts = [
      switch (item.stockMode) {
        StockMode.count => m.stock.compose.count,
        StockMode.level => m.stock.compose.level,
        null => '',
      },
      if (target.isNotEmpty) m.stock.compose.targetValue(target),
      if (reorderPoint.isNotEmpty) m.templates.updateReorderPoint(reorderPoint),
      if (shelfLife != null && shelfLife > 0)
        m.stock.expiry.chipKeeps(shelfLife),
    ].where((p) => p.isNotEmpty);
    return parts.isEmpty ? null : parts.join(' · ');
  }
}

/// A detail's value on the template, then on this item.
class _Change extends StatelessWidget {
  final String? before;
  final String? after;

  const _Change({required this.before, required this.after});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    Widget value(String? text, {required bool current}) {
      final shown = text ?? m.templates.updateEmpty;
      return Flexible(
        child: Text(
          shown,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          textDirection: detectTextDirection(shown),
          style: TextStyle(
            color: current ? cs.onSurface : cs.onSurfaceVariant,
            fontStyle: text == null ? FontStyle.italic : null,
            decoration: current ? null : TextDecoration.lineThrough,
          ),
        ),
      );
    }

    return Row(
      children: [
        value(before, current: false),
        Padding(
          padding: const EdgeInsetsDirectional.symmetric(horizontal: 6),
          child: Icon(
            Icons.arrow_forward,
            size: 14,
            color: cs.onSurfaceVariant,
          ),
        ),
        value(after, current: true),
      ],
    );
  }
}
