import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:task_manager/core/connectivity/connectivity_service.dart';
import 'package:task_manager/core/error/result.dart';
import 'package:task_manager/features/tasks/data/sync/app_sync_status.dart';
import 'package:task_manager/features/tasks/data/sync/sync_service.dart';
import 'package:task_manager/features/tasks/domain/entities/display_task.dart';
import 'package:task_manager/features/tasks/domain/entities/paged_tasks.dart';
import 'package:task_manager/features/tasks/domain/entities/task.dart';
import 'package:task_manager/features/tasks/domain/entities/task_query.dart';
import 'package:task_manager/features/tasks/domain/usecases/create_task.dart';
import 'package:task_manager/features/tasks/domain/usecases/delete_task.dart';
import 'package:task_manager/features/tasks/domain/usecases/get_local_tasks.dart';
import 'package:task_manager/features/tasks/domain/usecases/get_task.dart';
import 'package:task_manager/features/tasks/domain/usecases/sync_tasks.dart';
import 'package:task_manager/features/tasks/domain/usecases/toggle_task_completion.dart';
import 'package:task_manager/features/tasks/domain/usecases/undo_complete_task.dart';
import 'package:task_manager/features/tasks/domain/usecases/update_task.dart';
import 'package:task_manager/features/tasks/presentation/bloc/task_bloc.dart';

class _MockGetLocal extends Mock implements GetLocalTasks {}

class _MockGetTask extends Mock implements GetTask {}

class _MockCreate extends Mock implements CreateTask {}

class _MockUpdate extends Mock implements UpdateTask {}

class _MockDelete extends Mock implements DeleteTask {}

class _MockToggle extends Mock implements ToggleTaskCompletion {}

class _MockUndoComplete extends Mock implements UndoCompleteTask {}

class _MockSyncTasks extends Mock implements SyncTasks {}

class _MockConnectivity extends Mock implements ConnectivityService {}

class _MockSyncService extends Mock implements SyncService {}

void main() {
  late _MockGetLocal getLocalTasks;
  late _MockGetTask getTask;
  late _MockCreate createTask;
  late _MockUpdate updateTask;
  late _MockDelete deleteTask;
  late _MockToggle toggleTaskCompletion;
  late _MockUndoComplete undoCompleteTask;
  late _MockSyncTasks syncTasks;
  late _MockConnectivity connectivity;
  late _MockSyncService syncService;

  final task = DisplayTask(
    task: Task(
      id: 't1',
      title: 'Project plan',
      description: '',
      priority: TaskPriority.high,
      dueDate: DateTime.utc(2026, 8, 21),
      isCompleted: false,
      createdAt: DateTime.utc(2026, 8, 19),
    ),
    syncStatus: SyncUiStatus.synced,
  );

  void stubLocalPage({
    List<DisplayTask> items = const [],
    bool hasMore = false,
  }) {
    when(
      () => getLocalTasks(
        userId: any(named: 'userId'),
        query: any(named: 'query'),
        filter: any(named: 'filter'),
        sort: any(named: 'sort'),
        offset: any(named: 'offset'),
        limit: any(named: 'limit'),
      ),
    ).thenAnswer(
      (_) async => Success(PagedTasks(items: items, hasMore: hasMore)),
    );
  }

  setUpAll(() {
    registerFallbackValue(task.task);
    registerFallbackValue(TaskPriority.low);
    registerFallbackValue(DateTime.utc(2026, 8, 21));
    registerFallbackValue(TaskFilter.all);
    registerFallbackValue(TaskSort.dueDate);
  });

  setUp(() {
    getLocalTasks = _MockGetLocal();
    getTask = _MockGetTask();
    createTask = _MockCreate();
    updateTask = _MockUpdate();
    deleteTask = _MockDelete();
    toggleTaskCompletion = _MockToggle();
    undoCompleteTask = _MockUndoComplete();
    syncTasks = _MockSyncTasks();
    connectivity = _MockConnectivity();
    syncService = _MockSyncService();

    when(
      () => connectivity.onStatusChanged,
    ).thenAnswer((_) => const Stream.empty());
    when(
      () => syncService.statusStream,
    ).thenAnswer((_) => const Stream.empty());
    when(() => syncService.currentStatus).thenReturn(AppSyncStatus.synced);
    when(() => connectivity.isOnline).thenAnswer((_) async => true);
    when(() => syncService.bindUser(any())).thenReturn(null);
    stubLocalPage(items: [task]);
    when(
      () => syncTasks(any(), force: any(named: 'force')),
    ).thenAnswer((_) async => const Success(null));
    when(() => getTask(any())).thenAnswer((_) async => Success(task));
  });

  TaskBloc buildBloc() {
    return TaskBloc(
      getLocalTasks: getLocalTasks,
      getTask: getTask,
      createTask: createTask,
      updateTask: updateTask,
      deleteTask: deleteTask,
      toggleTaskCompletion: toggleTaskCompletion,
      undoCompleteTask: undoCompleteTask,
      syncTasks: syncTasks,
      connectivity: connectivity,
      syncService: syncService,
    );
  }

  blocTest<TaskBloc, TaskState>(
    'loadRequested emits local tasks then syncs',
    build: buildBloc,
    act: (bloc) => bloc.add(const TaskEvent.loadRequested(userId: 'u1')),
    expect: () => [
      isA<TaskState>().having(
        (s) => s.status,
        'status',
        TaskViewStatus.loading,
      ),
      isA<TaskState>().having((s) => s.visibleTasks, 'visible', isNotEmpty),
      isA<TaskState>().having(
        (s) => s.syncStatus,
        'sync',
        AppSyncStatus.syncing,
      ),
      isA<TaskState>().having(
        (s) => s.syncStatus,
        'synced',
        AppSyncStatus.synced,
      ),
    ],
  );

  blocTest<TaskBloc, TaskState>(
    'createRequested reloads local tasks',
    build: buildBloc,
    seed: () => const TaskState(userId: 'u1', status: TaskViewStatus.loaded),
    setUp: () {
      when(
        () => createTask(
          userId: any(named: 'userId'),
          title: any(named: 'title'),
          description: any(named: 'description'),
          priority: any(named: 'priority'),
          dueDate: any(named: 'dueDate'),
        ),
      ).thenAnswer((_) async => Success(task));
    },
    act: (bloc) => bloc.add(
      TaskEvent.createRequested(
        title: 'Project plan',
        description: '',
        priority: TaskPriority.high,
        dueDate: DateTime.utc(2026, 8, 21),
      ),
    ),
    expect: () => [
      isA<TaskState>().having(
        (s) => s.visibleTasks.single.task.title,
        'title',
        'Project plan',
      ),
    ],
  );

  blocTest<TaskBloc, TaskState>(
    'search reloads a paged query',
    build: buildBloc,
    seed: () => TaskState(
      userId: 'u1',
      status: TaskViewStatus.loaded,
      visibleTasks: [task],
    ),
    setUp: () => stubLocalPage(),
    act: (bloc) async {
      bloc.add(const TaskEvent.searchRequested(query: 'missing'));
      await Future<void>.delayed(const Duration(milliseconds: 350));
    },
    expect: () => [
      isA<TaskState>().having((s) => s.query, 'query', 'missing'),
      isA<TaskState>().having((s) => s.status, 'empty', TaskViewStatus.empty),
    ],
  );

  blocTest<TaskBloc, TaskState>(
    'searchRequested with the same query does not reload',
    build: buildBloc,
    seed: () => const TaskState(
      userId: 'u1',
      query: 'plan',
      status: TaskViewStatus.loaded,
    ),
    act: (bloc) async {
      bloc.add(const TaskEvent.searchRequested(query: 'plan'));
      await Future<void>.delayed(const Duration(milliseconds: 350));
    },
    expect: () => <TaskState>[],
    verify: (_) {
      verifyNever(
        () => getLocalTasks(
          userId: any(named: 'userId'),
          query: any(named: 'query'),
          filter: any(named: 'filter'),
          sort: any(named: 'sort'),
          offset: any(named: 'offset'),
          limit: any(named: 'limit'),
        ),
      );
    },
  );

  blocTest<TaskBloc, TaskState>(
    'filterRequested with the same filter does not reload',
    build: buildBloc,
    seed: () => const TaskState(
      userId: 'u1',
      filter: TaskFilter.pending,
      status: TaskViewStatus.loaded,
    ),
    act: (bloc) =>
        bloc.add(const TaskEvent.filterRequested(filter: TaskFilter.pending)),
    expect: () => <TaskState>[],
  );

  blocTest<TaskBloc, TaskState>(
    'sortRequested with the same sort does not reload',
    build: buildBloc,
    seed: () => const TaskState(
      userId: 'u1',
      sort: TaskSort.priority,
      status: TaskViewStatus.loaded,
    ),
    act: (bloc) =>
        bloc.add(const TaskEvent.sortRequested(sort: TaskSort.priority)),
    expect: () => <TaskState>[],
  );

  blocTest<TaskBloc, TaskState>(
    'loadMoreRequested appends the next page',
    build: buildBloc,
    seed: () => TaskState(
      userId: 'u1',
      status: TaskViewStatus.loaded,
      visibleTasks: [task],
      hasMore: true,
      pageSize: 1,
    ),
    setUp: () {
      final extra = DisplayTask(
        task: task.task.copyWith(id: 't2', title: 'Second'),
        syncStatus: SyncUiStatus.synced,
      );
      when(
        () => getLocalTasks(
          userId: any(named: 'userId'),
          query: any(named: 'query'),
          filter: any(named: 'filter'),
          sort: any(named: 'sort'),
          offset: 1,
          limit: 1,
        ),
      ).thenAnswer(
        (_) async => Success(PagedTasks(items: [extra], hasMore: false)),
      );
    },
    act: (bloc) => bloc.add(const TaskEvent.loadMoreRequested()),
    expect: () => [
      isA<TaskState>().having((s) => s.isLoadingMore, 'loadingMore', true),
      isA<TaskState>().having((s) => s.visibleTasks, 'tasks', hasLength(2)),
    ],
  );

  blocTest<TaskBloc, TaskState>(
    'deleteRequested reloads after success',
    build: buildBloc,
    seed: () => const TaskState(userId: 'u1'),
    setUp: () {
      when(
        () => deleteTask(
          userId: any(named: 'userId'),
          taskId: any(named: 'taskId'),
        ),
      ).thenAnswer((_) async => const Success(null));
      stubLocalPage();
    },
    act: (bloc) => bloc.add(const TaskEvent.deleteRequested(taskId: 't1')),
    expect: () => [
      isA<TaskState>().having((s) => s.status, 'empty', TaskViewStatus.empty),
    ],
  );

  blocTest<TaskBloc, TaskState>(
    'toggleRequested reloads after success',
    build: buildBloc,
    seed: () => const TaskState(userId: 'u1'),
    setUp: () {
      when(
        () => toggleTaskCompletion(
          userId: any(named: 'userId'),
          taskId: any(named: 'taskId'),
        ),
      ).thenAnswer((_) async => Success(task));
    },
    act: (bloc) => bloc.add(const TaskEvent.toggleRequested(taskId: 't1')),
    expect: () => [
      isA<TaskState>().having((s) => s.selectedTask, 'selected', isNotNull),
      isA<TaskState>()
          .having((s) => s.visibleTasks, 'tasks', isNotEmpty)
          .having((s) => s.message, 'message', taskCompletedMessage)
          .having((s) => s.undoCompleteTaskId, 'undo', 't1'),
    ],
  );

  blocTest<TaskBloc, TaskState>(
    'toggleRequested on a completed task does not flip status',
    build: buildBloc,
    seed: () => TaskState(
      userId: 'u1',
      status: TaskViewStatus.loaded,
      visibleTasks: [
        DisplayTask(
          task: task.task.copyWith(isCompleted: true),
          syncStatus: SyncUiStatus.synced,
        ),
      ],
    ),
    act: (bloc) => bloc.add(const TaskEvent.toggleRequested(taskId: 't1')),
    expect: () => <TaskState>[],
    verify: (_) {
      verifyNever(
        () => toggleTaskCompletion(
          userId: any(named: 'userId'),
          taskId: any(named: 'taskId'),
        ),
      );
    },
  );

  blocTest<TaskBloc, TaskState>(
    'updateRequested reloads after success',
    build: buildBloc,
    seed: () => const TaskState(userId: 'u1'),
    setUp: () {
      when(
        () => updateTask(
          userId: any(named: 'userId'),
          task: any(named: 'task'),
        ),
      ).thenAnswer((_) async => Success(task));
    },
    act: (bloc) => bloc.add(TaskEvent.updateRequested(task: task.task)),
    expect: () => [
      isA<TaskState>().having((s) => s.selectedTask, 'selected', isNotNull),
      isA<TaskState>().having((s) => s.visibleTasks, 'tasks', isNotEmpty),
    ],
  );

  blocTest<TaskBloc, TaskState>(
    'syncRequested updates from sync use case',
    build: buildBloc,
    seed: () => const TaskState(userId: 'u1'),
    act: (bloc) => bloc.add(const TaskEvent.syncRequested()),
    expect: () => [
      isA<TaskState>().having(
        (s) => s.syncStatus,
        'syncing',
        AppSyncStatus.syncing,
      ),
      isA<TaskState>().having((s) => s.visibleTasks, 'tasks', isNotEmpty),
    ],
  );
}
