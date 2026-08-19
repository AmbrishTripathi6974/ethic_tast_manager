part of 'task_bloc.dart';

enum TaskViewStatus { initial, loading, loaded, empty, error }

@freezed
abstract class TaskState with _$TaskState {
  const factory TaskState({
    @Default(TaskViewStatus.initial) TaskViewStatus status,
    @Default(<DisplayTask>[]) List<DisplayTask> visibleTasks,
    @Default('') String query,
    @Default(TaskFilter.all) TaskFilter filter,
    @Default(TaskSort.dueDate) TaskSort sort,
    @Default(true) bool isOnline,
    @Default(AppSyncStatus.synced) AppSyncStatus syncStatus,
    @Default(true) bool hasMore,
    @Default(false) bool isLoadingMore,
    @Default(false) bool isLoadingDetails,
    @Default(30) int pageSize,
    DisplayTask? selectedTask,
    String? userId,
    String? message,
    String? undoCompleteTaskId,
  }) = _TaskState;
}
