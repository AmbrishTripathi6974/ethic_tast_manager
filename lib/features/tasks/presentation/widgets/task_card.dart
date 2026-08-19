import 'package:flutter/material.dart';
import 'package:task_manager/core/theme/app_colors.dart';
import 'package:task_manager/core/theme/app_spacing.dart';
import 'package:task_manager/core/utils/date_formatters.dart';
import 'package:task_manager/features/tasks/domain/entities/display_task.dart';
import 'package:task_manager/features/tasks/domain/entities/task.dart';

class TaskCard extends StatelessWidget {
  const TaskCard({
    super.key,
    required this.item,
    required this.onOpen,
    required this.onToggle,
    required this.onEdit,
    required this.onDelete,
  });

  final DisplayTask item;
  final VoidCallback onOpen;
  final VoidCallback onToggle;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final task = item.task;
    final scheme = Theme.of(context).colorScheme;
    final now = DateTime.now();
    final dueLocal = task.dueDate.toLocal();
    final isOverdue =
        !task.isCompleted &&
        DateTime(
          dueLocal.year,
          dueLocal.month,
          dueLocal.day,
        ).isBefore(DateTime(now.year, now.month, now.day));
    final radius = BorderRadius.circular(AppSpacing.radiusMd);
    final accent = _priorityColor(task.priority);
    final description = task.description.trim();

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 180),
      opacity: task.isCompleted ? 0.72 : 1,
      child: Card(
        elevation: 0,
        margin: const EdgeInsets.only(bottom: AppSpacing.sm),
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: BorderSide(color: scheme.outline.withValues(alpha: 0.7)),
        ),
        child: InkWell(
          onTap: onOpen,
          borderRadius: radius,
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  width: 3,
                  color: task.isCompleted
                      ? scheme.outline.withValues(alpha: 0.5)
                      : accent,
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.sm,
                      12,
                      AppSpacing.xs,
                      12,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Checkbox(
                            value: task.isCompleted,
                            onChanged: task.isCompleted
                                ? null
                                : (_) => onToggle(),
                            shape: const CircleBorder(),
                            side: BorderSide(
                              color: task.isCompleted
                                  ? scheme.outline
                                  : scheme.primary,
                              width: 1.6,
                            ),
                            visualDensity: VisualDensity.compact,
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                            semanticLabel: task.isCompleted
                                ? 'Completed'
                                : 'Mark as completed',
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                task.title,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context).textTheme.titleSmall
                                    ?.copyWith(
                                      fontWeight: FontWeight.w600,
                                      decoration: task.isCompleted
                                          ? TextDecoration.lineThrough
                                          : null,
                                      color: task.isCompleted
                                          ? scheme.onSurface.withValues(
                                              alpha: 0.55,
                                            )
                                          : null,
                                    ),
                              ),
                              if (description.isNotEmpty) ...[
                                const SizedBox(height: 2),
                                Text(
                                  description,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context).textTheme.bodySmall
                                      ?.copyWith(
                                        color: scheme.onSurface.withValues(
                                          alpha: 0.58,
                                        ),
                                      ),
                                ),
                              ],
                              const SizedBox(height: AppSpacing.sm),
                              Wrap(
                                spacing: AppSpacing.sm,
                                runSpacing: AppSpacing.xs,
                                children: [
                                  _DueChip(
                                    label: DateFormatters.dueLabel(
                                      task.dueDate,
                                      markOverdue: isOverdue,
                                    ),
                                    isOverdue: isOverdue,
                                  ),
                                  _PriorityMark(priority: task.priority),
                                  if (item.syncStatus != SyncUiStatus.synced)
                                    _SyncMark(status: item.syncStatus),
                                ],
                              ),
                            ],
                          ),
                        ),
                        PopupMenuButton<String>(
                          tooltip: 'Task actions',
                          onSelected: (value) {
                            switch (value) {
                              case 'edit':
                                onEdit();
                              case 'delete':
                                onDelete();
                            }
                          },
                          itemBuilder: (context) => [
                            if (!task.isCompleted)
                              const PopupMenuItem(
                                value: 'edit',
                                child: Text('Edit'),
                              ),
                            PopupMenuItem(
                              value: 'delete',
                              child: Text(
                                'Delete',
                                style: TextStyle(color: scheme.error),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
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

class _DueChip extends StatelessWidget {
  const _DueChip({required this.label, required this.isOverdue});

  final String label;
  final bool isOverdue;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final color = isOverdue
        ? AppColors.terracotta
        : scheme.onSurface.withValues(alpha: 0.7);
    return _MetaPill(
      icon: Icons.calendar_today_rounded,
      label: label,
      foreground: color,
      background: isOverdue
          ? AppColors.terracotta.withValues(alpha: 0.12)
          : scheme.surfaceContainerHigh,
    );
  }
}

class _PriorityMark extends StatelessWidget {
  const _PriorityMark({required this.priority});

  final TaskPriority priority;

  @override
  Widget build(BuildContext context) {
    final color = _priorityColor(priority);
    return _MetaPill(
      icon: Icons.flag_rounded,
      label: priority.label,
      foreground: color,
      background: color.withValues(alpha: 0.12),
    );
  }
}

class _SyncMark extends StatelessWidget {
  const _SyncMark({required this.status});

  final SyncUiStatus status;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final failed = status == SyncUiStatus.failed;
    return _MetaPill(
      icon: failed ? Icons.sync_problem_rounded : Icons.cloud_upload_outlined,
      label: failed ? 'Sync failed' : 'Pending sync',
      foreground: failed
          ? scheme.error
          : scheme.onSurface.withValues(alpha: 0.7),
      background: failed
          ? scheme.error.withValues(alpha: 0.12)
          : scheme.surfaceContainerHigh,
    );
  }
}

class _MetaPill extends StatelessWidget {
  const _MetaPill({
    required this.icon,
    required this.label,
    required this.foreground,
    required this.background,
  });

  final IconData icon;
  final String label;
  final Color foreground;
  final Color background;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 13, color: foreground),
            const SizedBox(width: 4),
            Text(
              label,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: foreground,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
