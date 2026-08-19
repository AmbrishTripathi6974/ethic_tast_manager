// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'task_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TaskEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TaskEvent()';
}


}

/// @nodoc
class $TaskEventCopyWith<$Res>  {
$TaskEventCopyWith(TaskEvent _, $Res Function(TaskEvent) __);
}


/// Adds pattern-matching-related methods to [TaskEvent].
extension TaskEventPatterns on TaskEvent {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LoadRequested value)?  loadRequested,TResult Function( _LoadMoreRequested value)?  loadMoreRequested,TResult Function( _DetailsRequested value)?  detailsRequested,TResult Function( _CreateRequested value)?  createRequested,TResult Function( _UpdateRequested value)?  updateRequested,TResult Function( _DeleteRequested value)?  deleteRequested,TResult Function( _ToggleRequested value)?  toggleRequested,TResult Function( _UndoCompleteRequested value)?  undoCompleteRequested,TResult Function( _SearchRequested value)?  searchRequested,TResult Function( _FilterRequested value)?  filterRequested,TResult Function( _SortRequested value)?  sortRequested,TResult Function( _SyncRequested value)?  syncRequested,TResult Function( _ConnectivityChanged value)?  connectivityChanged,TResult Function( _SyncStatusChanged value)?  syncStatusChanged,TResult Function( _Cleared value)?  cleared,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoadRequested() when loadRequested != null:
return loadRequested(_that);case _LoadMoreRequested() when loadMoreRequested != null:
return loadMoreRequested(_that);case _DetailsRequested() when detailsRequested != null:
return detailsRequested(_that);case _CreateRequested() when createRequested != null:
return createRequested(_that);case _UpdateRequested() when updateRequested != null:
return updateRequested(_that);case _DeleteRequested() when deleteRequested != null:
return deleteRequested(_that);case _ToggleRequested() when toggleRequested != null:
return toggleRequested(_that);case _UndoCompleteRequested() when undoCompleteRequested != null:
return undoCompleteRequested(_that);case _SearchRequested() when searchRequested != null:
return searchRequested(_that);case _FilterRequested() when filterRequested != null:
return filterRequested(_that);case _SortRequested() when sortRequested != null:
return sortRequested(_that);case _SyncRequested() when syncRequested != null:
return syncRequested(_that);case _ConnectivityChanged() when connectivityChanged != null:
return connectivityChanged(_that);case _SyncStatusChanged() when syncStatusChanged != null:
return syncStatusChanged(_that);case _Cleared() when cleared != null:
return cleared(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LoadRequested value)  loadRequested,required TResult Function( _LoadMoreRequested value)  loadMoreRequested,required TResult Function( _DetailsRequested value)  detailsRequested,required TResult Function( _CreateRequested value)  createRequested,required TResult Function( _UpdateRequested value)  updateRequested,required TResult Function( _DeleteRequested value)  deleteRequested,required TResult Function( _ToggleRequested value)  toggleRequested,required TResult Function( _UndoCompleteRequested value)  undoCompleteRequested,required TResult Function( _SearchRequested value)  searchRequested,required TResult Function( _FilterRequested value)  filterRequested,required TResult Function( _SortRequested value)  sortRequested,required TResult Function( _SyncRequested value)  syncRequested,required TResult Function( _ConnectivityChanged value)  connectivityChanged,required TResult Function( _SyncStatusChanged value)  syncStatusChanged,required TResult Function( _Cleared value)  cleared,}){
final _that = this;
switch (_that) {
case _LoadRequested():
return loadRequested(_that);case _LoadMoreRequested():
return loadMoreRequested(_that);case _DetailsRequested():
return detailsRequested(_that);case _CreateRequested():
return createRequested(_that);case _UpdateRequested():
return updateRequested(_that);case _DeleteRequested():
return deleteRequested(_that);case _ToggleRequested():
return toggleRequested(_that);case _UndoCompleteRequested():
return undoCompleteRequested(_that);case _SearchRequested():
return searchRequested(_that);case _FilterRequested():
return filterRequested(_that);case _SortRequested():
return sortRequested(_that);case _SyncRequested():
return syncRequested(_that);case _ConnectivityChanged():
return connectivityChanged(_that);case _SyncStatusChanged():
return syncStatusChanged(_that);case _Cleared():
return cleared(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LoadRequested value)?  loadRequested,TResult? Function( _LoadMoreRequested value)?  loadMoreRequested,TResult? Function( _DetailsRequested value)?  detailsRequested,TResult? Function( _CreateRequested value)?  createRequested,TResult? Function( _UpdateRequested value)?  updateRequested,TResult? Function( _DeleteRequested value)?  deleteRequested,TResult? Function( _ToggleRequested value)?  toggleRequested,TResult? Function( _UndoCompleteRequested value)?  undoCompleteRequested,TResult? Function( _SearchRequested value)?  searchRequested,TResult? Function( _FilterRequested value)?  filterRequested,TResult? Function( _SortRequested value)?  sortRequested,TResult? Function( _SyncRequested value)?  syncRequested,TResult? Function( _ConnectivityChanged value)?  connectivityChanged,TResult? Function( _SyncStatusChanged value)?  syncStatusChanged,TResult? Function( _Cleared value)?  cleared,}){
final _that = this;
switch (_that) {
case _LoadRequested() when loadRequested != null:
return loadRequested(_that);case _LoadMoreRequested() when loadMoreRequested != null:
return loadMoreRequested(_that);case _DetailsRequested() when detailsRequested != null:
return detailsRequested(_that);case _CreateRequested() when createRequested != null:
return createRequested(_that);case _UpdateRequested() when updateRequested != null:
return updateRequested(_that);case _DeleteRequested() when deleteRequested != null:
return deleteRequested(_that);case _ToggleRequested() when toggleRequested != null:
return toggleRequested(_that);case _UndoCompleteRequested() when undoCompleteRequested != null:
return undoCompleteRequested(_that);case _SearchRequested() when searchRequested != null:
return searchRequested(_that);case _FilterRequested() when filterRequested != null:
return filterRequested(_that);case _SortRequested() when sortRequested != null:
return sortRequested(_that);case _SyncRequested() when syncRequested != null:
return syncRequested(_that);case _ConnectivityChanged() when connectivityChanged != null:
return connectivityChanged(_that);case _SyncStatusChanged() when syncStatusChanged != null:
return syncStatusChanged(_that);case _Cleared() when cleared != null:
return cleared(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String userId)?  loadRequested,TResult Function()?  loadMoreRequested,TResult Function( String taskId)?  detailsRequested,TResult Function( String title,  String description,  TaskPriority priority,  DateTime dueDate)?  createRequested,TResult Function( Task task)?  updateRequested,TResult Function( String taskId)?  deleteRequested,TResult Function( String taskId)?  toggleRequested,TResult Function( String taskId)?  undoCompleteRequested,TResult Function( String query)?  searchRequested,TResult Function( TaskFilter filter)?  filterRequested,TResult Function( TaskSort sort)?  sortRequested,TResult Function()?  syncRequested,TResult Function( bool online)?  connectivityChanged,TResult Function( AppSyncStatus status)?  syncStatusChanged,TResult Function()?  cleared,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoadRequested() when loadRequested != null:
return loadRequested(_that.userId);case _LoadMoreRequested() when loadMoreRequested != null:
return loadMoreRequested();case _DetailsRequested() when detailsRequested != null:
return detailsRequested(_that.taskId);case _CreateRequested() when createRequested != null:
return createRequested(_that.title,_that.description,_that.priority,_that.dueDate);case _UpdateRequested() when updateRequested != null:
return updateRequested(_that.task);case _DeleteRequested() when deleteRequested != null:
return deleteRequested(_that.taskId);case _ToggleRequested() when toggleRequested != null:
return toggleRequested(_that.taskId);case _UndoCompleteRequested() when undoCompleteRequested != null:
return undoCompleteRequested(_that.taskId);case _SearchRequested() when searchRequested != null:
return searchRequested(_that.query);case _FilterRequested() when filterRequested != null:
return filterRequested(_that.filter);case _SortRequested() when sortRequested != null:
return sortRequested(_that.sort);case _SyncRequested() when syncRequested != null:
return syncRequested();case _ConnectivityChanged() when connectivityChanged != null:
return connectivityChanged(_that.online);case _SyncStatusChanged() when syncStatusChanged != null:
return syncStatusChanged(_that.status);case _Cleared() when cleared != null:
return cleared();case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String userId)  loadRequested,required TResult Function()  loadMoreRequested,required TResult Function( String taskId)  detailsRequested,required TResult Function( String title,  String description,  TaskPriority priority,  DateTime dueDate)  createRequested,required TResult Function( Task task)  updateRequested,required TResult Function( String taskId)  deleteRequested,required TResult Function( String taskId)  toggleRequested,required TResult Function( String taskId)  undoCompleteRequested,required TResult Function( String query)  searchRequested,required TResult Function( TaskFilter filter)  filterRequested,required TResult Function( TaskSort sort)  sortRequested,required TResult Function()  syncRequested,required TResult Function( bool online)  connectivityChanged,required TResult Function( AppSyncStatus status)  syncStatusChanged,required TResult Function()  cleared,}) {final _that = this;
switch (_that) {
case _LoadRequested():
return loadRequested(_that.userId);case _LoadMoreRequested():
return loadMoreRequested();case _DetailsRequested():
return detailsRequested(_that.taskId);case _CreateRequested():
return createRequested(_that.title,_that.description,_that.priority,_that.dueDate);case _UpdateRequested():
return updateRequested(_that.task);case _DeleteRequested():
return deleteRequested(_that.taskId);case _ToggleRequested():
return toggleRequested(_that.taskId);case _UndoCompleteRequested():
return undoCompleteRequested(_that.taskId);case _SearchRequested():
return searchRequested(_that.query);case _FilterRequested():
return filterRequested(_that.filter);case _SortRequested():
return sortRequested(_that.sort);case _SyncRequested():
return syncRequested();case _ConnectivityChanged():
return connectivityChanged(_that.online);case _SyncStatusChanged():
return syncStatusChanged(_that.status);case _Cleared():
return cleared();case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String userId)?  loadRequested,TResult? Function()?  loadMoreRequested,TResult? Function( String taskId)?  detailsRequested,TResult? Function( String title,  String description,  TaskPriority priority,  DateTime dueDate)?  createRequested,TResult? Function( Task task)?  updateRequested,TResult? Function( String taskId)?  deleteRequested,TResult? Function( String taskId)?  toggleRequested,TResult? Function( String taskId)?  undoCompleteRequested,TResult? Function( String query)?  searchRequested,TResult? Function( TaskFilter filter)?  filterRequested,TResult? Function( TaskSort sort)?  sortRequested,TResult? Function()?  syncRequested,TResult? Function( bool online)?  connectivityChanged,TResult? Function( AppSyncStatus status)?  syncStatusChanged,TResult? Function()?  cleared,}) {final _that = this;
switch (_that) {
case _LoadRequested() when loadRequested != null:
return loadRequested(_that.userId);case _LoadMoreRequested() when loadMoreRequested != null:
return loadMoreRequested();case _DetailsRequested() when detailsRequested != null:
return detailsRequested(_that.taskId);case _CreateRequested() when createRequested != null:
return createRequested(_that.title,_that.description,_that.priority,_that.dueDate);case _UpdateRequested() when updateRequested != null:
return updateRequested(_that.task);case _DeleteRequested() when deleteRequested != null:
return deleteRequested(_that.taskId);case _ToggleRequested() when toggleRequested != null:
return toggleRequested(_that.taskId);case _UndoCompleteRequested() when undoCompleteRequested != null:
return undoCompleteRequested(_that.taskId);case _SearchRequested() when searchRequested != null:
return searchRequested(_that.query);case _FilterRequested() when filterRequested != null:
return filterRequested(_that.filter);case _SortRequested() when sortRequested != null:
return sortRequested(_that.sort);case _SyncRequested() when syncRequested != null:
return syncRequested();case _ConnectivityChanged() when connectivityChanged != null:
return connectivityChanged(_that.online);case _SyncStatusChanged() when syncStatusChanged != null:
return syncStatusChanged(_that.status);case _Cleared() when cleared != null:
return cleared();case _:
  return null;

}
}

}

/// @nodoc


class _LoadRequested implements TaskEvent {
  const _LoadRequested({required this.userId});
  

 final  String userId;

/// Create a copy of TaskEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadRequestedCopyWith<_LoadRequested> get copyWith => __$LoadRequestedCopyWithImpl<_LoadRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadRequested&&(identical(other.userId, userId) || other.userId == userId));
}


@override
int get hashCode => Object.hash(runtimeType,userId);

@override
String toString() {
  return 'TaskEvent.loadRequested(userId: $userId)';
}


}

/// @nodoc
abstract mixin class _$LoadRequestedCopyWith<$Res> implements $TaskEventCopyWith<$Res> {
  factory _$LoadRequestedCopyWith(_LoadRequested value, $Res Function(_LoadRequested) _then) = __$LoadRequestedCopyWithImpl;
@useResult
$Res call({
 String userId
});




}
/// @nodoc
class __$LoadRequestedCopyWithImpl<$Res>
    implements _$LoadRequestedCopyWith<$Res> {
  __$LoadRequestedCopyWithImpl(this._self, this._then);

  final _LoadRequested _self;
  final $Res Function(_LoadRequested) _then;

/// Create a copy of TaskEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? userId = null,}) {
  return _then(_LoadRequested(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _LoadMoreRequested implements TaskEvent {
  const _LoadMoreRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadMoreRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TaskEvent.loadMoreRequested()';
}


}




/// @nodoc


class _DetailsRequested implements TaskEvent {
  const _DetailsRequested({required this.taskId});
  

 final  String taskId;

/// Create a copy of TaskEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DetailsRequestedCopyWith<_DetailsRequested> get copyWith => __$DetailsRequestedCopyWithImpl<_DetailsRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DetailsRequested&&(identical(other.taskId, taskId) || other.taskId == taskId));
}


@override
int get hashCode => Object.hash(runtimeType,taskId);

@override
String toString() {
  return 'TaskEvent.detailsRequested(taskId: $taskId)';
}


}

/// @nodoc
abstract mixin class _$DetailsRequestedCopyWith<$Res> implements $TaskEventCopyWith<$Res> {
  factory _$DetailsRequestedCopyWith(_DetailsRequested value, $Res Function(_DetailsRequested) _then) = __$DetailsRequestedCopyWithImpl;
@useResult
$Res call({
 String taskId
});




}
/// @nodoc
class __$DetailsRequestedCopyWithImpl<$Res>
    implements _$DetailsRequestedCopyWith<$Res> {
  __$DetailsRequestedCopyWithImpl(this._self, this._then);

  final _DetailsRequested _self;
  final $Res Function(_DetailsRequested) _then;

/// Create a copy of TaskEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? taskId = null,}) {
  return _then(_DetailsRequested(
taskId: null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _CreateRequested implements TaskEvent {
  const _CreateRequested({required this.title, required this.description, required this.priority, required this.dueDate});
  

 final  String title;
 final  String description;
 final  TaskPriority priority;
 final  DateTime dueDate;

/// Create a copy of TaskEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateRequestedCopyWith<_CreateRequested> get copyWith => __$CreateRequestedCopyWithImpl<_CreateRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateRequested&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate));
}


@override
int get hashCode => Object.hash(runtimeType,title,description,priority,dueDate);

@override
String toString() {
  return 'TaskEvent.createRequested(title: $title, description: $description, priority: $priority, dueDate: $dueDate)';
}


}

/// @nodoc
abstract mixin class _$CreateRequestedCopyWith<$Res> implements $TaskEventCopyWith<$Res> {
  factory _$CreateRequestedCopyWith(_CreateRequested value, $Res Function(_CreateRequested) _then) = __$CreateRequestedCopyWithImpl;
@useResult
$Res call({
 String title, String description, TaskPriority priority, DateTime dueDate
});




}
/// @nodoc
class __$CreateRequestedCopyWithImpl<$Res>
    implements _$CreateRequestedCopyWith<$Res> {
  __$CreateRequestedCopyWithImpl(this._self, this._then);

  final _CreateRequested _self;
  final $Res Function(_CreateRequested) _then;

/// Create a copy of TaskEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? title = null,Object? description = null,Object? priority = null,Object? dueDate = null,}) {
  return _then(_CreateRequested(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as TaskPriority,dueDate: null == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc


class _UpdateRequested implements TaskEvent {
  const _UpdateRequested({required this.task});
  

 final  Task task;

/// Create a copy of TaskEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateRequestedCopyWith<_UpdateRequested> get copyWith => __$UpdateRequestedCopyWithImpl<_UpdateRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateRequested&&(identical(other.task, task) || other.task == task));
}


@override
int get hashCode => Object.hash(runtimeType,task);

@override
String toString() {
  return 'TaskEvent.updateRequested(task: $task)';
}


}

/// @nodoc
abstract mixin class _$UpdateRequestedCopyWith<$Res> implements $TaskEventCopyWith<$Res> {
  factory _$UpdateRequestedCopyWith(_UpdateRequested value, $Res Function(_UpdateRequested) _then) = __$UpdateRequestedCopyWithImpl;
@useResult
$Res call({
 Task task
});


$TaskCopyWith<$Res> get task;

}
/// @nodoc
class __$UpdateRequestedCopyWithImpl<$Res>
    implements _$UpdateRequestedCopyWith<$Res> {
  __$UpdateRequestedCopyWithImpl(this._self, this._then);

  final _UpdateRequested _self;
  final $Res Function(_UpdateRequested) _then;

/// Create a copy of TaskEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? task = null,}) {
  return _then(_UpdateRequested(
task: null == task ? _self.task : task // ignore: cast_nullable_to_non_nullable
as Task,
  ));
}

/// Create a copy of TaskEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TaskCopyWith<$Res> get task {
  
  return $TaskCopyWith<$Res>(_self.task, (value) {
    return _then(_self.copyWith(task: value));
  });
}
}

/// @nodoc


class _DeleteRequested implements TaskEvent {
  const _DeleteRequested({required this.taskId});
  

 final  String taskId;

/// Create a copy of TaskEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeleteRequestedCopyWith<_DeleteRequested> get copyWith => __$DeleteRequestedCopyWithImpl<_DeleteRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteRequested&&(identical(other.taskId, taskId) || other.taskId == taskId));
}


@override
int get hashCode => Object.hash(runtimeType,taskId);

@override
String toString() {
  return 'TaskEvent.deleteRequested(taskId: $taskId)';
}


}

/// @nodoc
abstract mixin class _$DeleteRequestedCopyWith<$Res> implements $TaskEventCopyWith<$Res> {
  factory _$DeleteRequestedCopyWith(_DeleteRequested value, $Res Function(_DeleteRequested) _then) = __$DeleteRequestedCopyWithImpl;
@useResult
$Res call({
 String taskId
});




}
/// @nodoc
class __$DeleteRequestedCopyWithImpl<$Res>
    implements _$DeleteRequestedCopyWith<$Res> {
  __$DeleteRequestedCopyWithImpl(this._self, this._then);

  final _DeleteRequested _self;
  final $Res Function(_DeleteRequested) _then;

/// Create a copy of TaskEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? taskId = null,}) {
  return _then(_DeleteRequested(
taskId: null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ToggleRequested implements TaskEvent {
  const _ToggleRequested({required this.taskId});
  

 final  String taskId;

/// Create a copy of TaskEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ToggleRequestedCopyWith<_ToggleRequested> get copyWith => __$ToggleRequestedCopyWithImpl<_ToggleRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ToggleRequested&&(identical(other.taskId, taskId) || other.taskId == taskId));
}


@override
int get hashCode => Object.hash(runtimeType,taskId);

@override
String toString() {
  return 'TaskEvent.toggleRequested(taskId: $taskId)';
}


}

/// @nodoc
abstract mixin class _$ToggleRequestedCopyWith<$Res> implements $TaskEventCopyWith<$Res> {
  factory _$ToggleRequestedCopyWith(_ToggleRequested value, $Res Function(_ToggleRequested) _then) = __$ToggleRequestedCopyWithImpl;
@useResult
$Res call({
 String taskId
});




}
/// @nodoc
class __$ToggleRequestedCopyWithImpl<$Res>
    implements _$ToggleRequestedCopyWith<$Res> {
  __$ToggleRequestedCopyWithImpl(this._self, this._then);

  final _ToggleRequested _self;
  final $Res Function(_ToggleRequested) _then;

/// Create a copy of TaskEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? taskId = null,}) {
  return _then(_ToggleRequested(
taskId: null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _UndoCompleteRequested implements TaskEvent {
  const _UndoCompleteRequested({required this.taskId});
  

 final  String taskId;

/// Create a copy of TaskEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UndoCompleteRequestedCopyWith<_UndoCompleteRequested> get copyWith => __$UndoCompleteRequestedCopyWithImpl<_UndoCompleteRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UndoCompleteRequested&&(identical(other.taskId, taskId) || other.taskId == taskId));
}


@override
int get hashCode => Object.hash(runtimeType,taskId);

@override
String toString() {
  return 'TaskEvent.undoCompleteRequested(taskId: $taskId)';
}


}

/// @nodoc
abstract mixin class _$UndoCompleteRequestedCopyWith<$Res> implements $TaskEventCopyWith<$Res> {
  factory _$UndoCompleteRequestedCopyWith(_UndoCompleteRequested value, $Res Function(_UndoCompleteRequested) _then) = __$UndoCompleteRequestedCopyWithImpl;
@useResult
$Res call({
 String taskId
});




}
/// @nodoc
class __$UndoCompleteRequestedCopyWithImpl<$Res>
    implements _$UndoCompleteRequestedCopyWith<$Res> {
  __$UndoCompleteRequestedCopyWithImpl(this._self, this._then);

  final _UndoCompleteRequested _self;
  final $Res Function(_UndoCompleteRequested) _then;

/// Create a copy of TaskEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? taskId = null,}) {
  return _then(_UndoCompleteRequested(
taskId: null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _SearchRequested implements TaskEvent {
  const _SearchRequested({required this.query});
  

 final  String query;

/// Create a copy of TaskEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchRequestedCopyWith<_SearchRequested> get copyWith => __$SearchRequestedCopyWithImpl<_SearchRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SearchRequested&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode => Object.hash(runtimeType,query);

@override
String toString() {
  return 'TaskEvent.searchRequested(query: $query)';
}


}

/// @nodoc
abstract mixin class _$SearchRequestedCopyWith<$Res> implements $TaskEventCopyWith<$Res> {
  factory _$SearchRequestedCopyWith(_SearchRequested value, $Res Function(_SearchRequested) _then) = __$SearchRequestedCopyWithImpl;
@useResult
$Res call({
 String query
});




}
/// @nodoc
class __$SearchRequestedCopyWithImpl<$Res>
    implements _$SearchRequestedCopyWith<$Res> {
  __$SearchRequestedCopyWithImpl(this._self, this._then);

  final _SearchRequested _self;
  final $Res Function(_SearchRequested) _then;

/// Create a copy of TaskEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(_SearchRequested(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _FilterRequested implements TaskEvent {
  const _FilterRequested({required this.filter});
  

 final  TaskFilter filter;

/// Create a copy of TaskEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FilterRequestedCopyWith<_FilterRequested> get copyWith => __$FilterRequestedCopyWithImpl<_FilterRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FilterRequested&&(identical(other.filter, filter) || other.filter == filter));
}


@override
int get hashCode => Object.hash(runtimeType,filter);

@override
String toString() {
  return 'TaskEvent.filterRequested(filter: $filter)';
}


}

/// @nodoc
abstract mixin class _$FilterRequestedCopyWith<$Res> implements $TaskEventCopyWith<$Res> {
  factory _$FilterRequestedCopyWith(_FilterRequested value, $Res Function(_FilterRequested) _then) = __$FilterRequestedCopyWithImpl;
@useResult
$Res call({
 TaskFilter filter
});




}
/// @nodoc
class __$FilterRequestedCopyWithImpl<$Res>
    implements _$FilterRequestedCopyWith<$Res> {
  __$FilterRequestedCopyWithImpl(this._self, this._then);

  final _FilterRequested _self;
  final $Res Function(_FilterRequested) _then;

/// Create a copy of TaskEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? filter = null,}) {
  return _then(_FilterRequested(
filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as TaskFilter,
  ));
}


}

/// @nodoc


class _SortRequested implements TaskEvent {
  const _SortRequested({required this.sort});
  

 final  TaskSort sort;

/// Create a copy of TaskEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SortRequestedCopyWith<_SortRequested> get copyWith => __$SortRequestedCopyWithImpl<_SortRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SortRequested&&(identical(other.sort, sort) || other.sort == sort));
}


@override
int get hashCode => Object.hash(runtimeType,sort);

@override
String toString() {
  return 'TaskEvent.sortRequested(sort: $sort)';
}


}

/// @nodoc
abstract mixin class _$SortRequestedCopyWith<$Res> implements $TaskEventCopyWith<$Res> {
  factory _$SortRequestedCopyWith(_SortRequested value, $Res Function(_SortRequested) _then) = __$SortRequestedCopyWithImpl;
@useResult
$Res call({
 TaskSort sort
});




}
/// @nodoc
class __$SortRequestedCopyWithImpl<$Res>
    implements _$SortRequestedCopyWith<$Res> {
  __$SortRequestedCopyWithImpl(this._self, this._then);

  final _SortRequested _self;
  final $Res Function(_SortRequested) _then;

/// Create a copy of TaskEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? sort = null,}) {
  return _then(_SortRequested(
sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as TaskSort,
  ));
}


}

/// @nodoc


class _SyncRequested implements TaskEvent {
  const _SyncRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SyncRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TaskEvent.syncRequested()';
}


}




/// @nodoc


class _ConnectivityChanged implements TaskEvent {
  const _ConnectivityChanged({required this.online});
  

 final  bool online;

/// Create a copy of TaskEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConnectivityChangedCopyWith<_ConnectivityChanged> get copyWith => __$ConnectivityChangedCopyWithImpl<_ConnectivityChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConnectivityChanged&&(identical(other.online, online) || other.online == online));
}


@override
int get hashCode => Object.hash(runtimeType,online);

@override
String toString() {
  return 'TaskEvent.connectivityChanged(online: $online)';
}


}

/// @nodoc
abstract mixin class _$ConnectivityChangedCopyWith<$Res> implements $TaskEventCopyWith<$Res> {
  factory _$ConnectivityChangedCopyWith(_ConnectivityChanged value, $Res Function(_ConnectivityChanged) _then) = __$ConnectivityChangedCopyWithImpl;
@useResult
$Res call({
 bool online
});




}
/// @nodoc
class __$ConnectivityChangedCopyWithImpl<$Res>
    implements _$ConnectivityChangedCopyWith<$Res> {
  __$ConnectivityChangedCopyWithImpl(this._self, this._then);

  final _ConnectivityChanged _self;
  final $Res Function(_ConnectivityChanged) _then;

/// Create a copy of TaskEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? online = null,}) {
  return _then(_ConnectivityChanged(
online: null == online ? _self.online : online // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _SyncStatusChanged implements TaskEvent {
  const _SyncStatusChanged({required this.status});
  

 final  AppSyncStatus status;

/// Create a copy of TaskEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SyncStatusChangedCopyWith<_SyncStatusChanged> get copyWith => __$SyncStatusChangedCopyWithImpl<_SyncStatusChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SyncStatusChanged&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode => Object.hash(runtimeType,status);

@override
String toString() {
  return 'TaskEvent.syncStatusChanged(status: $status)';
}


}

/// @nodoc
abstract mixin class _$SyncStatusChangedCopyWith<$Res> implements $TaskEventCopyWith<$Res> {
  factory _$SyncStatusChangedCopyWith(_SyncStatusChanged value, $Res Function(_SyncStatusChanged) _then) = __$SyncStatusChangedCopyWithImpl;
@useResult
$Res call({
 AppSyncStatus status
});




}
/// @nodoc
class __$SyncStatusChangedCopyWithImpl<$Res>
    implements _$SyncStatusChangedCopyWith<$Res> {
  __$SyncStatusChangedCopyWithImpl(this._self, this._then);

  final _SyncStatusChanged _self;
  final $Res Function(_SyncStatusChanged) _then;

/// Create a copy of TaskEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? status = null,}) {
  return _then(_SyncStatusChanged(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AppSyncStatus,
  ));
}


}

/// @nodoc


class _Cleared implements TaskEvent {
  const _Cleared();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Cleared);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TaskEvent.cleared()';
}


}




/// @nodoc
mixin _$TaskState {

 TaskViewStatus get status; List<DisplayTask> get visibleTasks; String get query; TaskFilter get filter; TaskSort get sort; bool get isOnline; AppSyncStatus get syncStatus; bool get hasMore; bool get isLoadingMore; bool get isLoadingDetails; int get pageSize; DisplayTask? get selectedTask; String? get userId; String? get message; String? get undoCompleteTaskId;
/// Create a copy of TaskState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TaskStateCopyWith<TaskState> get copyWith => _$TaskStateCopyWithImpl<TaskState>(this as TaskState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.visibleTasks, visibleTasks)&&(identical(other.query, query) || other.query == query)&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.sort, sort) || other.sort == sort)&&(identical(other.isOnline, isOnline) || other.isOnline == isOnline)&&(identical(other.syncStatus, syncStatus) || other.syncStatus == syncStatus)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.isLoadingDetails, isLoadingDetails) || other.isLoadingDetails == isLoadingDetails)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize)&&(identical(other.selectedTask, selectedTask) || other.selectedTask == selectedTask)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.message, message) || other.message == message)&&(identical(other.undoCompleteTaskId, undoCompleteTaskId) || other.undoCompleteTaskId == undoCompleteTaskId));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(visibleTasks),query,filter,sort,isOnline,syncStatus,hasMore,isLoadingMore,isLoadingDetails,pageSize,selectedTask,userId,message,undoCompleteTaskId);

@override
String toString() {
  return 'TaskState(status: $status, visibleTasks: $visibleTasks, query: $query, filter: $filter, sort: $sort, isOnline: $isOnline, syncStatus: $syncStatus, hasMore: $hasMore, isLoadingMore: $isLoadingMore, isLoadingDetails: $isLoadingDetails, pageSize: $pageSize, selectedTask: $selectedTask, userId: $userId, message: $message, undoCompleteTaskId: $undoCompleteTaskId)';
}


}

/// @nodoc
abstract mixin class $TaskStateCopyWith<$Res>  {
  factory $TaskStateCopyWith(TaskState value, $Res Function(TaskState) _then) = _$TaskStateCopyWithImpl;
@useResult
$Res call({
 TaskViewStatus status, List<DisplayTask> visibleTasks, String query, TaskFilter filter, TaskSort sort, bool isOnline, AppSyncStatus syncStatus, bool hasMore, bool isLoadingMore, bool isLoadingDetails, int pageSize, DisplayTask? selectedTask, String? userId, String? message, String? undoCompleteTaskId
});




}
/// @nodoc
class _$TaskStateCopyWithImpl<$Res>
    implements $TaskStateCopyWith<$Res> {
  _$TaskStateCopyWithImpl(this._self, this._then);

  final TaskState _self;
  final $Res Function(TaskState) _then;

/// Create a copy of TaskState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? visibleTasks = null,Object? query = null,Object? filter = null,Object? sort = null,Object? isOnline = null,Object? syncStatus = null,Object? hasMore = null,Object? isLoadingMore = null,Object? isLoadingDetails = null,Object? pageSize = null,Object? selectedTask = freezed,Object? userId = freezed,Object? message = freezed,Object? undoCompleteTaskId = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TaskViewStatus,visibleTasks: null == visibleTasks ? _self.visibleTasks : visibleTasks // ignore: cast_nullable_to_non_nullable
as List<DisplayTask>,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as TaskFilter,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as TaskSort,isOnline: null == isOnline ? _self.isOnline : isOnline // ignore: cast_nullable_to_non_nullable
as bool,syncStatus: null == syncStatus ? _self.syncStatus : syncStatus // ignore: cast_nullable_to_non_nullable
as AppSyncStatus,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,isLoadingDetails: null == isLoadingDetails ? _self.isLoadingDetails : isLoadingDetails // ignore: cast_nullable_to_non_nullable
as bool,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,selectedTask: freezed == selectedTask ? _self.selectedTask : selectedTask // ignore: cast_nullable_to_non_nullable
as DisplayTask?,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,undoCompleteTaskId: freezed == undoCompleteTaskId ? _self.undoCompleteTaskId : undoCompleteTaskId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TaskState].
extension TaskStatePatterns on TaskState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TaskState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TaskState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TaskState value)  $default,){
final _that = this;
switch (_that) {
case _TaskState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TaskState value)?  $default,){
final _that = this;
switch (_that) {
case _TaskState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TaskViewStatus status,  List<DisplayTask> visibleTasks,  String query,  TaskFilter filter,  TaskSort sort,  bool isOnline,  AppSyncStatus syncStatus,  bool hasMore,  bool isLoadingMore,  bool isLoadingDetails,  int pageSize,  DisplayTask? selectedTask,  String? userId,  String? message,  String? undoCompleteTaskId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TaskState() when $default != null:
return $default(_that.status,_that.visibleTasks,_that.query,_that.filter,_that.sort,_that.isOnline,_that.syncStatus,_that.hasMore,_that.isLoadingMore,_that.isLoadingDetails,_that.pageSize,_that.selectedTask,_that.userId,_that.message,_that.undoCompleteTaskId);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TaskViewStatus status,  List<DisplayTask> visibleTasks,  String query,  TaskFilter filter,  TaskSort sort,  bool isOnline,  AppSyncStatus syncStatus,  bool hasMore,  bool isLoadingMore,  bool isLoadingDetails,  int pageSize,  DisplayTask? selectedTask,  String? userId,  String? message,  String? undoCompleteTaskId)  $default,) {final _that = this;
switch (_that) {
case _TaskState():
return $default(_that.status,_that.visibleTasks,_that.query,_that.filter,_that.sort,_that.isOnline,_that.syncStatus,_that.hasMore,_that.isLoadingMore,_that.isLoadingDetails,_that.pageSize,_that.selectedTask,_that.userId,_that.message,_that.undoCompleteTaskId);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TaskViewStatus status,  List<DisplayTask> visibleTasks,  String query,  TaskFilter filter,  TaskSort sort,  bool isOnline,  AppSyncStatus syncStatus,  bool hasMore,  bool isLoadingMore,  bool isLoadingDetails,  int pageSize,  DisplayTask? selectedTask,  String? userId,  String? message,  String? undoCompleteTaskId)?  $default,) {final _that = this;
switch (_that) {
case _TaskState() when $default != null:
return $default(_that.status,_that.visibleTasks,_that.query,_that.filter,_that.sort,_that.isOnline,_that.syncStatus,_that.hasMore,_that.isLoadingMore,_that.isLoadingDetails,_that.pageSize,_that.selectedTask,_that.userId,_that.message,_that.undoCompleteTaskId);case _:
  return null;

}
}

}

/// @nodoc


class _TaskState implements TaskState {
  const _TaskState({this.status = TaskViewStatus.initial, final  List<DisplayTask> visibleTasks = const <DisplayTask>[], this.query = '', this.filter = TaskFilter.all, this.sort = TaskSort.dueDate, this.isOnline = true, this.syncStatus = AppSyncStatus.synced, this.hasMore = true, this.isLoadingMore = false, this.isLoadingDetails = false, this.pageSize = 30, this.selectedTask, this.userId, this.message, this.undoCompleteTaskId}): _visibleTasks = visibleTasks;
  

@override@JsonKey() final  TaskViewStatus status;
 final  List<DisplayTask> _visibleTasks;
@override@JsonKey() List<DisplayTask> get visibleTasks {
  if (_visibleTasks is EqualUnmodifiableListView) return _visibleTasks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_visibleTasks);
}

@override@JsonKey() final  String query;
@override@JsonKey() final  TaskFilter filter;
@override@JsonKey() final  TaskSort sort;
@override@JsonKey() final  bool isOnline;
@override@JsonKey() final  AppSyncStatus syncStatus;
@override@JsonKey() final  bool hasMore;
@override@JsonKey() final  bool isLoadingMore;
@override@JsonKey() final  bool isLoadingDetails;
@override@JsonKey() final  int pageSize;
@override final  DisplayTask? selectedTask;
@override final  String? userId;
@override final  String? message;
@override final  String? undoCompleteTaskId;

/// Create a copy of TaskState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TaskStateCopyWith<_TaskState> get copyWith => __$TaskStateCopyWithImpl<_TaskState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TaskState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._visibleTasks, _visibleTasks)&&(identical(other.query, query) || other.query == query)&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.sort, sort) || other.sort == sort)&&(identical(other.isOnline, isOnline) || other.isOnline == isOnline)&&(identical(other.syncStatus, syncStatus) || other.syncStatus == syncStatus)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.isLoadingDetails, isLoadingDetails) || other.isLoadingDetails == isLoadingDetails)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize)&&(identical(other.selectedTask, selectedTask) || other.selectedTask == selectedTask)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.message, message) || other.message == message)&&(identical(other.undoCompleteTaskId, undoCompleteTaskId) || other.undoCompleteTaskId == undoCompleteTaskId));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_visibleTasks),query,filter,sort,isOnline,syncStatus,hasMore,isLoadingMore,isLoadingDetails,pageSize,selectedTask,userId,message,undoCompleteTaskId);

@override
String toString() {
  return 'TaskState(status: $status, visibleTasks: $visibleTasks, query: $query, filter: $filter, sort: $sort, isOnline: $isOnline, syncStatus: $syncStatus, hasMore: $hasMore, isLoadingMore: $isLoadingMore, isLoadingDetails: $isLoadingDetails, pageSize: $pageSize, selectedTask: $selectedTask, userId: $userId, message: $message, undoCompleteTaskId: $undoCompleteTaskId)';
}


}

/// @nodoc
abstract mixin class _$TaskStateCopyWith<$Res> implements $TaskStateCopyWith<$Res> {
  factory _$TaskStateCopyWith(_TaskState value, $Res Function(_TaskState) _then) = __$TaskStateCopyWithImpl;
@override @useResult
$Res call({
 TaskViewStatus status, List<DisplayTask> visibleTasks, String query, TaskFilter filter, TaskSort sort, bool isOnline, AppSyncStatus syncStatus, bool hasMore, bool isLoadingMore, bool isLoadingDetails, int pageSize, DisplayTask? selectedTask, String? userId, String? message, String? undoCompleteTaskId
});




}
/// @nodoc
class __$TaskStateCopyWithImpl<$Res>
    implements _$TaskStateCopyWith<$Res> {
  __$TaskStateCopyWithImpl(this._self, this._then);

  final _TaskState _self;
  final $Res Function(_TaskState) _then;

/// Create a copy of TaskState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? visibleTasks = null,Object? query = null,Object? filter = null,Object? sort = null,Object? isOnline = null,Object? syncStatus = null,Object? hasMore = null,Object? isLoadingMore = null,Object? isLoadingDetails = null,Object? pageSize = null,Object? selectedTask = freezed,Object? userId = freezed,Object? message = freezed,Object? undoCompleteTaskId = freezed,}) {
  return _then(_TaskState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TaskViewStatus,visibleTasks: null == visibleTasks ? _self._visibleTasks : visibleTasks // ignore: cast_nullable_to_non_nullable
as List<DisplayTask>,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as TaskFilter,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as TaskSort,isOnline: null == isOnline ? _self.isOnline : isOnline // ignore: cast_nullable_to_non_nullable
as bool,syncStatus: null == syncStatus ? _self.syncStatus : syncStatus // ignore: cast_nullable_to_non_nullable
as AppSyncStatus,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,isLoadingDetails: null == isLoadingDetails ? _self.isLoadingDetails : isLoadingDetails // ignore: cast_nullable_to_non_nullable
as bool,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,selectedTask: freezed == selectedTask ? _self.selectedTask : selectedTask // ignore: cast_nullable_to_non_nullable
as DisplayTask?,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,undoCompleteTaskId: freezed == undoCompleteTaskId ? _self.undoCompleteTaskId : undoCompleteTaskId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
