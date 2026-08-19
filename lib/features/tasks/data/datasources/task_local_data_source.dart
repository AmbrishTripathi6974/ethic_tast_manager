import 'package:isar_community/isar.dart';
import 'package:task_manager/features/tasks/data/models/task_collection.dart';
import 'package:task_manager/features/tasks/domain/entities/task_query.dart';

class TaskLocalDataSource {
  TaskLocalDataSource(this._isar);

  final Isar _isar;

  Future<List<TaskCollection>> getVisibleTasksPage({
    required String userId,
    required String query,
    required TaskFilter filter,
    required TaskSort sort,
    required int offset,
    required int limit,
  }) {
    final needle = query.trim();
    final filtered = _filtered(userId: userId, needle: needle, filter: filter);
    final sorted = switch ((filter, sort)) {
      (TaskFilter.completed, TaskSort.dueDate) => filtered.sortByDueDate(),
      (TaskFilter.completed, TaskSort.priority) =>
        filtered.sortByPriorityDesc(),
      (_, TaskSort.dueDate) => filtered.sortByCreatedAtDesc().thenByDueDate(),
      (_, TaskSort.priority) =>
        filtered.sortByCreatedAtDesc().thenByPriorityDesc(),
    };
    return sorted.offset(offset).limit(limit).findAll();
  }

  QueryBuilder<TaskCollection, TaskCollection, QAfterFilterCondition>
  _filtered({
    required String userId,
    required String needle,
    required TaskFilter filter,
  }) {
    final base = _isar.taskCollections
        .filter()
        .userIdEqualTo(userId)
        .not()
        .pendingOperationEqualTo(PendingOperation.delete);

    final byStatus = switch (filter) {
      TaskFilter.all => base,
      TaskFilter.completed => base.isCompletedEqualTo(true),
      TaskFilter.pending => base.isCompletedEqualTo(false),
    };

    if (needle.isEmpty) {
      return byStatus;
    }
    return byStatus.titleContains(needle, caseSensitive: false);
  }

  Future<List<String>> getSyncedTaskIds(String userId) {
    return _isar.taskCollections
        .filter()
        .userIdEqualTo(userId)
        .pendingOperationEqualTo(PendingOperation.none)
        .taskIdProperty()
        .findAll();
  }

  Future<List<TaskCollection>> getByTaskIds(List<String> ids) {
    if (ids.isEmpty) {
      return Future.value(const []);
    }
    return _isar.taskCollections
        .filter()
        .anyOf(ids, (q, id) => q.taskIdEqualTo(id))
        .findAll();
  }

  Future<List<TaskCollection>> getPendingTasks(String userId) {
    return _isar.taskCollections
        .filter()
        .userIdEqualTo(userId)
        .not()
        .pendingOperationEqualTo(PendingOperation.none)
        .findAll();
  }

  Future<TaskCollection?> getByTaskId(String taskId) {
    return _isar.taskCollections.filter().taskIdEqualTo(taskId).findFirst();
  }

  Future<void> upsert(TaskCollection collection) {
    return _isar.writeTxn(() => _isar.taskCollections.put(collection));
  }

  Future<void> upsertAll(List<TaskCollection> collections) {
    if (collections.isEmpty) {
      return Future.value();
    }
    return _isar.writeTxn(() => _isar.taskCollections.putAll(collections));
  }

  Future<void> deleteByTaskId(String taskId) async {
    await _isar.writeTxn(() async {
      await _isar.taskCollections.filter().taskIdEqualTo(taskId).deleteAll();
    });
  }

  Future<void> deleteByTaskIds(List<String> ids) async {
    if (ids.isEmpty) {
      return;
    }
    await _isar.writeTxn(() async {
      for (final id in ids) {
        await _isar.taskCollections.filter().taskIdEqualTo(id).deleteAll();
      }
    });
  }

  Future<void> deleteByIsarId(Id id) {
    return _isar.writeTxn(() => _isar.taskCollections.delete(id));
  }
}
