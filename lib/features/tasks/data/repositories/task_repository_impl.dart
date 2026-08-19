import 'package:task_manager/core/connectivity/connectivity_service.dart';
import 'package:task_manager/core/error/exception_mapper.dart';
import 'package:task_manager/core/error/failures.dart';
import 'package:task_manager/core/error/result.dart';
import 'package:task_manager/features/tasks/data/datasources/task_local_data_source.dart';
import 'package:task_manager/features/tasks/data/datasources/task_remote_data_source.dart';
import 'package:task_manager/features/tasks/data/mappers/task_mapper.dart';
import 'package:task_manager/features/tasks/data/models/task_collection.dart';
import 'package:task_manager/features/tasks/data/sync/sync_service.dart';
import 'package:task_manager/features/tasks/domain/entities/display_task.dart';
import 'package:task_manager/features/tasks/domain/entities/paged_tasks.dart';
import 'package:task_manager/features/tasks/domain/entities/task.dart';
import 'package:task_manager/features/tasks/domain/entities/task_query.dart';
import 'package:task_manager/features/tasks/domain/repositories/task_repository.dart';
import 'package:uuid/uuid.dart';

class TaskRepositoryImpl implements TaskRepository {
  TaskRepositoryImpl({
    required TaskLocalDataSource local,
    required TaskRemoteDataSource remote,
    required ConnectivityService connectivity,
    required SyncService syncService,
    Uuid uuid = const Uuid(),
  }) : _local = local,
       _remote = remote,
       _connectivity = connectivity,
       _syncService = syncService,
       _uuid = uuid;

  final TaskLocalDataSource _local;
  final TaskRemoteDataSource _remote;
  final ConnectivityService _connectivity;
  final SyncService _syncService;
  final Uuid _uuid;

  @override
  Future<Result<PagedTasks>> getLocalTasksPage({
    required String userId,
    required String query,
    required TaskFilter filter,
    required TaskSort sort,
    required int offset,
    int limit = 30,
  }) async {
    try {
      final rows = await _local.getVisibleTasksPage(
        userId: userId,
        query: query,
        filter: filter,
        sort: sort,
        offset: offset,
        limit: limit + 1,
      );
      final hasMore = rows.length > limit;
      final page = hasMore ? rows.sublist(0, limit) : rows;
      return Success(
        PagedTasks(
          items: page.map(TaskMapper.toDisplay).toList(),
          hasMore: hasMore,
        ),
      );
    } catch (error) {
      return Err(mapException(error));
    }
  }

  @override
  Future<Result<DisplayTask?>> getTask(String taskId) async {
    try {
      final row = await _local.getByTaskId(taskId);
      if (row == null || row.pendingOperation == PendingOperation.delete) {
        return const Success(null);
      }
      return Success(TaskMapper.toDisplay(row));
    } catch (error) {
      return Err(mapException(error));
    }
  }

  @override
  Future<Result<DisplayTask>> createTask({
    required String userId,
    required String title,
    required String description,
    required TaskPriority priority,
    required DateTime dueDate,
  }) async {
    try {
      final now = DateTime.now().toUtc();
      final task = Task(
        id: _uuid.v4(),
        title: title.trim(),
        description: description.trim(),
        priority: priority,
        dueDate: dueDate,
        isCompleted: false,
        createdAt: now,
      );
      final collection = TaskMapper.toCollection(
        task: task,
        userId: userId,
        lastModifiedAt: now,
        syncStatus: LocalSyncStatus.pending,
        pendingOperation: PendingOperation.create,
      );
      await _local.upsert(collection);
      await _tryPush(userId, collection);
      return Success(TaskMapper.toDisplay(collection));
    } catch (error) {
      return Err(mapException(error));
    }
  }

  @override
  Future<Result<DisplayTask>> updateTask({
    required String userId,
    required Task task,
  }) async {
    try {
      final existing = await _local.getByTaskId(task.id);
      if (existing == null) {
        return const Err(CacheFailure('Task was not found locally.'));
      }
      if (existing.isCompleted) {
        return const Err(CacheFailure('Completed tasks cannot be edited.'));
      }
      existing
        ..title = task.title.trim()
        ..description = task.description.trim()
        ..priority = task.priority
        ..dueDate = task.dueDate;
      return _saveExisting(userId: userId, existing: existing);
    } catch (error) {
      return Err(mapException(error));
    }
  }

  @override
  Future<Result<void>> deleteTask({
    required String userId,
    required String taskId,
  }) async {
    try {
      final existing = await _local.getByTaskId(taskId);
      if (existing == null) {
        return const Success(null);
      }
      if (existing.pendingOperation == PendingOperation.create) {
        await _local.deleteByIsarId(existing.isarId);
        await _syncService.refreshUiStatus();
        return const Success(null);
      }
      existing
        ..syncStatus = LocalSyncStatus.pending
        ..pendingOperation = PendingOperation.delete
        ..lastModifiedAt = DateTime.now().toUtc();
      await _local.upsert(existing);
      final online = await _connectivity.isOnline;
      if (online) {
        try {
          await _remote.deleteTask(userId: userId, taskId: taskId);
          await _local.deleteByIsarId(existing.isarId);
        } catch (_) {
          existing.syncStatus = LocalSyncStatus.failed;
          await _local.upsert(existing);
        }
      }
      await _syncService.refreshUiStatus();
      return const Success(null);
    } catch (error) {
      return Err(mapException(error));
    }
  }

  @override
  Future<Result<DisplayTask>> toggleCompletion({
    required String userId,
    required String taskId,
  }) async {
    try {
      final existing = await _requireVisibleTask(taskId);
      if (existing == null) {
        return const Err(CacheFailure('Task was not found locally.'));
      }
      if (existing.isCompleted) {
        return Success(TaskMapper.toDisplay(existing));
      }
      existing.isCompleted = true;
      return _saveExisting(userId: userId, existing: existing);
    } catch (error) {
      return Err(mapException(error));
    }
  }

  @override
  Future<Result<DisplayTask>> setCompleted({
    required String userId,
    required String taskId,
    required bool isCompleted,
  }) async {
    try {
      final existing = await _requireVisibleTask(taskId);
      if (existing == null) {
        return const Err(CacheFailure('Task was not found locally.'));
      }
      if (existing.isCompleted == isCompleted) {
        return Success(TaskMapper.toDisplay(existing));
      }
      existing.isCompleted = isCompleted;
      return _saveExisting(userId: userId, existing: existing);
    } catch (error) {
      return Err(mapException(error));
    }
  }

  Future<TaskCollection?> _requireVisibleTask(String taskId) async {
    final existing = await _local.getByTaskId(taskId);
    if (existing == null ||
        existing.pendingOperation == PendingOperation.delete) {
      return null;
    }
    return existing;
  }

  Future<Result<DisplayTask>> _saveExisting({
    required String userId,
    required TaskCollection existing,
  }) async {
    final now = DateTime.now().toUtc();
    final pending = existing.pendingOperation == PendingOperation.create
        ? PendingOperation.create
        : PendingOperation.update;
    existing
      ..lastModifiedAt = now
      ..syncStatus = LocalSyncStatus.pending
      ..pendingOperation = pending;
    await _local.upsert(existing);
    await _tryPush(userId, existing);
    return Success(TaskMapper.toDisplay(existing));
  }

  @override
  Future<Result<void>> syncTasks(String userId, {bool force = false}) async {
    try {
      _syncService.bindUser(userId);
      await _syncService.syncPending(force: force);
      return const Success(null);
    } catch (error) {
      return Err(mapException(error));
    }
  }

  Future<void> _tryPush(String userId, TaskCollection collection) async {
    final online = await _connectivity.isOnline;
    if (!online) {
      return;
    }
    try {
      await _remote.upsertTask(
        userId: userId,
        task: TaskMapper.toDomain(collection),
        lastModifiedAt: collection.lastModifiedAt,
      );
      collection
        ..syncStatus = LocalSyncStatus.synced
        ..pendingOperation = PendingOperation.none;
      await _local.upsert(collection);
    } catch (_) {
      collection.syncStatus = LocalSyncStatus.pending;
      await _local.upsert(collection);
    }
    await _syncService.refreshUiStatus();
  }
}
