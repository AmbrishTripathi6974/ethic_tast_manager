import 'package:isar_community/isar.dart';
import 'package:task_manager/features/tasks/data/models/task_collection.dart';
import 'package:task_manager/features/tasks/domain/entities/display_task.dart';
import 'package:task_manager/features/tasks/domain/entities/task.dart';

abstract final class TaskMapper {
  static Task toDomain(TaskCollection collection) {
    return Task(
      id: collection.taskId,
      title: collection.title,
      description: collection.description,
      priority: collection.priority,
      dueDate: collection.dueDate,
      isCompleted: collection.isCompleted,
      createdAt: collection.createdAt,
    );
  }

  static DisplayTask toDisplay(TaskCollection collection) {
    return DisplayTask(
      task: toDomain(collection),
      syncStatus: switch (collection.syncStatus) {
        LocalSyncStatus.synced => SyncUiStatus.synced,
        LocalSyncStatus.pending => SyncUiStatus.pending,
        LocalSyncStatus.failed => SyncUiStatus.failed,
      },
    );
  }

  static TaskCollection toCollection({
    required Task task,
    required String userId,
    required DateTime lastModifiedAt,
    required LocalSyncStatus syncStatus,
    required PendingOperation pendingOperation,
    Id? isarId,
  }) {
    return TaskCollection()
      ..isarId = isarId ?? Isar.autoIncrement
      ..taskId = task.id
      ..userId = userId
      ..title = task.title
      ..description = task.description
      ..priority = task.priority
      ..dueDate = task.dueDate
      ..isCompleted = task.isCompleted
      ..createdAt = task.createdAt
      ..lastModifiedAt = lastModifiedAt
      ..syncStatus = syncStatus
      ..pendingOperation = pendingOperation;
  }
}
