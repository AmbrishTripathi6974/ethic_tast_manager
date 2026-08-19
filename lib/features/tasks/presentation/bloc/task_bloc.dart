import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:rxdart/rxdart.dart';
import 'package:task_manager/core/connectivity/connectivity_service.dart';
import 'package:task_manager/core/error/result.dart';
import 'package:task_manager/features/tasks/data/sync/app_sync_status.dart';
import 'package:task_manager/features/tasks/data/sync/sync_service.dart';
import 'package:task_manager/features/tasks/domain/entities/display_task.dart';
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

part 'task_event.dart';
part 'task_state.dart';
part 'task_bloc.freezed.dart';

const taskCompletedMessage = 'Task completed';

EventTransformer<T> _debounce<T>(Duration duration) {
  return (events, mapper) => events.debounceTime(duration).switchMap(mapper);
}

EventTransformer<T> _throttle<T>(Duration duration) {
  return (events, mapper) => events.throttleTime(duration).exhaustMap(mapper);
}

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  TaskBloc({
    required GetLocalTasks getLocalTasks,
    required GetTask getTask,
    required CreateTask createTask,
    required UpdateTask updateTask,
    required DeleteTask deleteTask,
    required ToggleTaskCompletion toggleTaskCompletion,
    required UndoCompleteTask undoCompleteTask,
    required SyncTasks syncTasks,
    required ConnectivityService connectivity,
    required SyncService syncService,
  }) : _getLocalTasks = getLocalTasks,
       _getTask = getTask,
       _createTask = createTask,
       _updateTask = updateTask,
       _deleteTask = deleteTask,
       _toggleTaskCompletion = toggleTaskCompletion,
       _undoCompleteTask = undoCompleteTask,
       _syncTasks = syncTasks,
       _connectivity = connectivity,
       _syncService = syncService,
       super(const TaskState()) {
    on<_LoadRequested>(_onLoad);
    on<_LoadMoreRequested>(
      _onLoadMore,
      transformer: _throttle(const Duration(milliseconds: 400)),
    );
    on<_DetailsRequested>(_onDetails);
    on<_CreateRequested>(_onCreate);
    on<_UpdateRequested>(_onUpdate);
    on<_DeleteRequested>(_onDelete);
    on<_ToggleRequested>(_onToggle);
    on<_UndoCompleteRequested>(_onUndoComplete);
    on<_SearchRequested>(
      _onSearch,
      transformer: _debounce(const Duration(milliseconds: 300)),
    );
    on<_FilterRequested>(_onFilter);
    on<_SortRequested>(_onSort);
    on<_SyncRequested>(_onSync);
    on<_ConnectivityChanged>(_onConnectivityChanged);
    on<_SyncStatusChanged>(_onSyncStatusChanged);
    on<_Cleared>(_onCleared);

    _connectivitySub = _connectivity.onStatusChanged.listen((online) {
      add(TaskEvent.connectivityChanged(online: online));
    });
    _syncSub = _syncService.statusStream.listen((status) {
      add(TaskEvent.syncStatusChanged(status: status));
    });
  }

  final GetLocalTasks _getLocalTasks;
  final GetTask _getTask;
  final CreateTask _createTask;
  final UpdateTask _updateTask;
  final DeleteTask _deleteTask;
  final ToggleTaskCompletion _toggleTaskCompletion;
  final UndoCompleteTask _undoCompleteTask;
  final SyncTasks _syncTasks;
  final ConnectivityService _connectivity;
  final SyncService _syncService;
  StreamSubscription<bool>? _connectivitySub;
  StreamSubscription<AppSyncStatus>? _syncSub;

  Future<void> _onLoad(_LoadRequested event, Emitter<TaskState> emit) async {
    emit(
      state.copyWith(
        userId: event.userId,
        status: state.visibleTasks.isEmpty
            ? TaskViewStatus.loading
            : state.status,
        message: null,
      ),
    );
    _syncService.bindUser(event.userId);
    final online = await _connectivity.isOnline;
    await _loadPage(emit, reset: true, online: online, showLoader: true);
    if (online) {
      await _syncAndReload(emit, force: false);
    }
  }

  Future<void> _onLoadMore(
    _LoadMoreRequested event,
    Emitter<TaskState> emit,
  ) async {
    if (!state.hasMore || state.isLoadingMore) {
      return;
    }
    await _loadPage(emit, reset: false, online: state.isOnline);
  }

  Future<void> _onDetails(
    _DetailsRequested event,
    Emitter<TaskState> emit,
  ) async {
    final cached = state.visibleTasks
        .where((item) => item.task.id == event.taskId)
        .firstOrNull;
    if (cached != null) {
      emit(state.copyWith(selectedTask: cached, isLoadingDetails: false));
      return;
    }
    emit(state.copyWith(isLoadingDetails: true, selectedTask: null));
    final result = await _getTask(event.taskId);
    switch (result) {
      case Success(:final data):
        emit(state.copyWith(selectedTask: data, isLoadingDetails: false));
      case Err(:final failure):
        emit(state.copyWith(isLoadingDetails: false, message: failure.message));
    }
  }

  Future<void> _onCreate(
    _CreateRequested event,
    Emitter<TaskState> emit,
  ) async {
    final userId = state.userId;
    if (userId == null) {
      return;
    }
    final result = await _createTask(
      userId: userId,
      title: event.title,
      description: event.description,
      priority: event.priority,
      dueDate: event.dueDate,
    );
    switch (result) {
      case Success():
        await _loadPage(emit, reset: true, online: state.isOnline);
      case Err(:final failure):
        emit(
          state.copyWith(
            status: TaskViewStatus.error,
            message: failure.message,
          ),
        );
    }
  }

  Future<void> _onUpdate(
    _UpdateRequested event,
    Emitter<TaskState> emit,
  ) async {
    final userId = state.userId;
    if (userId == null) {
      return;
    }
    final result = await _updateTask(userId: userId, task: event.task);
    switch (result) {
      case Success(:final data):
        emit(state.copyWith(selectedTask: data));
        await _loadPage(emit, reset: true, online: state.isOnline);
      case Err(:final failure):
        emit(
          state.copyWith(
            status: TaskViewStatus.error,
            message: failure.message,
          ),
        );
    }
  }

  Future<void> _onDelete(
    _DeleteRequested event,
    Emitter<TaskState> emit,
  ) async {
    final userId = state.userId;
    if (userId == null) {
      return;
    }
    final result = await _deleteTask(userId: userId, taskId: event.taskId);
    switch (result) {
      case Success():
        emit(state.copyWith(selectedTask: null));
        await _loadPage(emit, reset: true, online: state.isOnline);
      case Err(:final failure):
        emit(
          state.copyWith(
            status: TaskViewStatus.error,
            message: failure.message,
          ),
        );
    }
  }

  Future<void> _onToggle(
    _ToggleRequested event,
    Emitter<TaskState> emit,
  ) async {
    final userId = state.userId;
    if (userId == null) {
      return;
    }
    final current = _taskById(event.taskId);
    if (current?.task.isCompleted ?? false) {
      return;
    }
    final result = await _toggleTaskCompletion(
      userId: userId,
      taskId: event.taskId,
    );
    switch (result) {
      case Success(:final data):
        emit(
          state.copyWith(selectedTask: data, undoCompleteTaskId: event.taskId),
        );
        await _loadPage(
          emit,
          reset: true,
          online: state.isOnline,
          message: taskCompletedMessage,
        );
      case Err(:final failure):
        emit(
          state.copyWith(
            status: TaskViewStatus.error,
            message: failure.message,
            undoCompleteTaskId: null,
          ),
        );
    }
  }

  Future<void> _onUndoComplete(
    _UndoCompleteRequested event,
    Emitter<TaskState> emit,
  ) async {
    final userId = state.userId;
    if (userId == null || state.undoCompleteTaskId != event.taskId) {
      return;
    }
    final result = await _undoCompleteTask(
      userId: userId,
      taskId: event.taskId,
    );
    switch (result) {
      case Success(:final data):
        emit(
          state.copyWith(
            selectedTask: data,
            undoCompleteTaskId: null,
            message: null,
          ),
        );
        await _loadPage(emit, reset: true, online: state.isOnline);
      case Err(:final failure):
        emit(
          state.copyWith(
            status: TaskViewStatus.error,
            message: failure.message,
            undoCompleteTaskId: null,
          ),
        );
    }
  }

  DisplayTask? _taskById(String taskId) {
    if (state.selectedTask?.task.id == taskId) {
      return state.selectedTask;
    }
    return state.visibleTasks
        .where((item) => item.task.id == taskId)
        .firstOrNull;
  }

  Future<void> _onSearch(
    _SearchRequested event,
    Emitter<TaskState> emit,
  ) async {
    if (event.query == state.query) {
      return;
    }
    emit(state.copyWith(query: event.query));
    await _loadPage(emit, reset: true, online: state.isOnline);
  }

  Future<void> _onFilter(
    _FilterRequested event,
    Emitter<TaskState> emit,
  ) async {
    if (event.filter == state.filter) {
      return;
    }
    emit(state.copyWith(filter: event.filter));
    await _loadPage(emit, reset: true, online: state.isOnline);
  }

  Future<void> _onSort(_SortRequested event, Emitter<TaskState> emit) async {
    if (event.sort == state.sort) {
      return;
    }
    emit(state.copyWith(sort: event.sort));
    await _loadPage(emit, reset: true, online: state.isOnline);
  }

  Future<void> _onSync(_SyncRequested event, Emitter<TaskState> emit) async {
    await _syncAndReload(emit, force: true);
  }

  Future<void> _onConnectivityChanged(
    _ConnectivityChanged event,
    Emitter<TaskState> emit,
  ) async {
    emit(state.copyWith(isOnline: event.online));
    if (event.online && state.userId != null) {
      await _syncAndReload(emit, force: false);
    } else if (!event.online) {
      emit(
        state.copyWith(
          syncStatus: AppSyncStatus.offline,
          message: "You're offline. Showing your locally saved tasks.",
        ),
      );
    }
  }

  void _onSyncStatusChanged(_SyncStatusChanged event, Emitter<TaskState> emit) {
    emit(state.copyWith(syncStatus: event.status));
  }

  void _onCleared(_Cleared event, Emitter<TaskState> emit) {
    _syncService.unbind();
    emit(const TaskState());
  }

  Future<void> _syncAndReload(
    Emitter<TaskState> emit, {
    required bool force,
  }) async {
    final userId = state.userId;
    if (userId == null) {
      return;
    }
    emit(state.copyWith(syncStatus: AppSyncStatus.syncing));
    final result = await _syncTasks(userId, force: force);
    switch (result) {
      case Success():
        await _loadPage(
          emit,
          reset: true,
          online: true,
          syncStatus: _syncService.currentStatus,
        );
      case Err(:final failure):
        await _loadPage(
          emit,
          reset: true,
          online: false,
          message: failure.message,
        );
    }
  }

  Future<void> _loadPage(
    Emitter<TaskState> emit, {
    required bool reset,
    required bool online,
    bool showLoader = false,
    AppSyncStatus? syncStatus,
    String? message,
  }) async {
    final userId = state.userId;
    if (userId == null) {
      return;
    }
    if (reset) {
      final nextStatus = showLoader && state.visibleTasks.isEmpty
          ? TaskViewStatus.loading
          : state.status;
      if (nextStatus != state.status || state.isLoadingMore) {
        emit(state.copyWith(isLoadingMore: false, status: nextStatus));
      }
    } else {
      emit(state.copyWith(isLoadingMore: true));
    }

    final result = await _getLocalTasks(
      userId: userId,
      query: state.query,
      filter: state.filter,
      sort: state.sort,
      offset: reset ? 0 : state.visibleTasks.length,
      limit: state.pageSize,
    );
    switch (result) {
      case Success(:final data):
        final items = reset
            ? data.items
            : [...state.visibleTasks, ...data.items];
        emit(
          state.copyWith(
            visibleTasks: items,
            hasMore: data.hasMore,
            isLoadingMore: false,
            isOnline: online,
            message: online
                ? message
                : (message ??
                      "You're offline. Showing your locally saved tasks."),
            syncStatus:
                syncStatus ??
                (online ? _syncService.currentStatus : AppSyncStatus.offline),
            status: items.isEmpty
                ? TaskViewStatus.empty
                : TaskViewStatus.loaded,
          ),
        );
      case Err(:final failure):
        emit(
          state.copyWith(
            isLoadingMore: false,
            status: state.visibleTasks.isEmpty
                ? TaskViewStatus.error
                : TaskViewStatus.loaded,
            message: failure.message,
            isOnline: online,
          ),
        );
    }
  }

  @override
  Future<void> close() {
    _connectivitySub?.cancel();
    _syncSub?.cancel();
    return super.close();
  }
}
