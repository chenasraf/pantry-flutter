import 'package:material_ui/material_ui.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/checklist.dart';
import 'package:pantry_core/utils/checklist_icons.dart';
import 'package:pantry_core/utils/color.dart';
import 'package:pantry_core/utils/list_kind_strings.dart';
import 'package:pantry/theme/app_theme.dart';
import 'package:pantry/widgets/adaptive_panel.dart';

/// Which entries a catalog screen (categories, labels, custom fields) shows
/// by the list each is scoped to: everything, only the global ones, or one
/// list's own together with the global ones it also offers.
class ListScope {
  /// The list in view, or null for everything and for global only.
  final int? listId;
  final bool globalOnly;

  const ListScope._(this.listId, this.globalOnly);

  static const everything = ListScope._(null, false);
  static const global = ListScope._(null, true);
  const ListScope.list(int this.listId) : globalOnly = false;

  /// Where a screen opened from [listId] starts: that list, or everything
  /// when it was opened from all lists or from Settings.
  factory ListScope.openedFrom(int? listId) =>
      listId == null ? everything : ListScope.list(listId);

  /// Whether an entry scoped to [entryListId] (null for global) is shown.
  bool shows(int? entryListId) {
    if (globalOnly) return entryListId == null;
    return listId == null || entryListId == null || entryListId == listId;
  }

  @override
  bool operator ==(Object other) =>
      other is ListScope &&
      other.listId == listId &&
      other.globalOnly == globalOnly;

  @override
  int get hashCode => Object.hash(listId, globalOnly);
}

/// The control beside a catalog screen's search field that picks its
/// [ListScope], naming the current one.
class ListScopeButton extends StatelessWidget {
  final List<ChecklistList> lists;
  final ListScope value;
  final ValueChanged<ListScope> onChanged;

  const ListScopeButton({
    super.key,
    required this.lists,
    required this.value,
    required this.onChanged,
  });

  String _label(ListScope scope) {
    if (scope.globalOnly) return m.common.scopeGlobalOnly;
    final list = lists.where((l) => l.id == scope.listId).firstOrNull;
    if (list != null) return scopedListName(list, lists);
    return m.common.scopeEverything;
  }

  /// The option's list icon in the list's colour, as the switcher shows it;
  /// everything and global only take the all-lists and globe icons.
  (IconData, Color) _look(BuildContext context, ListScope scope) {
    final list = lists.where((l) => l.id == scope.listId).firstOrNull;
    final tint =
        parseHexColor(list?.color) ?? Theme.of(context).colorScheme.primary;
    final icon = list != null
        ? checklistIcon(list.icon)
        : scope.globalOnly
        ? Icons.public
        : allListsIcon;
    return (icon, tint);
  }

  Widget _glyph(BuildContext context, ListScope scope) {
    final (icon, tint) = _look(context, scope);
    return Container(
      width: 36,
      height: 36,
      decoration: AppSurfaces.of(context).iconTile(tint),
      child: Icon(icon, color: tint, size: 19),
    );
  }

  Future<void> _pick(BuildContext context) async {
    final options = [
      ListScope.everything,
      ListScope.global,
      for (final list in lists) ListScope.list(list.id),
    ];
    final picked = await showAdaptivePanel<ListScope>(
      context,
      builder: (panel) => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 16, 4),
            child: Text(
              m.common.scopeFilter,
              style: Theme.of(panel).textTheme.titleSmall,
            ),
          ),
          for (final option in options)
            ListTile(
              leading: _glyph(panel, option),
              title: Text(
                _label(option),
                style: option == value
                    ? const TextStyle(fontWeight: FontWeight.w700)
                    : null,
              ),
              trailing: option == value
                  ? const Icon(Icons.check, size: 20)
                  : null,
              onTap: () => Navigator.of(panel).pop(option),
            ),
          const SizedBox(height: 8),
        ],
      ),
    );
    if (picked != null && picked != value) onChanged(picked);
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: OutlinedButton.icon(
        onPressed: () => _pick(context),
        icon: Builder(
          builder: (context) {
            final (icon, tint) = _look(context, value);
            return Icon(icon, size: 18, color: tint);
          },
        ),
        label: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 140),
          child: Text(_label(value), overflow: TextOverflow.ellipsis),
        ),
      ),
    );
  }
}
