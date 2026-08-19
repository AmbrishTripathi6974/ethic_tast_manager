import 'package:task_manager/core/error/result.dart';
import 'package:task_manager/features/tasks/domain/entities/display_task.dart';
import 'package:task_manager/features/tasks/domain/entities/task.dart';
import 'package:task_manager/features/tasks/domain/repositories/task_repository.dart';

class CreateTask {
  const CreateTask(this._repository);

  final TaskRepository _repository;

  Future<Result<DisplayTask>> call({
    required String userId,
    required String title,
    required String description,
    required TaskPriority priority,
    required DateTime dueDate,
  }) {
    return _repository.createTask(
      userId: userId,
      title: title,
      description: description,
      priority: priority,
      dueDate: dueDate,
    );
  }
}
