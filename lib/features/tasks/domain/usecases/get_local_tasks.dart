import 'package:task_manager/core/error/result.dart';
import 'package:task_manager/features/tasks/domain/entities/paged_tasks.dart';
import 'package:task_manager/features/tasks/domain/entities/task_query.dart';
import 'package:task_manager/features/tasks/domain/repositories/task_repository.dart';

class GetLocalTasks {
  const GetLocalTasks(this._repository);

  final TaskRepository _repository;

  Future<Result<PagedTasks>> call({
    required String userId,
    required String query,
    required TaskFilter filter,
    required TaskSort sort,
    required int offset,
    int limit = 30,
  }) {
    return _repository.getLocalTasksPage(
      userId: userId,
      query: query,
      filter: filter,
      sort: sort,
      offset: offset,
      limit: limit,
    );
  }
}
