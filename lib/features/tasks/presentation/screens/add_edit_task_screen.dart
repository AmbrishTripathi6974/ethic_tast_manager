import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:task_manager/core/theme/app_colors.dart';
import 'package:task_manager/core/theme/app_spacing.dart';
import 'package:task_manager/core/utils/validators.dart';
import 'package:task_manager/core/widgets/section_card.dart';
import 'package:task_manager/features/tasks/domain/entities/task.dart';
import 'package:task_manager/features/tasks/presentation/bloc/task_bloc.dart';

class AddEditTaskScreen extends StatefulWidget {
  const AddEditTaskScreen({super.key, this.taskId});

  final String? taskId;

  @override
  State<AddEditTaskScreen> createState() => _AddEditTaskScreenState();
}

class _AddEditTaskScreenState extends State<AddEditTaskScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  TaskPriority _priority = TaskPriority.medium;
  DateTime? _dueDate;
  Task? _existing;
  var _initialized = false;

  bool get _isEditing => widget.taskId != null;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) {
      return;
    }
    _initialized = true;
    final taskId = widget.taskId;
    if (taskId == null) {
      return;
    }
    final state = context.read<TaskBloc>().state;
    final match = state.selectedTask?.task.id == taskId
        ? state.selectedTask?.task
        : state.visibleTasks
              .where((item) => item.task.id == taskId)
              .map((item) => item.task)
              .firstOrNull;
    if (match != null) {
      if (match.isCompleted) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            _dismissKeyboard();
            context.go('/tasks/${match.id}');
          }
        });
        return;
      }
      _applyTask(match);
      return;
    }
    context.read<TaskBloc>().add(TaskEvent.detailsRequested(taskId: taskId));
  }

  void _applyTask(Task match) {
    _existing = match;
    _titleController.text = match.title;
    _descriptionController.text = match.description;
    _priority = match.priority;
    _dueDate = match.dueDate;
  }

  void _dismissKeyboard() {
    FocusManager.instance.primaryFocus?.unfocus();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final selected = await showDatePicker(
      context: context,
      initialDate: _dueDate ?? now,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 5),
    );
    if (selected != null) {
      setState(() => _dueDate = selected);
    }
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    final dueDateError = Validators.requiredDueDate(_dueDate);
    if (dueDateError != null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(dueDateError)));
      return;
    }
    final bloc = context.read<TaskBloc>();
    if (_isEditing && _existing != null) {
      bloc.add(
        TaskEvent.updateRequested(
          task: _existing!.copyWith(
            title: _titleController.text.trim(),
            description: _descriptionController.text.trim(),
            priority: _priority,
            dueDate: _dueDate!,
          ),
        ),
      );
    } else {
      bloc.add(
        TaskEvent.createRequested(
          title: _titleController.text.trim(),
          description: _descriptionController.text.trim(),
          priority: _priority,
          dueDate: _dueDate!,
        ),
      );
    }
    _dismissKeyboard();
    if (context.canPop()) {
      context.pop();
    } else {
      context.go('/tasks');
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return BlocListener<TaskBloc, TaskState>(
      listenWhen: (previous, current) =>
          widget.taskId != null &&
          current.selectedTask?.task.id == widget.taskId &&
          previous.selectedTask != current.selectedTask,
      listener: (context, state) {
        final match = state.selectedTask?.task;
        if (match == null || _existing != null) {
          return;
        }
        if (match.isCompleted) {
          _dismissKeyboard();
          context.go('/tasks/${match.id}');
          return;
        }
        setState(() => _applyTask(match));
      },
      child: PopScope(
        onPopInvokedWithResult: (didPop, result) {
          _dismissKeyboard();
        },
        child: Scaffold(
          appBar: AppBar(title: Text(_isEditing ? 'Edit task' : 'Add task')),
          body: SafeArea(
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.page,
                        AppSpacing.sm,
                        AppSpacing.page,
                        AppSpacing.lg,
                      ),
                      children: [
                        SectionCard(
                          child: Column(
                            children: [
                              TextFormField(
                                controller: _titleController,
                                decoration: const InputDecoration(
                                  labelText: 'Title',
                                ),
                                validator: Validators.requiredTitle,
                              ),
                              const SizedBox(height: AppSpacing.lg),
                              TextFormField(
                                controller: _descriptionController,
                                maxLines: 4,
                                textAlignVertical: TextAlignVertical.top,
                                decoration: const InputDecoration(
                                  labelText: 'Description',
                                  alignLabelWithHint: true,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        SectionCard(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Priority',
                                style: Theme.of(context).textTheme.titleSmall,
                              ),
                              const SizedBox(height: AppSpacing.md),
                              Row(
                                children: [
                                  for (
                                    var i = 0;
                                    i < TaskPriority.values.length;
                                    i++
                                  ) ...[
                                    if (i > 0)
                                      const SizedBox(width: AppSpacing.sm),
                                    Expanded(
                                      child: _PriorityOption(
                                        priority: TaskPriority.values[i],
                                        selected:
                                            _priority == TaskPriority.values[i],
                                        onTap: () {
                                          setState(
                                            () => _priority =
                                                TaskPriority.values[i],
                                          );
                                        },
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        SectionCard(
                          child: InkWell(
                            onTap: _pickDate,
                            borderRadius: BorderRadius.circular(
                              AppSpacing.radiusMd,
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.event_rounded,
                                  size: 22,
                                  color: scheme.primary,
                                ),
                                const SizedBox(width: AppSpacing.lg),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Due date',
                                        style: Theme.of(
                                          context,
                                        ).textTheme.titleSmall,
                                      ),
                                      const SizedBox(height: AppSpacing.xs),
                                      Text(
                                        _dueDate == null
                                            ? 'Choose a due date'
                                            : MaterialLocalizations.of(
                                                context,
                                              ).formatMediumDate(_dueDate!),
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(
                                              color: scheme.onSurface
                                                  .withValues(alpha: 0.7),
                                              height: 1.25,
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                                Icon(
                                  Icons.chevron_right_rounded,
                                  color: scheme.onSurface.withValues(
                                    alpha: 0.55,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.page,
                      AppSpacing.sm,
                      AppSpacing.page,
                      AppSpacing.lg,
                    ),
                    child: FilledButton(
                      onPressed: _submit,
                      child: Text(_isEditing ? 'Save changes' : 'Create task'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _PriorityOption extends StatelessWidget {
  const _PriorityOption({
    required this.priority,
    required this.selected,
    required this.onTap,
  });

  final TaskPriority priority;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final flagColor = switch (priority) {
      TaskPriority.high => AppColors.terracotta,
      TaskPriority.medium => AppColors.amber,
      TaskPriority.low => AppColors.sage,
    };
    return Material(
      color: selected
          ? scheme.primary.withValues(alpha: 0.14)
          : Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        side: BorderSide(
          color: selected
              ? scheme.primary
              : scheme.outline.withValues(alpha: 0.7),
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Column(
            children: [
              Icon(Icons.flag_rounded, size: 18, color: flagColor),
              const SizedBox(height: AppSpacing.xs),
              Text(
                priority.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.labelLarge,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
