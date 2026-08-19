import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:task_manager/core/theme/app_spacing.dart';
import 'package:task_manager/core/widgets/app_empty_state.dart';
import 'package:task_manager/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:task_manager/features/settings/presentation/cubit/theme_cubit.dart';
import 'package:task_manager/features/tasks/data/sync/app_sync_status.dart';
import 'package:task_manager/features/tasks/domain/entities/display_task.dart';
import 'package:task_manager/features/tasks/domain/entities/task_day_section.dart';
import 'package:task_manager/features/tasks/domain/entities/task_query.dart';
import 'package:task_manager/features/tasks/presentation/bloc/task_bloc.dart';
import 'package:task_manager/features/tasks/presentation/widgets/confirm_delete_dialog.dart';
import 'package:task_manager/features/tasks/presentation/widgets/sync_indicator.dart';
import 'package:task_manager/features/tasks/presentation/widgets/task_card.dart';
import 'package:task_manager/features/tasks/presentation/widgets/task_filter.dart';
import 'package:task_manager/features/tasks/presentation/widgets/task_message_snackbar.dart';
import 'package:task_manager/features/tasks/presentation/widgets/task_search_bar.dart';
import 'package:task_manager/features/tasks/presentation/widgets/task_section_header.dart';

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  final _searchController = TextEditingController();
  final _searchFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      _dismissKeyboard();
    });
  }

  @override
  void dispose() {
    _searchFocusNode.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _dismissKeyboard() {
    _searchFocusNode.unfocus();
    FocusManager.instance.primaryFocus?.unfocus();
  }

  Future<void> _waitForSync(BuildContext context) async {
    final bloc = context.read<TaskBloc>();
    final finished = bloc.stream.firstWhere(
      (state) => state.syncStatus != AppSyncStatus.syncing,
    );
    bloc.add(const TaskEvent.syncRequested());
    try {
      await finished.timeout(const Duration(seconds: 20));
    } on TimeoutException {
      return;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        toolbarHeight: 80,
        title: BlocSelector<TaskBloc, TaskState, int>(
          selector: (state) => state.visibleTasks.length,
          builder: (context, count) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Your tasks',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 2),
                Text(
                  count == 1 ? '1 task' : '$count tasks',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: 0.65),
                  ),
                ),
              ],
            );
          },
        ),
        actions: [
          BlocSelector<TaskBloc, TaskState, (AppSyncStatus, bool)>(
            selector: (state) => (state.syncStatus, state.isOnline),
            builder: (context, selected) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: SyncIndicator(
                  status: selected.$1,
                  isOnline: selected.$2,
                  onRetry: () {
                    context.read<TaskBloc>().add(
                      const TaskEvent.syncRequested(),
                    );
                  },
                ),
              );
            },
          ),
          BlocSelector<TaskBloc, TaskState, TaskSort>(
            selector: (state) => state.sort,
            builder: (context, sort) {
              return PopupMenuButton<TaskSort>(
                tooltip: 'Sort tasks',
                initialValue: sort,
                onSelected: (value) => context.read<TaskBloc>().add(
                  TaskEvent.sortRequested(sort: value),
                ),
                itemBuilder: (context) => const [
                  PopupMenuItem(
                    value: TaskSort.dueDate,
                    child: Text('Due date'),
                  ),
                  PopupMenuItem(
                    value: TaskSort.priority,
                    child: Text('Priority'),
                  ),
                ],
                icon: const Icon(Icons.sort_rounded),
              );
            },
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_horiz_rounded),
            onSelected: (value) {
              switch (value) {
                case 'light':
                  context.read<ThemeCubit>().setThemeMode(ThemeMode.light);
                case 'dark':
                  context.read<ThemeCubit>().setThemeMode(ThemeMode.dark);
                case 'system':
                  context.read<ThemeCubit>().setThemeMode(ThemeMode.system);
                case 'logout':
                  context.read<TaskBloc>().add(const TaskEvent.cleared());
                  context.read<AuthBloc>().add(
                    const AuthEvent.signOutRequested(),
                  );
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'light', child: Text('Light theme')),
              const PopupMenuItem(value: 'dark', child: Text('Dark theme')),
              const PopupMenuItem(value: 'system', child: Text('System theme')),
              const PopupMenuDivider(),
              const PopupMenuItem(value: 'logout', child: Text('Log out')),
            ],
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          _dismissKeyboard();
          context.push('/tasks/new');
        },
        tooltip: 'Add task',
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add task'),
      ),
      body: BlocListener<TaskBloc, TaskState>(
        listenWhen: (previous, current) =>
            current.message != null && previous.message != current.message,
        listener: showTaskMessageSnackBar,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.page,
                AppSpacing.sm,
                AppSpacing.page,
                AppSpacing.md,
              ),
              child: TaskSearchBar(
                controller: _searchController,
                focusNode: _searchFocusNode,
                onChanged: (query) => context.read<TaskBloc>().add(
                  TaskEvent.searchRequested(query: query),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.page,
                0,
                AppSpacing.page,
                AppSpacing.md,
              ),
              child: BlocSelector<TaskBloc, TaskState, TaskFilter>(
                selector: (state) => state.filter,
                builder: (context, filter) {
                  return TaskFilterBar(
                    selected: filter,
                    onChanged: (value) => context.read<TaskBloc>().add(
                      TaskEvent.filterRequested(filter: value),
                    ),
                  );
                },
              ),
            ),
            Expanded(
              child: BlocBuilder<TaskBloc, TaskState>(
                buildWhen: (previous, current) =>
                    previous.status != current.status ||
                    previous.visibleTasks != current.visibleTasks ||
                    previous.query != current.query ||
                    previous.filter != current.filter ||
                    previous.hasMore != current.hasMore ||
                    previous.isLoadingMore != current.isLoadingMore ||
                    previous.userId != current.userId,
                builder: (context, state) => _contentPane(context, state),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _contentPane(BuildContext context, TaskState state) {
    final showEmpty =
        state.status == TaskViewStatus.empty ||
        (state.status == TaskViewStatus.error && state.visibleTasks.isEmpty);
    final showLoader =
        (state.status == TaskViewStatus.loading ||
            state.status == TaskViewStatus.initial) &&
        state.visibleTasks.isEmpty;

    if (showLoader) {
      return const Center(child: CircularProgressIndicator());
    }
    if (showEmpty) {
      return RefreshIndicator(
        onRefresh: () => _waitForSync(context),
        child: CustomScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
              child: _emptyState(context, state),
            ),
          ],
        ),
      );
    }
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 250),
      child: _taskList(context, state),
    );
  }

  Widget _emptyState(BuildContext context, TaskState state) {
    if (state.status == TaskViewStatus.error && state.visibleTasks.isEmpty) {
      return AppEmptyState(
        key: const ValueKey('error'),
        icon: Icons.cloud_off_rounded,
        title: 'Something went wrong.',
        message: 'Check your connection and try again.',
        action: FilledButton(
          onPressed: () {
            final userId = state.userId;
            if (userId != null) {
              context.read<TaskBloc>().add(
                TaskEvent.loadRequested(userId: userId),
              );
            }
          },
          child: const Text('Try again'),
        ),
      );
    }

    final hasQuery = state.query.trim().isNotEmpty;
    final (icon, title, message) = switch (state.filter) {
      _ when hasQuery => (
        Icons.search_off_rounded,
        'No tasks match your search.',
        'Try a different search or filter.',
      ),
      TaskFilter.pending => (
        Icons.hourglass_empty_rounded,
        'No pending tasks',
        'You are all caught up. New tasks will show up here.',
      ),
      TaskFilter.completed => (
        Icons.task_alt_rounded,
        'No completed tasks',
        'Finished tasks will appear here.',
      ),
      TaskFilter.all => (
        Icons.spa_outlined,
        'No tasks yet',
        'Create your first task to get started.',
      ),
    };

    return AppEmptyState(
      key: const ValueKey('empty'),
      icon: icon,
      title: title,
      message: message,
    );
  }

  Widget _taskList(BuildContext context, TaskState state) {
    final grouped = state.filter != TaskFilter.completed;
    final rows = grouped
        ? _groupedRows(state)
        : [for (final item in state.visibleTasks) _TaskListRow.task(item)];
    final showFooter = state.hasMore || state.isLoadingMore;
    final itemCount = rows.length + (showFooter ? 1 : 0);

    return RefreshIndicator(
      key: const ValueKey('list'),
      onRefresh: () => _waitForSync(context),
      child: NotificationListener<ScrollNotification>(
        onNotification: (notification) {
          if (notification is! ScrollUpdateNotification) {
            return false;
          }
          if (notification.metrics.extentAfter < 240) {
            context.read<TaskBloc>().add(const TaskEvent.loadMoreRequested());
          }
          return false;
        },
        child: ListView.builder(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.page,
            AppSpacing.xs,
            AppSpacing.page,
            AppSpacing.listBottom,
          ),
          itemCount: itemCount,
          itemBuilder: (context, index) {
            if (index >= rows.length) {
              return const Padding(
                padding: EdgeInsets.symmetric(vertical: AppSpacing.lg),
                child: Center(
                  child: SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                ),
              );
            }
            final row = rows[index];
            final header = row.header;
            if (header != null) {
              return TaskSectionHeader(
                label: header.label,
                isFirst: header.isFirst,
              );
            }
            return TaskCard(
              key: ValueKey(row.item!.task.id),
              item: row.item!,
              onOpen: () {
                _dismissKeyboard();
                context.push('/tasks/${row.item!.task.id}');
              },
              onToggle: () => context.read<TaskBloc>().add(
                TaskEvent.toggleRequested(taskId: row.item!.task.id),
              ),
              onEdit: () {
                _dismissKeyboard();
                context.push('/tasks/${row.item!.task.id}/edit');
              },
              onDelete: () async {
                final confirmed = await confirmDeleteDialog(
                  context,
                  title: row.item!.task.title,
                );
                if (!confirmed || !context.mounted) {
                  return;
                }
                context.read<TaskBloc>().add(
                  TaskEvent.deleteRequested(taskId: row.item!.task.id),
                );
              },
            );
          },
        ),
      ),
    );
  }

  List<_TaskListRow> _groupedRows(TaskState state) {
    final sections = TaskDaySections.groupByCreatedDay(
      state.visibleTasks,
      compareWithinDay: (a, b) => TaskQuery.compareWithinDay(a, b, state.sort),
    );
    final rows = <_TaskListRow>[];
    for (var i = 0; i < sections.length; i++) {
      final section = sections[i];
      rows.add(_TaskListRow.header(label: section.label, isFirst: i == 0));
      for (final item in section.items) {
        rows.add(_TaskListRow.task(item));
      }
    }
    return rows;
  }
}

class _TaskListRow {
  const _TaskListRow._({this.header, this.item});

  factory _TaskListRow.header({required String label, required bool isFirst}) {
    return _TaskListRow._(header: (label: label, isFirst: isFirst));
  }

  factory _TaskListRow.task(DisplayTask item) {
    return _TaskListRow._(item: item);
  }

  final ({String label, bool isFirst})? header;
  final DisplayTask? item;
}
