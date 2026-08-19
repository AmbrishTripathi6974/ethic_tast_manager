import 'package:isar_community/isar.dart';
import 'package:task_manager/features/tasks/domain/entities/task.dart';

part 'task_collection.g.dart';

enum LocalSyncStatus { synced, pending, failed }

enum PendingOperation { none, create, update, delete }

@collection
class TaskCollection {
  Id isarId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String taskId;

  @Index()
  late String userId;

  @Index()
  late String title;
  late String description;

  @Index()
  @enumerated
  late TaskPriority priority;

  @Index()
  late DateTime dueDate;

  @Index()
  late bool isCompleted;

  @Index()
  late DateTime createdAt;
  late DateTime lastModifiedAt;

  @enumerated
  late LocalSyncStatus syncStatus;

  @enumerated
  late PendingOperation pendingOperation;
}
