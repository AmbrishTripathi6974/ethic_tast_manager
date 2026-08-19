import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:task_manager/core/connectivity/connectivity_service.dart';
import 'package:task_manager/core/error/failures.dart';
import 'package:task_manager/core/error/result.dart';
import 'package:task_manager/features/tasks/data/datasources/task_local_data_source.dart';
import 'package:task_manager/features/tasks/data/datasources/task_remote_data_source.dart';
import 'package:task_manager/features/tasks/data/models/task_collection.dart';
import 'package:task_manager/features/tasks/data/repositories/task_repository_impl.dart';
import 'package:task_manager/features/tasks/data/sync/sync_service.dart';
import 'package:task_manager/features/tasks/domain/entities/task.dart';

class _MockLocal extends Mock implements TaskLocalDataSource {}

class _MockRemote extends Mock implements TaskRemoteDataSource {}

class _MockConnectivity extends Mock implements ConnectivityService {}

class _MockSync extends Mock implements SyncService {}

void main() {
  late _MockLocal local;
  late _MockRemote remote;
  late _MockConnectivity connectivity;
  late _MockSync sync;
  late TaskRepositoryImpl repository;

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
  });

  setUp(() {
    local = _MockLocal();
    remote = _MockRemote();
    connectivity = _MockConnectivity();
    sync = _MockSync();
    when(() => sync.refreshUiStatus()).thenAnswer((_) async {});
    repository = TaskRepositoryImpl(
      local: local,
      remote: remote,
      connectivity: connectivity,
      syncService: sync,
    );
  });

  test('createTask stores locally even when offline', () async {
    when(() => connectivity.isOnline).thenAnswer((_) async => false);
    when(() => local.upsert(any())).thenAnswer((_) async {});

    final result = await repository.createTask(
      userId: 'user-1',
      title: 'Offline task',
      description: 'Kept locally',
      priority: TaskPriority.medium,
      dueDate: DateTime.utc(2026, 8, 21),
    );

    expect(result, isA<Success<dynamic>>());
    verify(() => local.upsert(any())).called(1);
    verifyNever(
      () => remote.upsertTask(
        userId: any(named: 'userId'),
        task: any(named: 'task'),
        lastModifiedAt: any(named: 'lastModifiedAt'),
      ),
    );
  });

  test('deleteTask marks pending deletion when offline', () async {
    final collection = TaskCollection()
      ..isarId = 1
      ..taskId = 'task-1'
      ..userId = 'user-1'
      ..title = 'Remove me'
      ..description = ''
      ..priority = TaskPriority.low
      ..dueDate = DateTime.utc(2026, 8, 21)
      ..isCompleted = false
      ..createdAt = DateTime.utc(2026, 8, 19)
      ..lastModifiedAt = DateTime.utc(2026, 8, 19)
      ..syncStatus = LocalSyncStatus.synced
      ..pendingOperation = PendingOperation.none;

    when(() => local.getByTaskId('task-1')).thenAnswer((_) async => collection);
    when(() => connectivity.isOnline).thenAnswer((_) async => false);
    when(() => local.upsert(any())).thenAnswer((_) async {});

    final result = await repository.deleteTask(
      userId: 'user-1',
      taskId: 'task-1',
    );

    expect(result, isA<Success<void>>());
    expect(collection.pendingOperation, PendingOperation.delete);
    verifyNever(
      () => remote.deleteTask(
        userId: any(named: 'userId'),
        taskId: any(named: 'taskId'),
      ),
    );
  });

  TaskCollection localTask({required bool isCompleted}) {
    return TaskCollection()
      ..isarId = 1
      ..taskId = 'task-1'
      ..userId = 'user-1'
      ..title = 'Ship it'
      ..description = ''
      ..priority = TaskPriority.low
      ..dueDate = DateTime.utc(2026, 8, 21)
      ..isCompleted = isCompleted
      ..createdAt = DateTime.utc(2026, 8, 19)
      ..lastModifiedAt = DateTime.utc(2026, 8, 19)
      ..syncStatus = LocalSyncStatus.synced
      ..pendingOperation = PendingOperation.none;
  }

  test('toggleCompletion completes a pending task', () async {
    final collection = localTask(isCompleted: false);
    when(() => local.getByTaskId('task-1')).thenAnswer((_) async => collection);
    when(() => connectivity.isOnline).thenAnswer((_) async => false);
    when(() => local.upsert(any())).thenAnswer((_) async {});

    final result = await repository.toggleCompletion(
      userId: 'user-1',
      taskId: 'task-1',
    );

    expect(result, isA<Success<dynamic>>());
    expect(collection.isCompleted, isTrue);
    verify(() => local.upsert(any())).called(1);
  });

  test('toggleCompletion is a no-op when already completed', () async {
    final collection = localTask(isCompleted: true);
    when(() => local.getByTaskId('task-1')).thenAnswer((_) async => collection);

    final result = await repository.toggleCompletion(
      userId: 'user-1',
      taskId: 'task-1',
    );

    expect(result, isA<Success<dynamic>>());
    expect(collection.isCompleted, isTrue);
    verifyNever(() => local.upsert(any()));
  });

  test('updateTask rejects completed tasks', () async {
    final collection = localTask(isCompleted: true);
    when(() => local.getByTaskId('id')).thenAnswer((_) async => collection);

    final result = await repository.updateTask(
      userId: 'user-1',
      task: sampleTask.copyWith(title: 'Changed', isCompleted: true),
    );

    expect(result, isA<Err<dynamic>>());
    expect(
      (result as Err).failure,
      isA<CacheFailure>().having(
        (failure) => failure.message,
        'message',
        'Completed tasks cannot be edited.',
      ),
    );
    verifyNever(() => local.upsert(any()));
  });

  test('setCompleted can undo a completed task', () async {
    final collection = localTask(isCompleted: true);
    when(() => local.getByTaskId('task-1')).thenAnswer((_) async => collection);
    when(() => connectivity.isOnline).thenAnswer((_) async => false);
    when(() => local.upsert(any())).thenAnswer((_) async {});

    final result = await repository.setCompleted(
      userId: 'user-1',
      taskId: 'task-1',
      isCompleted: false,
    );

    expect(result, isA<Success<dynamic>>());
    expect(collection.isCompleted, isFalse);
  });
}
