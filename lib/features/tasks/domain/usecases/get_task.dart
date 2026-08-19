import 'package:task_manager/core/error/result.dart';
import 'package:task_manager/features/tasks/domain/entities/display_task.dart';
import 'package:task_manager/features/tasks/domain/repositories/task_repository.dart';

class GetTask {
  const GetTask(this._repository);

  final TaskRepository _repository;

  Future<Result<DisplayTask?>> call(String taskId) {
    return _repository.getTask(taskId);
  }
}
