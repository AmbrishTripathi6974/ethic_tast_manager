import 'package:task_manager/core/error/result.dart';
import 'package:task_manager/features/tasks/domain/entities/display_task.dart';
import 'package:task_manager/features/tasks/domain/entities/task.dart';
import 'package:task_manager/features/tasks/domain/repositories/task_repository.dart';

class UpdateTask {
  const UpdateTask(this._repository);

  final TaskRepository _repository;

  Future<Result<DisplayTask>> call({
    required String userId,
    required Task task,
  }) {
    return _repository.updateTask(userId: userId, task: task);
  }
}
