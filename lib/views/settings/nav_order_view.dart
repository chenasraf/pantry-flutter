import 'package:material_ui/material_ui.dart';
import 'package:pantry_core/utils/entity_icons.dart';
import 'package:provider/provider.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/list_kind.dart';
import 'package:pantry_core/models/nav_section.dart';
import 'package:pantry_core/services/prefs_service.dart';
import 'package:pantry_core/services/server_version_service.dart';
import 'package:pantry_core/utils/list_kind_strings.dart';
import 'package:pantry/views/checklists/switcher_widgets.dart'
    show listKindIcon;
import 'package:pantry/widgets/readable_width.dart';

class NavOrderView extends StatefulWidget {
  const NavOrderView({super.key});

  @override
  State<NavOrderView> createState() => _NavOrderViewState();
}

class _NavOrderViewState extends State<NavOrderView> {
  late List<NavSection> _order;

  @override
  void initState() {
    super.initState();
    _order = List.of(PrefsService.instance.navOrder);
  }

  String _label(NavSection s) => switch (s) {
    NavSection.checklists =>
      ServerFeature.listKinds ? m.nav.lists : m.nav.checklists,
    NavSection.inventories => ListKind.inventory.strings.title,
    NavSection.photoBoard => m.nav.photoBoard,
    NavSection.notesWall => m.nav.notesWall,
  };

  IconData _icon(NavSection s) => switch (s) {
    NavSection.checklists => EntityIcons.checklists,
    NavSection.inventories => listKindIcon(ListKind.inventory),
    NavSection.photoBoard => EntityIcons.photos,
    NavSection.notesWall => EntityIcons.notes,
  };

  Future<void> _onReorder(int oldIndex, int newIndex) async {
    setState(() {
      final item = _order.removeAt(oldIndex);
      _order.insert(newIndex, item);
    });
    await context.read<PrefsService>().setNavOrder(_order);
  }

  Future<void> _resetToDefault() async {
    final prefs = context.read<PrefsService>();
    setState(() => _order = List.of(kDefaultNavOrder));
    await prefs.setNavOrder(_order);
    for (final s in NavSection.values) {
      await prefs.setNavSectionEnabled(s, true);
    }
  }

  Future<void> _setEnabled(NavSection s, bool enabled) async {
    await context.read<PrefsService>().setNavSectionEnabled(s, enabled);
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final prefs = context.watch<PrefsService>();
    // The section whose "opens on app start" hint should show: the first one
    // in the current order that isn't hidden.
    final firstEnabled = _order.cast<NavSection?>().firstWhere(
      (s) => prefs.isNavSectionEnabled(s!),
      orElse: () => null,
    );
    final enabledCount = _order.where(prefs.isNavSectionEnabled).length;
    return Scaffold(
      appBar: AppBar(
        title: Text(m.settings.navOrderTitle),
        actions: [
          TextButton(
            onPressed: _resetToDefault,
            child: Text(m.settings.navOrderReset),
          ),
        ],
      ),
      body: ReadableWidth(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 8),
              child: Text(
                m.settings.navOrderBody,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
            Expanded(
              child: ReorderableListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 8),
                itemCount: _order.length,
                onReorderItem: _onReorder,
                itemBuilder: (context, i) {
                  final s = _order[i];
                  final enabled = prefs.isNavSectionEnabled(s);
                  final isDefault = s == firstEnabled;
                  // Keep at least one section visible: block turning off the
                  // last enabled one.
                  final canDisable = !enabled || enabledCount > 1;
                  return ListTile(
                    key: ValueKey(s.id),
                    leading: Icon(
                      _icon(s),
                      color: enabled ? null : theme.disabledColor,
                    ),
                    title: Text(
                      _label(s),
                      style: enabled
                          ? null
                          : TextStyle(color: theme.disabledColor),
                    ),
                    subtitle: isDefault
                        ? Text(
                            m.settings.navOrderDefaultHint,
                            style: TextStyle(color: theme.colorScheme.primary),
                          )
                        : null,
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Switch(
                          value: enabled,
                          onChanged: canDisable
                              ? (v) => _setEnabled(s, v)
                              : null,
                        ),
                        const SizedBox(width: 8),
                        ReorderableDragStartListener(
                          index: i,
                          child: const Icon(Icons.drag_handle),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
