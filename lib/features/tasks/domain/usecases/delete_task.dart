import 'package:task_manager/core/error/result.dart';
import 'package:task_manager/features/tasks/domain/repositories/task_repository.dart';

class DeleteTask {
  const DeleteTask(this._repository);

  final TaskRepository _repository;

  Future<Result<void>> call({required String userId, required String taskId}) {
    return _repository.deleteTask(userId: userId, taskId: taskId);
  }
}
