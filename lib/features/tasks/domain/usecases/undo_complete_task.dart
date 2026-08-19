import 'package:task_manager/core/error/result.dart';
import 'package:task_manager/features/tasks/domain/entities/display_task.dart';
import 'package:task_manager/features/tasks/domain/repositories/task_repository.dart';

class UndoCompleteTask {
  const UndoCompleteTask(this._repository);

  final TaskRepository _repository;

  Future<Result<DisplayTask>> call({
    required String userId,
    required String taskId,
  }) {
    return _repository.setCompleted(
      userId: userId,
      taskId: taskId,
      isCompleted: false,
    );
  }
}
