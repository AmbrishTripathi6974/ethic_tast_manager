import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:task_manager/core/theme/app_colors.dart';
import 'package:task_manager/core/theme/app_spacing.dart';
import 'package:task_manager/core/utils/date_formatters.dart';
import 'package:task_manager/core/widgets/app_empty_state.dart';
import 'package:task_manager/features/tasks/data/sync/app_sync_status.dart';
import 'package:task_manager/features/tasks/domain/entities/display_task.dart';
import 'package:task_manager/features/tasks/domain/entities/task.dart';
import 'package:task_manager/features/tasks/presentation/bloc/task_bloc.dart';
import 'package:task_manager/features/tasks/presentation/widgets/confirm_delete_dialog.dart';
import 'package:task_manager/features/tasks/presentation/widgets/sync_indicator.dart';
import 'package:task_manager/features/tasks/presentation/widgets/task_message_snackbar.dart';

class TaskDetailsScreen extends StatefulWidget {
  const TaskDetailsScreen({super.key, required this.taskId});

  final String taskId;

  @override
  State<TaskDetailsScreen> createState() => _TaskDetailsScreenState();
}

class _TaskDetailsScreenState extends State<TaskDetailsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<TaskBloc>().add(
      TaskEvent.detailsRequested(taskId: widget.taskId),
    );
  }

  DisplayTask? _itemFor(TaskState state) {
    if (state.selectedTask?.task.id == widget.taskId) {
      return state.selectedTask;
    }
    return state.visibleTasks
        .where((task) => task.task.id == widget.taskId)
        .firstOrNull;
  }

  void _openEdit() => context.push('/tasks/${widget.taskId}/edit');

  @override
  Widget build(BuildContext context) {
    return BlocListener<TaskBloc, TaskState>(
      listenWhen: (previous, current) =>
          current.message != null && previous.message != current.message,
      listener: showTaskMessageSnackBar,
      child: BlocBuilder<TaskBloc, TaskState>(
        builder: (context, state) {
          final item = _itemFor(state);
          if (item == null) {
            return Scaffold(
              appBar: AppBar(title: const Text('Task')),
              body: Center(
                child: state.isLoadingDetails
                    ? const CircularProgressIndicator()
                    : const AppEmptyState(
                        icon: Icons.inbox_outlined,
                        title: 'This task is no longer available.',
                      ),
              ),
            );
          }
          final task = item.task;
          final scheme = Theme.of(context).colorScheme;
          final textTheme = Theme.of(context).textTheme;
          final description = task.description.trim();
          final now = DateTime.now();
          final dueLocal = task.dueDate.toLocal();
          final isOverdue =
              !task.isCompleted &&
              DateTime(
                dueLocal.year,
                dueLocal.month,
                dueLocal.day,
              ).isBefore(DateTime(now.year, now.month, now.day));
          final dueColor = isOverdue
              ? AppColors.terracotta
              : scheme.onSurface;
          final priorityColor = _priorityColor(task.priority);
          final canEdit = !task.isCompleted;
          final showSync =
              item.syncStatus != SyncUiStatus.synced || !state.isOnline;

          return Scaffold(
            appBar: AppBar(
              title: const Text('Task'),
              actions: [
                if (canEdit)
                  IconButton(
                    tooltip: 'Edit',
                    onPressed: _openEdit,
                    icon: const Icon(Icons.edit_outlined),
                  ),
                IconButton(
                  tooltip: 'Delete',
                  onPressed: () async {
                    final confirmed = await confirmDeleteDialog(
                      context,
                      title: task.title,
                    );
                    if (!confirmed || !context.mounted) {
                      return;
                    }
                    context.read<TaskBloc>().add(
                      TaskEvent.deleteRequested(taskId: widget.taskId),
                    );
                    FocusManager.instance.primaryFocus?.unfocus();
                    if (context.canPop()) {
                      context.pop();
                    } else {
                      context.go('/tasks');
                    }
                  },
                  icon: const Icon(Icons.delete_outline),
                ),
              ],
            ),
            body: SafeArea(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  AppSpacing.sm,
                  AppSpacing.lg,
                  AppSpacing.xxl,
                ),
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Checkbox(
                        value: task.isCompleted,
                        onChanged: task.isCompleted
                            ? null
                            : (_) => context.read<TaskBloc>().add(
                                TaskEvent.toggleRequested(
                                  taskId: widget.taskId,
                                ),
                              ),
                        shape: const CircleBorder(),
                        side: BorderSide(
                          color: task.isCompleted
                              ? scheme.outline
                              : scheme.primary,
                          width: 1.6,
                        ),
                        visualDensity: VisualDensity.compact,
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        semanticLabel: task.isCompleted
                            ? 'Completed'
                            : 'Mark as completed',
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Text(
                          task.title,
                          style: textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w600,
                            height: 1.25,
                            decoration: task.isCompleted
                                ? TextDecoration.lineThrough
                                : null,
                            color: task.isCompleted
                                ? scheme.onSurface.withValues(alpha: 0.55)
                                : null,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  _DetailRow(
                    icon: Icons.notes_outlined,
                    title: description.isEmpty ? 'Add details' : description,
                    muted: description.isEmpty,
                    onTap: canEdit ? _openEdit : null,
                  ),
                  _DetailRow(
                    icon: Icons.calendar_today_rounded,
                    title:
                        '${DateFormatters.dueLabel(task.dueDate, markOverdue: isOverdue)} · ${DateFormatters.date(task.dueDate)}',
                    foreground: dueColor,
                    onTap: canEdit ? _openEdit : null,
                  ),
                  _DetailRow(
                    icon: Icons.flag_rounded,
                    title: task.priority.label,
                    foreground: priorityColor,
                    onTap: canEdit ? _openEdit : null,
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.sm,
                      AppSpacing.md,
                      AppSpacing.sm,
                      AppSpacing.sm,
                    ),
                    child: Center(
                      child: Text(
                        'Created · ${DateFormatters.date(task.createdAt)}',
                        textAlign: TextAlign.center,
                        style: textTheme.bodySmall?.copyWith(
                          color: scheme.onSurface.withValues(alpha: 0.5),
                        ),
                      ),
                    ),
                  ),
                  if (showSync)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(
                        40,
                        AppSpacing.sm,
                        AppSpacing.sm,
                        0,
                      ),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: SyncIndicator(
                          status: switch (item.syncStatus) {
                            SyncUiStatus.synced => AppSyncStatus.synced,
                            SyncUiStatus.pending => AppSyncStatus.pending,
                            SyncUiStatus.failed => AppSyncStatus.failed,
                          },
                          isOnline: state.isOnline,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

Color _priorityColor(TaskPriority priority) {
  return switch (priority) {
    TaskPriority.high => AppColors.terracotta,
    TaskPriority.medium => AppColors.amber,
    TaskPriority.low => AppColors.sage,
  };
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.icon,
    required this.title,
    this.foreground,
    this.muted = false,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final Color? foreground;
  final bool muted;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final color = muted
        ? scheme.onSurface.withValues(alpha: 0.45)
        : (foreground ?? scheme.onSurface);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.md,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(icon, size: 22, color: color),
            const SizedBox(width: AppSpacing.lg),
            Expanded(
              child: Text(
                title,
                style: textTheme.bodyLarge?.copyWith(
                  color: color,
                  height: 1.25,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
