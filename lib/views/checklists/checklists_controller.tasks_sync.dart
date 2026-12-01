part of 'checklists_controller.dart';

extension ChecklistsControllerTasksSync on ChecklistsController {
  /// Whether [item] is one this member took out of their Tasks by deleting
  /// its task, so it can be synced back. Never true for other members: the
  /// sync, and its unlinked items, are each member's own.
  bool canSyncToTasks(ListItem item) =>
      !isSoftView &&
      _taskSync.enabled &&
      _taskSyncListId == item.listId &&
      _taskSync.unlinkedItemIds.contains(item.id);

  /// Fetched each time the list opens rather than cached: deleting a task in
  /// Tasks, or restoring it from the calendar trash, changes what is unlinked
  /// without Pantry hearing about it.
  Future<void> _loadTaskSync(ChecklistList list) async {
    if (_taskSyncListId != list.id) {
      _taskSync = TaskSync.off;
      _taskSyncListId = null;
    }
    if (!ServerFeature.tasksSync ||
        !list.kind.isChecklist ||
        isAllListsId(list.id) ||
        list.id < 0) {
      return;
    }
    try {
      final sync = await TaskSyncService.instance.get(houseId, list.id);
      if (_currentList?.id != list.id) return;
      setTaskSync(list.id, sync);
    } catch (_) {
      // Without it, items just don't offer "Sync to Tasks".
    }
  }

  void setTaskSync(int listId, TaskSync sync) {
    _taskSync = sync;
    _taskSyncListId = listId;
    notifyListeners();
  }

  Future<void> syncItemToTasks(ListItem item) async {
    try {
      final sync = await TaskSyncService.instance.relink(
        houseId,
        item.listId,
        item.id,
      );
      if (_taskSyncListId == item.listId) setTaskSync(item.listId, sync);
      showAppToast(
        message: m.checklists.tasksSync.relinked(item.name),
        kind: ToastKind.success,
      );
    } catch (_) {
      showAppToast(
        message: m.checklists.tasksSync.relinkFailed,
        kind: ToastKind.error,
      );
    }
  }
}
