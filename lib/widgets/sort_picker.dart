import 'package:material_ui/material_ui.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry/widgets/adaptive_panel.dart';

typedef SortOption = ({String key, String label});

/// The label of [selected] among [options], for a "Sort: …" row or tooltip
/// that shows the current sort before the picker opens.
String sortLabelOf(List<SortOption> options, String selected) =>
    options.where((o) => o.key == selected).firstOrNull?.label ?? '';

/// The sort picker every sortable screen opens from the button at
/// [anchorContext], placed by [showAdaptivePanel].
/// Resolves to the key picked, or null when it was dismissed or the current
/// sort picked again.
Future<String?> showSortPicker(
  BuildContext anchorContext, {
  required List<SortOption> options,
  required String selected,
  String? title,
}) async {
  final heading = title ?? m.checklists.sortTooltip;
  Widget panel(BuildContext context) => _SortPanel(
    title: heading,
    options: options,
    selected: selected,
    onPick: (key) => Navigator.of(context).pop(key),
  );
  final picked = await showAdaptivePanel<String>(
    anchorContext,
    popoverWidth: 260,
    builder: panel,
  );
  return picked == selected ? null : picked;
}

class _SortPanel extends StatelessWidget {
  final String title;
  final List<SortOption> options;
  final String selected;
  final ValueChanged<String> onPick;

  const _SortPanel({
    required this.title,
    required this.options,
    required this.selected,
    required this.onPick,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 16, 4),
            child: Text(
              title,
              style: theme.textTheme.titleSmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          for (final option in options)
            ListTile(
              dense: true,
              title: Text(
                option.label,
                style: option.key == selected
                    ? const TextStyle(fontWeight: FontWeight.w700)
                    : null,
              ),
              trailing: option.key == selected
                  ? const Icon(Icons.check, size: 20)
                  : null,
              onTap: () => onPick(option.key),
            ),
        ],
      ),
    );
  }
}

/// A toolbar sort button: its tooltip names the current sort, and it opens
/// [showSortPicker] anchored to itself.
class SortButton extends StatelessWidget {
  final List<SortOption> options;
  final String selected;
  final ValueChanged<String> onSorted;
  final Color? color;
  final double? size;

  const SortButton({
    super.key,
    required this.options,
    required this.selected,
    required this.onSorted,
    this.color,
    this.size,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(Icons.sort, color: color, size: size),
      tooltip: '${m.checklists.sortTooltip}: ${sortLabelOf(options, selected)}',
      onPressed: () async {
        final picked = await showSortPicker(
          context,
          options: options,
          selected: selected,
        );
        if (picked != null) onSorted(picked);
      },
    );
  }
}
