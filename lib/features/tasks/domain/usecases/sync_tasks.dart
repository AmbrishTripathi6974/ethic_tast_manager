import 'package:task_manager/core/error/result.dart';
import 'package:task_manager/features/tasks/domain/repositories/task_repository.dart';

class SyncTasks {
  const SyncTasks(this._repository);

  final TaskRepository _repository;

  Future<Result<void>> call(String userId, {bool force = false}) {
    return _repository.syncTasks(userId, force: force);
  }
}
