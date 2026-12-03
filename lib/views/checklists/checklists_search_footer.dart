import 'package:material_ui/material_ui.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/checklist.dart';
import 'package:pantry_core/models/list_kind.dart';
import 'package:pantry_core/utils/text_direction.dart';
import 'package:pantry/widgets/search_highlight.dart';

/// What a search adds below its results: the archived matches, when the search
/// includes the archive, and the way out to every list.
class ChecklistsSearchFooter extends StatelessWidget {
  final List<ListItem> archived;

  /// Names each archived match's list, for a search across several.
  final String? Function(ListItem item)? listNameOf;
  final ValueChanged<ListItem> onOpenArchived;

  /// Null where there is no All view to widen the search into.
  final VoidCallback? onSearchAllLists;
  final ListKind kind;

  const ChecklistsSearchFooter({
    super.key,
    required this.archived,
    this.listNameOf,
    required this.onOpenArchived,
    required this.onSearchAllLists,
    required this.kind,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (archived.isNotEmpty) ...[
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(20, 16, 20, 4),
            child: Row(
              children: [
                Icon(
                  Icons.archive_outlined,
                  size: 16,
                  color: cs.onSurfaceVariant,
                ),
                const SizedBox(width: 8),
                Text(
                  m.checklists.search.archived,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: cs.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          for (final item in archived)
            ListTile(
              dense: true,
              contentPadding: const EdgeInsetsDirectional.symmetric(
                horizontal: 20,
              ),
              title: HighlightedText(
                item.name,
                textDirection: detectTextDirection(item.name),
                style: TextStyle(color: cs.onSurfaceVariant),
              ),
              subtitle: switch (listNameOf?.call(item)) {
                final name? => Text(name),
                null => null,
              },
              onTap: () => onOpenArchived(item),
            ),
        ],
        if (onSearchAllLists != null)
          SearchAllListsButton(kind: kind, onPressed: onSearchAllLists!),
      ],
    );
  }
}

/// Widens a search from one list to the section's All view.
class SearchAllListsButton extends StatelessWidget {
  final ListKind kind;
  final VoidCallback onPressed;

  /// Drawn as a filled button where it is the only way forward, when nothing
  /// in this list matched.
  final bool prominent;

  const SearchAllListsButton({
    super.key,
    required this.kind,
    required this.onPressed,
    this.prominent = false,
  });

  @override
  Widget build(BuildContext context) {
    final label = Text(
      kind == ListKind.inventory
          ? m.checklists.search.allInventories
          : m.checklists.search.allLists,
    );
    const icon = Icon(Icons.travel_explore);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Center(
        child: prominent
            ? FilledButton.tonalIcon(
                onPressed: onPressed,
                icon: icon,
                label: label,
              )
            : TextButton.icon(onPressed: onPressed, icon: icon, label: label),
      ),
    );
  }
}
