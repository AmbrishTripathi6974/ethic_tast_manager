import 'package:task_manager/core/error/result.dart';
import 'package:task_manager/features/tasks/domain/entities/display_task.dart';
import 'package:task_manager/features/tasks/domain/entities/paged_tasks.dart';
import 'package:task_manager/features/tasks/domain/entities/task.dart';
import 'package:task_manager/features/tasks/domain/entities/task_query.dart';

abstract class TaskRepository {
  Future<Result<PagedTasks>> getLocalTasksPage({
    required String userId,
    required String query,
    required TaskFilter filter,
    required TaskSort sort,
    required int offset,
    int limit = 30,
  });

  Future<Result<DisplayTask?>> getTask(String taskId);

  Future<Result<DisplayTask>> createTask({
    required String userId,
    required String title,
    required String description,
    required TaskPriority priority,
    required DateTime dueDate,
  });

  Future<Result<DisplayTask>> updateTask({
    required String userId,
    required Task task,
  });

  Future<Result<void>> deleteTask({
    required String userId,
    required String taskId,
  });

  Future<Result<DisplayTask>> toggleCompletion({
    required String userId,
    required String taskId,
  });

  Future<Result<DisplayTask>> setCompleted({
    required String userId,
    required String taskId,
    required bool isCompleted,
  });

  Future<Result<void>> syncTasks(String userId, {bool force = false});
}
