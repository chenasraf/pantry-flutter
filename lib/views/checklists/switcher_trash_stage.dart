import 'package:material_ui/material_ui.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/checklist.dart';
import 'package:pantry_core/services/server_version_service.dart';
import 'package:pantry_core/utils/checklist_icons.dart';
import 'package:pantry_core/utils/color.dart';
import 'package:pantry_core/utils/list_kind_strings.dart';
import 'package:pantry/theme/app_theme.dart';
import 'package:pantry/utils/app_toast.dart';
import 'package:pantry/views/checklists/checklists_controller.dart';
import 'package:pantry/views/checklists/swipe_reveal_row.dart';
import 'package:pantry/widgets/context_menu.dart';
import 'package:pantry/widgets/selection_bar.dart';

class TrashStage extends StatefulWidget {
  final ChecklistsController controller;

  /// Whose trash is shown; each kind has its own.
  final ListKind kind;
  final VoidCallback onBack;

  const TrashStage({
    super.key,
    required this.controller,
    this.kind = ListKind.checklist,
    required this.onBack,
  });

  @override
  State<TrashStage> createState() => _TrashStageState();
}

class _TrashStageState extends State<TrashStage> {
  bool _loading = true;
  String? _error;
  final Set<int> _selected = {};

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      await widget.controller.loadTrashedLists(kind: widget.kind);
    } catch (_) {
      if (!mounted) return;
      _error = m.checklists.failedToLoadTrash;
    }
    if (!mounted) return;
    setState(() => _loading = false);
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final trashed = widget.controller.trashedLists;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (_selected.isNotEmpty)
          ListSelectionHeader(
            count: _selected.length,
            onClose: () => setState(_selected.clear),
            onSelectAll: () => setState(
              () => _selected.addAll([for (final l in trashed) l.id]),
            ),
            actions: _selectionActions(),
          )
        else
          Padding(
            padding: const EdgeInsetsDirectional.only(bottom: 14),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: widget.onBack,
                ),
                const SizedBox(width: 4),
                Text(
                  ServerFeature.listKinds
                      ? widget.kind.strings.trashTitle
                      : m.checklists.listsTrashTitle,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: cs.onSurface,
                  ),
                ),
                const Spacer(),
                if (trashed.isNotEmpty)
                  TextButton.icon(
                    onPressed: _confirmEmpty,
                    icon: const Icon(Icons.delete_forever, size: 16),
                    label: Text(m.checklists.emptyTrash),
                  ),
              ],
            ),
          ),
        if (_loading)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 24),
            child: Center(child: CircularProgressIndicator()),
          )
        else if (_error != null)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: Column(
              children: [
                Text(_error!, textAlign: TextAlign.center),
                const SizedBox(height: 12),
                FilledButton(onPressed: _load, child: Text(m.common.retry)),
              ],
            ),
          )
        else if (trashed.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: Center(
              child: Text(
                ServerFeature.listKinds
                    ? widget.kind.strings.trashEmptyBody
                    : m.checklists.listTrashEmpty,
                style: TextStyle(color: cs.onSurfaceVariant),
              ),
            ),
          )
        else
          ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height * 0.5,
            ),
            child: ListView.separated(
              shrinkWrap: true,
              itemCount: trashed.length,
              separatorBuilder: (_, _) => const SizedBox(height: 8),
              itemBuilder: (_, i) {
                final list = trashed[i];
                final selecting = _selected.isNotEmpty;
                return TrashedListTile(
                  key: ValueKey(list.id),
                  list: list,
                  selected: selecting ? _selected.contains(list.id) : null,
                  // With the open capability a tap browses the list's items;
                  // without it there's nothing to open, so a tap offers the
                  // list's menu.
                  onTap: selecting
                      ? () => _toggle(list)
                      : ServerFeature.checklistTrashOpen
                      ? () => _openList(list)
                      : null,
                  actions: () => [
                    ContextMenuAction(
                      icon: Icons.check_circle_outline,
                      label: m.common.select,
                      onSelected: () => _toggle(list),
                    ),
                    ContextMenuAction(
                      icon: Icons.restore_from_trash,
                      label: m.checklists.restoreList,
                      onSelected: () => _restore([list]),
                    ),
                    ContextMenuAction(
                      icon: Icons.delete_forever,
                      label: m.checklists.permanentlyDeleteList,
                      destructive: true,
                      onSelected: () => _permanentlyDelete([list]),
                    ),
                  ],
                  startActions: [
                    listSwipeAction(
                      context,
                      icon: Icons.restore_from_trash,
                      label: m.checklists.restoreList,
                      positive: true,
                      onPressed: () => _restore([list]),
                    ),
                  ],
                  endActions: [
                    listSwipeAction(
                      context,
                      icon: Icons.delete_forever,
                      label: m.checklists.permanentlyDeleteList,
                      positive: false,
                      onPressed: () => _permanentlyDelete([list]),
                    ),
                  ],
                );
              },
            ),
          ),
        if (_selected.isNotEmpty && selectionActionsAtBottom(context))
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: SelectionBar(actions: _selectionActions()),
          ),
      ],
    );
  }

  Future<void> _openList(ChecklistList list) async {
    Navigator.pop(context);
    await widget.controller.selectList(list);
  }

  void _toggle(ChecklistList list) => setState(() {
    if (!_selected.remove(list.id)) _selected.add(list.id);
  });

  List<ChecklistList> _picked() => [
    for (final l in widget.controller.trashedLists)
      if (_selected.contains(l.id)) l,
  ];

  SelectionActions _selectionActions() => SelectionActions(
    primary: [
      SelectionAction(
        icon: Icons.restore_from_trash,
        label: m.checklists.restoreList,
        onTap: () => _restore(_picked()),
      ),
      SelectionAction(
        icon: Icons.delete_forever,
        label: m.checklists.permanentlyDeleteList,
        onTap: () => _permanentlyDelete(_picked()),
      ),
    ],
  );

  Future<void> _restore(List<ChecklistList> lists) async {
    setState(_selected.clear);
    try {
      for (final list in lists) {
        await widget.controller.restoreList(list);
      }
    } catch (_) {
      if (!mounted) return;
      showAppToast(message: m.checklists.restoreFailed, kind: ToastKind.error);
    }
    if (mounted) setState(() {});
  }

  Future<void> _permanentlyDelete(List<ChecklistList> lists) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          lists.length == 1
              ? m.checklists.permanentlyDeleteConfirm
              : m.checklists.permanentlyDeleteListsConfirm(lists.length),
        ),
        content: Text(m.checklists.permanentlyDeleteConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(m.common.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(m.checklists.permanentlyDeleteList),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    setState(_selected.clear);
    try {
      for (final list in lists) {
        await widget.controller.permanentlyDeleteList(list);
      }
    } catch (_) {
      if (!mounted) return;
      showAppToast(
        message: m.checklists.removeListFailed,
        kind: ToastKind.error,
      );
    }
    if (mounted) setState(() {});
  }

  Future<void> _confirmEmpty() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(m.checklists.emptyTrashConfirm),
        content: Text(
          ServerFeature.listKinds
              ? widget.kind.strings.emptyTrashBody
              : m.checklists.emptyTrashConfirmBody,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(m.common.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(m.checklists.emptyTrash),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    try {
      await widget.controller.emptyListsTrash(kind: widget.kind);
      if (mounted) setState(() {});
    } catch (_) {
      if (!mounted) return;
      showAppToast(
        message: m.checklists.emptyTrashFailed,
        kind: ToastKind.error,
      );
    }
  }
}

/// A swipe action on a trashed or archived list: bringing it back on one
/// side, deleting it on the other.
SwipeAction listSwipeAction(
  BuildContext context, {
  required IconData icon,
  required String label,
  required bool positive,
  required VoidCallback onPressed,
}) {
  final cs = Theme.of(context).colorScheme;
  final tint = positive
      ? AppSurfaces.of(context).success
      : SwipeActionColors.delete;
  return SwipeAction(
    icon: icon,
    label: label,
    tint: tint,
    background: Color.alphaBlend(tint.withValues(alpha: 0.18), cs.surface),
    carriesRow: true,
    onPressed: onPressed,
  );
}

/// The stage header while lists are selected: close, the count, Select all,
/// and with a pointer the actions themselves. With touch the actions sit in a
/// [SelectionBar] under the lists instead.
class ListSelectionHeader extends StatelessWidget {
  final int count;
  final VoidCallback onClose;
  final VoidCallback onSelectAll;
  final SelectionActions actions;

  const ListSelectionHeader({
    super.key,
    required this.count,
    required this.onClose,
    required this.onSelectAll,
    required this.actions,
  });

  @override
  Widget build(BuildContext context) {
    final parts = SelectionAppBarParts(
      context: context,
      countLabel: m.common.selected(count),
      onClose: onClose,
      onSelectAll: onSelectAll,
      onClear: onClose,
      actions: actions,
    );
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: 14),
      child: Row(
        children: [
          parts.leading,
          const SizedBox(width: 4),
          Expanded(child: parts.title),
          ...parts.actions,
        ],
      ),
    );
  }
}

/// A trashed or archived list. Swipe, long-press, right-click and its ⋮ reach
/// the same actions; while lists are being selected, [selected] is set and a
/// tap picks it.
class TrashedListTile extends StatelessWidget {
  final ChecklistList list;

  /// Opens the list, or picks it while selecting. Null opens the menu where
  /// tapped, for a list with nothing to open.
  final VoidCallback? onTap;

  /// The list's menu; null when the viewer can do nothing with it, leaving
  /// [glyph] in place of the ⋮.
  final List<ContextMenuAction> Function()? actions;
  final List<SwipeAction> startActions;
  final List<SwipeAction> endActions;

  /// Whether the list is picked, while selecting; null otherwise.
  final bool? selected;
  final IconData glyph;

  const TrashedListTile({
    super.key,
    required this.list,
    required this.onTap,
    this.actions,
    this.startActions = const [],
    this.endActions = const [],
    this.selected,
    this.glyph = Icons.delete_outline,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final surfaces = AppSurfaces.of(context);
    final tint = parseHexColor(list.color) ?? cs.onSurfaceVariant;
    final selecting = selected != null;
    final menu = actions;

    final Widget trailing;
    if (selecting) {
      trailing = Padding(
        padding: const EdgeInsetsDirectional.only(end: 6),
        child: Icon(
          selected! ? Icons.check_circle : Icons.radio_button_unchecked,
          color: selected! ? cs.primary : cs.onSurfaceVariant,
        ),
      );
    } else if (menu != null) {
      trailing = SizedBox(
        width: 36,
        height: 36,
        child: ContextMenuButton(actions: menu, color: cs.onSurfaceVariant),
      );
    } else {
      trailing = Padding(
        padding: const EdgeInsetsDirectional.only(end: 9),
        child: Icon(glyph, color: cs.onSurfaceVariant, size: 18),
      );
    }

    Widget tile = Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        onTapUp: onTap == null && menu != null
            ? (d) => showContextMenu(
                context,
                position: d.globalPosition,
                actions: menu(),
              )
            : null,
        child: Container(
          padding: const EdgeInsetsDirectional.only(
            start: 13,
            end: 4,
            top: 12,
            bottom: 12,
          ),
          decoration: surfaces.row(),
          child: Row(
            children: [
              Opacity(
                opacity: 0.75,
                child: Container(
                  width: 42,
                  height: 42,
                  decoration: surfaces.iconTile(tint),
                  child: Icon(checklistIcon(list.icon), color: tint, size: 21),
                ),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Text(
                  list.name,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: cs.onSurface.withValues(alpha: 0.75),
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              trailing,
            ],
          ),
        ),
      ),
    );

    if (selecting || menu == null) return tile;
    tile = SwipeRevealRow(
      hoverWithPointer: false,
      startActions: startActions,
      endActions: endActions,
      child: tile,
    );
    return ClipRRect(
      borderRadius: BorderRadius.circular(SurfaceRadius.card),
      child: ContextMenuArea(actions: menu, child: tile),
    );
  }
}
