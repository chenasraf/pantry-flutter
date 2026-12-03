import 'package:material_ui/material_ui.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/checklist.dart';
import 'package:pantry_core/utils/list_kind_strings.dart';
import 'package:pantry/utils/app_toast.dart';
import 'package:pantry/views/checklists/checklists_controller.dart';
import 'package:pantry/widgets/context_menu.dart';
import 'package:pantry/widgets/selection_bar.dart';

import 'switcher_trash_stage.dart';

/// The archived-lists view: a hidden second state that mirrors the trash view
/// but is never bulk-emptied (no "empty" button) or auto-purged. Tapping a tile
/// opens the archived list into the normal item view; swipe, the menu and a
/// selection offer Unarchive and Delete, which moves it to the trash.
class ArchiveStage extends StatefulWidget {
  final ChecklistsController controller;

  /// Whose archive is shown; each kind has its own.
  final ListKind kind;
  final VoidCallback onBack;

  const ArchiveStage({
    super.key,
    required this.controller,
    this.kind = ListKind.checklist,
    required this.onBack,
  });

  @override
  State<ArchiveStage> createState() => _ArchiveStageState();
}

class _ArchiveStageState extends State<ArchiveStage> {
  bool _loading = true;
  String? _error;
  final Set<int> _selected = {};

  bool get _canUnarchive => widget.controller.permissions.canEditLists;
  bool get _canDelete => widget.controller.permissions.canDeleteLists;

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
      await widget.controller.loadArchivedLists(kind: widget.kind);
    } catch (_) {
      if (!mounted) return;
      _error = m.checklists.failedToLoadArchivedLists;
    }
    if (!mounted) return;
    setState(() => _loading = false);
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final archived = widget.controller.archivedLists;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (_selected.isNotEmpty)
          ListSelectionHeader(
            count: _selected.length,
            onClose: () => setState(_selected.clear),
            onSelectAll: () => setState(
              () => _selected.addAll([for (final l in archived) l.id]),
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
                  widget.kind.strings.archiveTitle,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: cs.onSurface,
                  ),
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
        else if (archived.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: Center(
              child: Text(
                widget.kind.strings.archiveEmptyBody,
                style: TextStyle(color: cs.onSurfaceVariant),
                textAlign: TextAlign.center,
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
              itemCount: archived.length,
              separatorBuilder: (_, _) => const SizedBox(height: 8),
              itemBuilder: (_, i) {
                final list = archived[i];
                final selecting = _selected.isNotEmpty;
                final hasActions = _canUnarchive || _canDelete;
                return TrashedListTile(
                  key: ValueKey(list.id),
                  list: list,
                  glyph: Icons.archive_outlined,
                  selected: selecting ? _selected.contains(list.id) : null,
                  onTap: selecting
                      ? () => _toggle(list)
                      : () => _openList(list),
                  // A viewer can still browse an archived list's items, but
                  // gets nothing to do with it.
                  actions: !hasActions
                      ? null
                      : () => [
                          ContextMenuAction(
                            icon: Icons.check_circle_outline,
                            label: m.common.select,
                            onSelected: () => _toggle(list),
                          ),
                          if (_canUnarchive)
                            ContextMenuAction(
                              icon: Icons.unarchive_outlined,
                              label: m.checklists.unarchiveList,
                              onSelected: () => _unarchive([list]),
                            ),
                          if (_canDelete)
                            ContextMenuAction(
                              icon: Icons.delete_outline,
                              label: m.common.delete,
                              destructive: true,
                              onSelected: () => _delete([list]),
                            ),
                        ],
                  startActions: [
                    if (_canUnarchive)
                      listSwipeAction(
                        context,
                        icon: Icons.unarchive_outlined,
                        label: m.checklists.unarchiveList,
                        positive: true,
                        onPressed: () => _unarchive([list]),
                      ),
                  ],
                  endActions: [
                    if (_canDelete)
                      listSwipeAction(
                        context,
                        icon: Icons.delete_outline,
                        label: m.common.delete,
                        positive: false,
                        onPressed: () => _delete([list]),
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
    for (final l in widget.controller.archivedLists)
      if (_selected.contains(l.id)) l,
  ];

  SelectionActions _selectionActions() => SelectionActions(
    primary: [
      if (_canUnarchive)
        SelectionAction(
          icon: Icons.unarchive_outlined,
          label: m.checklists.unarchiveList,
          onTap: () => _unarchive(_picked()),
        ),
      if (_canDelete)
        SelectionAction(
          icon: Icons.delete_outline,
          label: m.common.delete,
          onTap: () => _delete(_picked()),
        ),
    ],
  );

  Future<void> _unarchive(List<ChecklistList> lists) async {
    setState(_selected.clear);
    try {
      for (final list in lists) {
        await widget.controller.unarchiveList(list);
      }
    } catch (_) {
      if (!mounted) return;
      showAppToast(
        message: m.checklists.unarchiveListFailed,
        kind: ToastKind.error,
      );
    }
    if (mounted) setState(() {});
  }

  /// Deleting from the archive moves the lists to the trash, so Undo brings
  /// them straight back here.
  Future<void> _delete(List<ChecklistList> lists) async {
    setState(_selected.clear);
    for (final list in lists) {
      await widget.controller.deleteArchivedList(list);
    }
    if (!mounted) return;
    setState(() {});
    showUndoToast(
      message: lists.length == 1
          ? widget.kind.strings.listMovedToTrash
          : m.checklists.listRemoved,
      undoLabel: m.checklists.undo,
      onUndo: () async {
        for (final list in lists) {
          await widget.controller.restoreList(list);
        }
        if (mounted) setState(() {});
      },
      undoFailedMessage: m.checklists.restoreFailed,
    );
  }
}
