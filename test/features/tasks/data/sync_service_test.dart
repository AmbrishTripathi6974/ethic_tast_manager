import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:task_manager/core/connectivity/connectivity_service.dart';
import 'package:task_manager/core/preferences/preferences_local_data_source.dart';
import 'package:task_manager/features/tasks/data/datasources/task_local_data_source.dart';
import 'package:task_manager/features/tasks/data/datasources/task_remote_data_source.dart';
import 'package:task_manager/features/tasks/data/models/task_collection.dart';
import 'package:task_manager/features/tasks/data/sync/app_sync_status.dart';
import 'package:task_manager/features/tasks/data/sync/sync_service.dart';
import 'package:task_manager/features/tasks/domain/entities/task.dart';

class _MockLocal extends Mock implements TaskLocalDataSource {}

class _MockRemote extends Mock implements TaskRemoteDataSource {}

class _MockConnectivity extends Mock implements ConnectivityService {}

class _MockPreferences extends Mock implements PreferencesLocalDataSource {}

void main() {
  late _MockLocal local;
  late _MockRemote remote;
  late _MockConnectivity connectivity;
  late _MockPreferences preferences;
  late SyncService syncService;

  final sampleTask = Task(
    id: 'id',
    title: 't',
    description: '',
    priority: TaskPriority.low,
    dueDate: DateTime.utc(2026, 8, 21),
    isCompleted: false,
    createdAt: DateTime.utc(2026, 8, 19),
  );

  setUpAll(() {
    registerFallbackValue(TaskCollection());
    registerFallbackValue(sampleTask);
    registerFallbackValue(DateTime.utc(2026, 8, 19));
    registerFallbackValue(<TaskCollection>[]);
    registerFallbackValue(<String>[]);
    registerFallbackValue(const RemoteTaskPage(records: []));
    registerFallbackValue(Object());
  });

  setUp(() {
    local = _MockLocal();
    remote = _MockRemote();
    connectivity = _MockConnectivity();
    preferences = _MockPreferences();
    when(() => preferences.getLastTaskPullAt(any())).thenReturn(null);
    when(
      () => preferences.setLastTaskPullAt(any(), any()),
    ).thenAnswer((_) async {});
    syncService = SyncService(
      local: local,
      remote: remote,
      connectivity: connectivity,
      preferences: preferences,
    );
  });

  tearDown(() async {
    await syncService.dispose();
  });

  test('pushPending uploads creates then marks synced', () async {
    final collection = TaskCollection()
      ..isarId = 1
      ..taskId = 'task-1'
      ..userId = 'user-1'
      ..title = 'Sync me'
      ..description = ''
      ..priority = TaskPriority.high
      ..dueDate = DateTime.utc(2026, 8, 21)
      ..isCompleted = false
      ..createdAt = DateTime.utc(2026, 8, 19)
      ..lastModifiedAt = DateTime.utc(2026, 8, 19)
      ..syncStatus = LocalSyncStatus.pending
      ..pendingOperation = PendingOperation.create;

    when(
      () => local.getPendingTasks('user-1'),
    ).thenAnswer((_) async => [collection]);
    when(
      () => remote.upsertTask(
        userId: any(named: 'userId'),
        task: any(named: 'task'),
        lastModifiedAt: any(named: 'lastModifiedAt'),
      ),
    ).thenAnswer((_) async {});
    when(() => local.upsert(any())).thenAnswer((_) async {});

    await syncService.pushPending('user-1');

    verify(
      () => remote.upsertTask(
        userId: 'user-1',
        task: any(named: 'task'),
        lastModifiedAt: any(named: 'lastModifiedAt'),
      ),
    ).called(1);
    expect(collection.syncStatus, LocalSyncStatus.synced);
    expect(syncService.currentStatus, isNot(AppSyncStatus.failed));
  });

  test('pullAndMerge fetches pages and batch upserts', () async {
    final record = RemoteTaskRecord(
      task: sampleTask,
      lastModifiedAt: DateTime.utc(2026, 8, 20),
    );
    when(
      () => remote.fetchTasksPage(
        userId: any(named: 'userId'),
        modifiedAfter: any(named: 'modifiedAfter'),
        startAfter: any(named: 'startAfter'),
        limit: any(named: 'limit'),
      ),
    ).thenAnswer((_) async => RemoteTaskPage(records: [record]));
    when(() => local.getByTaskIds(any())).thenAnswer((_) async => []);
    when(() => local.upsertAll(any())).thenAnswer((_) async {});
    when(() => local.getSyncedTaskIds('user-1')).thenAnswer((_) async => []);
    when(() => local.deleteByTaskIds(any())).thenAnswer((_) async {});

    await syncService.pullAndMerge('user-1');

    verify(() => local.upsertAll(any())).called(1);
    verify(() => preferences.setLastTaskPullAt('user-1', any())).called(1);
  });
}
