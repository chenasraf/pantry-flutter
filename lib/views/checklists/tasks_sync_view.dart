import 'package:flutter/material.dart';

import 'package:pantry_core/i18n.dart';
import 'package:pantry_core/models/checklist.dart';
import 'package:pantry_core/models/task_sync.dart';
import 'package:pantry_core/services/task_sync_service.dart';
import 'package:pantry_core/utils/color.dart';
import 'package:pantry_core/utils/platform_info.dart';
import 'package:pantry_core/utils/text_direction.dart';
import 'package:pantry/utils/app_toast.dart';

import 'form_components.dart';

/// Open the current account's Tasks sync settings for checklist [list]: a
/// dialog on desktop, a sheet on a phone. [onChanged] gets the sync as it
/// stands after the member turns it on, changes it or turns it off.
Future<void> showTasksSync(
  BuildContext context, {
  required int houseId,
  required ChecklistList list,
  ValueChanged<TaskSync>? onChanged,
}) {
  final view = TasksSyncView(
    houseId: houseId,
    list: list,
    onChanged: onChanged,
  );
  if (PlatformInfo.isDesktopHost) {
    return showDialog<void>(
      context: context,
      builder: (_) => Dialog(
        clipBehavior: Clip.antiAlias,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: view,
        ),
      ),
    );
  }
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (context) => Padding(
      padding: EdgeInsetsDirectional.only(
        bottom: MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: view,
    ),
  );
}

class TasksSyncView extends StatefulWidget {
  const TasksSyncView({
    super.key,
    required this.houseId,
    required this.list,
    this.onChanged,
  });

  final int houseId;
  final ChecklistList list;
  final ValueChanged<TaskSync>? onChanged;

  @override
  State<TasksSyncView> createState() => _TasksSyncViewState();
}

class _TasksSyncViewState extends State<TasksSyncView> {
  final _service = TaskSyncService.instance;
  late final TextEditingController _newName = TextEditingController(
    text: widget.list.name,
  );

  bool _loading = true;
  bool _busy = false;
  bool _turningOff = false;
  bool _keepTasks = false;
  TaskSync _current = TaskSync.off;
  List<TaskList> _taskLists = const [];

  /// The picked task list; null is "New task list".
  int? _taskListId;
  TaskSyncScope _scope = TaskSyncScope.all;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _newName.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final (sync, lists) = await (
        _service.get(widget.houseId, widget.list.id),
        _service.getTaskLists(),
      ).wait;
      if (!mounted) return;
      final syncedId = sync.taskList?.id;
      setState(() {
        _current = sync;
        _taskLists = lists;
        _scope = sync.scope ?? TaskSyncScope.all;
        _taskListId = lists.any((l) => l.id == syncedId) ? syncedId : null;
        _loading = false;
      });
    } catch (_) {
      if (!mounted) return;
      showAppToast(
        message: m.checklists.tasksSync.loadFailed,
        kind: ToastKind.error,
      );
      Navigator.of(context).pop();
    }
  }

  bool get _canSave =>
      !_loading &&
      !_busy &&
      (_taskListId != null || _newName.text.trim().isNotEmpty);

  Future<void> _run(Future<TaskSync> Function() call, String done) async {
    setState(() => _busy = true);
    try {
      final sync = await call();
      widget.onChanged?.call(sync);
      showAppToast(message: done, kind: ToastKind.success);
      if (mounted) Navigator.of(context).pop();
    } catch (_) {
      showAppToast(
        message: m.checklists.tasksSync.saveFailed,
        kind: ToastKind.error,
      );
      if (mounted) setState(() => _busy = false);
    }
  }

  void _save() {
    if (!_canSave) return;
    _run(
      () => _service.enable(
        widget.houseId,
        widget.list.id,
        taskListId: _taskListId,
        newTaskListName: _newName.text.trim(),
        scope: _scope,
      ),
      m.checklists.tasksSync.turnedOn,
    );
  }

  void _turnOff() => _run(
    () =>
        _service.disable(widget.houseId, widget.list.id, keepTasks: _keepTasks),
    m.checklists.tasksSync.turnedOff,
  );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final s = m.checklists.tasksSync;
    return SingleChildScrollView(
      padding: const EdgeInsetsDirectional.fromSTEB(20, 8, 20, 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(s.title, style: theme.textTheme.titleLarge),
          const SizedBox(height: 16),
          if (_loading)
            const Padding(
              padding: EdgeInsetsDirectional.symmetric(vertical: 32),
              child: Center(child: CircularProgressIndicator()),
            )
          else if (_turningOff)
            ..._offForm(theme)
          else
            ..._settingsForm(theme),
          const SizedBox(height: 20),
          _actions(),
        ],
      ),
    );
  }

  TextStyle? _hintStyle(ThemeData theme) => theme.textTheme.bodySmall?.copyWith(
    color: theme.colorScheme.onSurfaceVariant,
  );

  List<Widget> _settingsForm(ThemeData theme) {
    final s = m.checklists.tasksSync;
    final cs = theme.colorScheme;
    return [
      Text(s.hint, style: _hintStyle(theme)),
      if (_current.taskListGone) ...[
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsetsDirectional.all(12),
          decoration: BoxDecoration(
            color: cs.errorContainer,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Icon(Icons.warning_amber_rounded, color: cs.onErrorContainer),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  s.taskListGone,
                  style: TextStyle(color: cs.onErrorContainer),
                ),
              ),
            ],
          ),
        ),
      ],
      const SizedBox(height: 16),
      LabeledFieldCard(
        label: s.taskList,
        child: DropdownButtonFormField<int?>(
          initialValue: _taskListId,
          isExpanded: true,
          decoration: const InputDecoration(
            isDense: true,
            border: InputBorder.none,
          ),
          items: [
            DropdownMenuItem<int?>(
              value: null,
              child: Row(
                children: [
                  Icon(Icons.add, size: 20, color: cs.primary),
                  const SizedBox(width: 10),
                  Text(s.newTaskList),
                ],
              ),
            ),
            for (final l in _taskLists)
              DropdownMenuItem<int?>(
                value: l.id,
                child: Row(
                  children: [
                    Icon(
                      Icons.circle,
                      size: 12,
                      color: parseHexColor(l.color) ?? cs.primary,
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        l.name,
                        overflow: TextOverflow.ellipsis,
                        textDirection: detectTextDirection(l.name),
                      ),
                    ),
                  ],
                ),
              ),
          ],
          onChanged: _busy ? null : (id) => setState(() => _taskListId = id),
        ),
      ),
      if (_taskListId == null) ...[
        const SizedBox(height: 12),
        LabeledFieldCard(
          label: s.newName,
          child: TextField(
            controller: _newName,
            textDirection: detectTextDirection(_newName.text),
            enabled: !_busy,
            decoration: const InputDecoration(
              isDense: true,
              border: InputBorder.none,
            ),
            onChanged: (_) => setState(() {}),
          ),
        ),
      ],
      const SizedBox(height: 12),
      LabeledFieldCard(
        label: s.scope,
        child: RadioGroup<TaskSyncScope>(
          groupValue: _scope,
          onChanged: (v) {
            if (v != null && !_busy) setState(() => _scope = v);
          },
          child: _RadioOptions([
            RadioListTile<TaskSyncScope>(
              contentPadding: EdgeInsetsDirectional.zero,
              value: TaskSyncScope.all,
              title: Text(s.scopeAll),
            ),
            RadioListTile<TaskSyncScope>(
              contentPadding: EdgeInsetsDirectional.zero,
              value: TaskSyncScope.scheduled,
              title: Text(s.scopeScheduled),
            ),
          ]),
        ),
      ),
    ];
  }

  List<Widget> _offForm(ThemeData theme) {
    final s = m.checklists.tasksSync;
    return [
      LabeledFieldCard(
        label: s.offQuestion,
        child: RadioGroup<bool>(
          groupValue: _keepTasks,
          onChanged: (v) {
            if (v != null && !_busy) setState(() => _keepTasks = v);
          },
          child: _RadioOptions([
            RadioListTile<bool>(
              contentPadding: EdgeInsetsDirectional.zero,
              value: false,
              title: Text(s.removeTasks),
            ),
            RadioListTile<bool>(
              contentPadding: EdgeInsetsDirectional.zero,
              value: true,
              title: Text(s.keepTasks),
            ),
          ]),
        ),
      ),
      const SizedBox(height: 8),
      Text(
        _keepTasks ? s.keepTasksHint : s.removeTasksHint,
        style: _hintStyle(theme),
      ),
    ];
  }

  Widget _actions() {
    final s = m.checklists.tasksSync;
    final cs = Theme.of(context).colorScheme;
    final spinner = _busy
        ? const SizedBox.square(
            dimension: 16,
            child: CircularProgressIndicator(strokeWidth: 2),
          )
        : null;
    if (_turningOff) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          TextButton(
            onPressed: _busy ? null : () => setState(() => _turningOff = false),
            child: Text(s.back),
          ),
          const SizedBox(width: 8),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: cs.error,
              foregroundColor: cs.onError,
            ),
            onPressed: _busy ? null : _turnOff,
            icon: spinner,
            label: Text(s.turnOff),
          ),
        ],
      );
    }
    return Row(
      children: [
        if (_current.enabled)
          TextButton(
            style: TextButton.styleFrom(foregroundColor: cs.error),
            onPressed: _busy ? null : () => setState(() => _turningOff = true),
            child: Text(s.turnOff),
          ),
        const Spacer(),
        TextButton(
          onPressed: _busy ? null : () => Navigator.of(context).pop(),
          child: Text(s.cancel),
        ),
        const SizedBox(width: 8),
        FilledButton.icon(
          onPressed: _canSave ? _save : null,
          icon: spinner,
          label: Text(_current.enabled ? s.save : s.turnOn),
        ),
      ],
    );
  }
}

/// Radio tiles on a [LabeledFieldCard]. The card paints its own background,
/// which would hide the tiles' ink without a Material of their own above it.
class _RadioOptions extends StatelessWidget {
  const _RadioOptions(this.children);

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Material(
    type: MaterialType.transparency,
    child: Column(children: children),
  );
}
