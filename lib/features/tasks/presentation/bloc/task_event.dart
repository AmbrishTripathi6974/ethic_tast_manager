part of 'task_bloc.dart';

@freezed
class TaskEvent with _$TaskEvent {
  const factory TaskEvent.loadRequested({required String userId}) =
      _LoadRequested;
  const factory TaskEvent.loadMoreRequested() = _LoadMoreRequested;
  const factory TaskEvent.detailsRequested({required String taskId}) =
      _DetailsRequested;
  const factory TaskEvent.createRequested({
    required String title,
    required String description,
    required TaskPriority priority,
    required DateTime dueDate,
  }) = _CreateRequested;
  const factory TaskEvent.updateRequested({required Task task}) =
      _UpdateRequested;
  const factory TaskEvent.deleteRequested({required String taskId}) =
      _DeleteRequested;
  const factory TaskEvent.toggleRequested({required String taskId}) =
      _ToggleRequested;
  const factory TaskEvent.undoCompleteRequested({required String taskId}) =
      _UndoCompleteRequested;
  const factory TaskEvent.searchRequested({required String query}) =
      _SearchRequested;
  const factory TaskEvent.filterRequested({required TaskFilter filter}) =
      _FilterRequested;
  const factory TaskEvent.sortRequested({required TaskSort sort}) =
      _SortRequested;
  const factory TaskEvent.syncRequested() = _SyncRequested;
  const factory TaskEvent.connectivityChanged({required bool online}) =
      _ConnectivityChanged;
  const factory TaskEvent.syncStatusChanged({required AppSyncStatus status}) =
      _SyncStatusChanged;
  const factory TaskEvent.cleared() = _Cleared;
}
