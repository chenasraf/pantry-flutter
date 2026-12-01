import 'package:flutter/foundation.dart';

/// One of the account's Nextcloud Tasks lists a checklist can sync into.
@immutable
class TaskList {
  final int id;
  final String name;
  final String? color;

  /// Shared with the account by someone else.
  final bool shared;

  const TaskList({
    required this.id,
    required this.name,
    this.color,
    this.shared = false,
  });

  factory TaskList.fromJson(Map<String, dynamic> json) => TaskList(
    id: (json['id'] as num).toInt(),
    name: json['name'] as String? ?? '',
    color: json['color'] as String?,
    shared: json['shared'] as bool? ?? false,
  );
}

/// Which items a Tasks sync covers.
enum TaskSyncScope {
  all,

  /// Only items with a schedule.
  scheduled;

  static TaskSyncScope? parse(Object? value) {
    for (final scope in values) {
      if (scope.name == value) return scope;
    }
    return null;
  }
}

/// The current account's Tasks sync for one checklist. Sync is per member:
/// nothing here says anything about other members of the list.
@immutable
class TaskSync {
  final bool enabled;

  /// Null when sync is off, or when the task list is gone or no longer
  /// writable while [enabled] is still true.
  final TaskList? taskList;
  final TaskSyncScope? scope;

  /// Items the account took out of their Tasks by deleting the task.
  final Set<int> unlinkedItemIds;

  const TaskSync({
    this.enabled = false,
    this.taskList,
    this.scope,
    this.unlinkedItemIds = const {},
  });

  static const off = TaskSync();

  /// Sync is on, but its task list can no longer be written to.
  bool get taskListGone => enabled && taskList == null;

  factory TaskSync.fromJson(Map<String, dynamic> json) {
    final list = json['taskList'];
    return TaskSync(
      enabled: json['enabled'] as bool? ?? false,
      taskList: list is Map<String, dynamic> ? TaskList.fromJson(list) : null,
      scope: TaskSyncScope.parse(json['scope']),
      unlinkedItemIds: {
        for (final id in json['unlinkedItemIds'] as List? ?? const [])
          (id as num).toInt(),
      },
    );
  }
}
