import 'package:task_manager/features/tasks/domain/entities/task.dart';

enum SyncUiStatus { synced, pending, failed }

class DisplayTask {
  const DisplayTask({required this.task, required this.syncStatus});

  final Task task;
  final SyncUiStatus syncStatus;
}
