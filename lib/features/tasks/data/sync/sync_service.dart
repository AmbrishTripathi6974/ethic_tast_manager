import 'dart:async';

import 'package:task_manager/core/connectivity/connectivity_service.dart';
import 'package:task_manager/core/preferences/preferences_local_data_source.dart';
import 'package:task_manager/features/tasks/data/datasources/task_local_data_source.dart';
import 'package:task_manager/features/tasks/data/datasources/task_remote_data_source.dart';
import 'package:task_manager/features/tasks/data/mappers/task_mapper.dart';
import 'package:task_manager/features/tasks/data/models/task_collection.dart';
import 'package:task_manager/features/tasks/data/sync/app_sync_status.dart';

class SyncService {
  SyncService({
    required TaskLocalDataSource local,
    required TaskRemoteDataSource remote,
    required ConnectivityService connectivity,
    required PreferencesLocalDataSource preferences,
  }) : _local = local,
       _remote = remote,
       _connectivity = connectivity,
       _preferences = preferences;

  static const pageSize = 100;
  static const minSyncInterval = Duration(seconds: 15);
  static const onlineDebounce = Duration(seconds: 1);

  final TaskLocalDataSource _local;
  final TaskRemoteDataSource _remote;
  final ConnectivityService _connectivity;
  final PreferencesLocalDataSource _preferences;

  final _statusController = StreamController<AppSyncStatus>.broadcast();
  StreamSubscription<bool>? _connectivitySub;
  Timer? _onlineDebounce;
  String? _userId;
  bool _syncing = false;
  DateTime? _lastSyncStarted;

  AppSyncStatus currentStatus = AppSyncStatus.synced;

  Stream<AppSyncStatus> get statusStream => _statusController.stream;

  void bindUser(String userId) {
    _userId = userId;
    _connectivitySub?.cancel();
    _onlineDebounce?.cancel();
    _connectivitySub = _connectivity.onStatusChanged.listen((online) {
      _onlineDebounce?.cancel();
      if (!online) {
        _emit(AppSyncStatus.offline);
        return;
      }
      _onlineDebounce = Timer(onlineDebounce, () {
        unawaited(syncPending());
      });
    });
    unawaited(_bootstrap());
  }

  void unbind() {
    _userId = null;
    _onlineDebounce?.cancel();
    _connectivitySub?.cancel();
    _connectivitySub = null;
  }

  Future<void> _bootstrap() async {
    final online = await _connectivity.isOnline;
    if (online) {
      await syncPending();
    } else {
      _emit(AppSyncStatus.offline);
    }
  }

  Future<void> syncPending({bool force = false}) async {
    final userId = _userId;
    if (_syncing || userId == null) {
      return;
    }
    if (!force &&
        _lastSyncStarted != null &&
        DateTime.now().difference(_lastSyncStarted!) < minSyncInterval) {
      return;
    }
    final online = await _connectivity.isOnline;
    if (!online) {
      _emit(AppSyncStatus.offline);
      return;
    }

    _syncing = true;
    _lastSyncStarted = DateTime.now();
    _emit(AppSyncStatus.syncing);
    try {
      await pushPending(userId);
      await pullAndMerge(userId);
      await _emitFromLocal(userId);
    } catch (_) {
      _emit(AppSyncStatus.failed);
    } finally {
      _syncing = false;
    }
  }

  Future<void> refreshUiStatus() async {
    final userId = _userId;
    if (userId == null) {
      return;
    }
    final online = await _connectivity.isOnline;
    if (!online) {
      _emit(AppSyncStatus.offline);
      return;
    }
    await _emitFromLocal(userId);
  }

  Future<void> _emitFromLocal(String userId) async {
    final leftover = await _local.getPendingTasks(userId);
    if (leftover.any((item) => item.syncStatus == LocalSyncStatus.failed)) {
      _emit(AppSyncStatus.failed);
    } else if (leftover.isNotEmpty) {
      _emit(AppSyncStatus.pending);
    } else {
      _emit(AppSyncStatus.synced);
    }
  }

  Future<void> pushPending(String userId) async {
    final pending = await _local.getPendingTasks(userId);
    for (final item in pending) {
      var attempt = 0;
      var succeeded = false;
      while (attempt < 3 && !succeeded) {
        attempt++;
        try {
          if (item.pendingOperation == PendingOperation.delete) {
            await _remote.deleteTask(userId: userId, taskId: item.taskId);
            await _local.deleteByIsarId(item.isarId);
          } else {
            await _remote.upsertTask(
              userId: userId,
              task: TaskMapper.toDomain(item),
              lastModifiedAt: item.lastModifiedAt,
            );
            item
              ..syncStatus = LocalSyncStatus.synced
              ..pendingOperation = PendingOperation.none;
            await _local.upsert(item);
          }
          succeeded = true;
        } catch (_) {
          if (attempt >= 3) {
            item.syncStatus = LocalSyncStatus.failed;
            await _local.upsert(item);
          }
        }
      }
    }
  }

  Future<void> pullAndMerge(String userId) async {
    final watermark = _preferences.getLastTaskPullAt(userId);
    if (watermark == null) {
      await _fullPull(userId);
    } else {
      await _incrementalPull(userId, watermark);
    }
  }

  Future<void> _fullPull(String userId) async {
    final remoteIds = <String>{};
    Object? cursor;
    DateTime? latest;
    var hasMore = true;

    while (hasMore) {
      final page = await _remote.fetchTasksPage(
        userId: userId,
        startAfter: cursor,
        limit: pageSize,
      );
      await _mergePage(userId, page.records);
      for (final record in page.records) {
        remoteIds.add(record.task.id);
        if (latest == null || record.lastModifiedAt.isAfter(latest)) {
          latest = record.lastModifiedAt;
        }
      }
      cursor = page.lastDocument;
      hasMore = page.hasMore(pageSize);
    }

    await _pruneMissing(userId, remoteIds);
    await _storeWatermark(userId, latest);
  }

  Future<void> _incrementalPull(String userId, DateTime watermark) async {
    Object? cursor;
    DateTime? latest = watermark;
    var hasMore = true;

    while (hasMore) {
      final page = await _remote.fetchTasksPage(
        userId: userId,
        modifiedAfter: watermark,
        startAfter: cursor,
        limit: pageSize,
      );
      await _mergePage(userId, page.records);
      for (final record in page.records) {
        if (latest == null || record.lastModifiedAt.isAfter(latest)) {
          latest = record.lastModifiedAt;
        }
      }
      cursor = page.lastDocument;
      hasMore = page.hasMore(pageSize);
    }

    await _storeWatermark(userId, latest);
  }

  Future<void> _mergePage(
    String userId,
    List<RemoteTaskRecord> remoteTasks,
  ) async {
    if (remoteTasks.isEmpty) {
      return;
    }
    final locals = await _local.getByTaskIds(
      remoteTasks.map((record) => record.task.id).toList(),
    );
    final localById = {for (final item in locals) item.taskId: item};
    final toUpsert = <TaskCollection>[];

    for (final record in remoteTasks) {
      final existing = localById[record.task.id];
      if (existing != null &&
          existing.pendingOperation != PendingOperation.none) {
        continue;
      }
      if (existing == null) {
        toUpsert.add(
          TaskMapper.toCollection(
            task: record.task,
            userId: userId,
            lastModifiedAt: record.lastModifiedAt,
            syncStatus: LocalSyncStatus.synced,
            pendingOperation: PendingOperation.none,
          ),
        );
        continue;
      }
      if (record.lastModifiedAt.isAfter(existing.lastModifiedAt)) {
        existing
          ..title = record.task.title
          ..description = record.task.description
          ..priority = record.task.priority
          ..dueDate = record.task.dueDate
          ..isCompleted = record.task.isCompleted
          ..createdAt = record.task.createdAt
          ..lastModifiedAt = record.lastModifiedAt
          ..syncStatus = LocalSyncStatus.synced
          ..pendingOperation = PendingOperation.none;
        toUpsert.add(existing);
      } else if (existing.lastModifiedAt.isAfter(record.lastModifiedAt)) {
        await _remote.upsertTask(
          userId: userId,
          task: TaskMapper.toDomain(existing),
          lastModifiedAt: existing.lastModifiedAt,
        );
      }
    }

    await _local.upsertAll(toUpsert);
  }

  Future<void> _pruneMissing(String userId, Set<String> remoteIds) async {
    final localIds = await _local.getSyncedTaskIds(userId);
    final missing = localIds.where((id) => !remoteIds.contains(id)).toList();
    await _local.deleteByTaskIds(missing);
  }

  Future<void> _storeWatermark(String userId, DateTime? latest) async {
    if (latest == null) {
      return;
    }
    await _preferences.setLastTaskPullAt(userId, latest);
  }

  void _emit(AppSyncStatus status) {
    currentStatus = status;
    if (!_statusController.isClosed) {
      _statusController.add(status);
    }
  }

  Future<void> dispose() async {
    _onlineDebounce?.cancel();
    await _connectivitySub?.cancel();
    await _statusController.close();
  }
}
