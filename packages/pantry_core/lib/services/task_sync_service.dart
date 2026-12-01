import 'package:pantry_core/models/task_sync.dart';
import 'package:pantry_core/services/api_client.dart';

/// The current account's sync of checklists into Nextcloud Tasks. Online
/// only: each call reads or changes the account's own task lists on the
/// server, which nothing on the device can stand in for.
class TaskSyncService {
  TaskSyncService._();
  static final TaskSyncService instance = TaskSyncService._();

  String _syncPath(int houseId, int listId) =>
      '/houses/$houseId/lists/$listId/tasks-sync';

  /// The account's task lists it can write to. Empty without the Tasks or
  /// Calendar app; a new task list can still be made.
  Future<List<TaskList>> getTaskLists() =>
      ApiClient.instance.get<List<dynamic>, List<TaskList>>(
        '/tasks/lists',
        fromJson: (data) => [
          for (final row in data)
            TaskList.fromJson(row as Map<String, dynamic>),
        ],
      );

  Future<TaskSync> get(int houseId, int listId) =>
      ApiClient.instance.get<Map<String, dynamic>, TaskSync>(
        _syncPath(houseId, listId),
        fromJson: TaskSync.fromJson,
      );

  /// Turns sync on, or changes its task list or [scope]. A null [taskListId]
  /// makes a new task list named [newTaskListName].
  Future<TaskSync> enable(
    int houseId,
    int listId, {
    required int? taskListId,
    String? newTaskListName,
    required TaskSyncScope scope,
  }) => ApiClient.instance.put<Map<String, dynamic>, TaskSync>(
    _syncPath(houseId, listId),
    body: {
      'taskListId': taskListId,
      if (taskListId == null) 'newTaskListName': ?newTaskListName,
      'scope': scope.name,
    },
    fromJson: TaskSync.fromJson,
  );

  /// Puts an item the account unlinked, by deleting its task, back into
  /// their task list.
  Future<TaskSync> relink(int houseId, int listId, int itemId) =>
      ApiClient.instance.post<Map<String, dynamic>, TaskSync>(
        '/houses/$houseId/lists/$listId/items/$itemId/tasks-sync',
        fromJson: TaskSync.fromJson,
      );

  /// Turns sync off. The synced tasks are removed, or with [keepTasks] left in
  /// Tasks as the account's own.
  Future<TaskSync> disable(int houseId, int listId, {bool keepTasks = false}) =>
      ApiClient.instance.deleteWithResult<Map<String, dynamic>, TaskSync>(
        _syncPath(houseId, listId),
        body: {'keepTasks': keepTasks},
        fromJson: TaskSync.fromJson,
      );
}
