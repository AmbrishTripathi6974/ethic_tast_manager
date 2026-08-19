import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_manager/features/tasks/presentation/bloc/task_bloc.dart';

const taskCompletedUndoDuration = Duration(seconds: 5);

void showTaskMessageSnackBar(BuildContext context, TaskState state) {
  final message = state.message;
  if (message == null) {
    return;
  }
  final undoTaskId = message == taskCompletedMessage
      ? state.undoCompleteTaskId
      : null;
  final messenger = ScaffoldMessenger.of(context);
  messenger.hideCurrentSnackBar();
  messenger.showSnackBar(
    SnackBar(
      content: Text(message),
      duration: undoTaskId == null
          ? const Duration(seconds: 4)
          : taskCompletedUndoDuration,
      action: undoTaskId == null
          ? null
          : SnackBarAction(
              label: 'Undo',
              onPressed: () {
                context.read<TaskBloc>().add(
                  TaskEvent.undoCompleteRequested(taskId: undoTaskId),
                );
              },
            ),
    ),
  );
}
