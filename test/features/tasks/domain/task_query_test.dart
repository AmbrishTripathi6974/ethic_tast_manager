import 'package:flutter_test/flutter_test.dart';
import 'package:task_manager/features/tasks/domain/entities/display_task.dart';
import 'package:task_manager/features/tasks/domain/entities/task.dart';
import 'package:task_manager/features/tasks/domain/entities/task_query.dart';

DisplayTask _item({
  required String title,
  required TaskPriority priority,
  required DateTime due,
  bool completed = false,
  DateTime? createdAt,
}) {
  return DisplayTask(
    task: Task(
      id: title,
      title: title,
      description: '',
      priority: priority,
      dueDate: due,
      isCompleted: completed,
      createdAt: createdAt ?? DateTime.utc(2026, 1, 1),
    ),
    syncStatus: SyncUiStatus.synced,
  );
}

void main() {
  final tasks = [
    _item(
      title: 'Project plan',
      priority: TaskPriority.low,
      due: DateTime.utc(2026, 8, 22),
    ),
    _item(
      title: 'Project review',
      priority: TaskPriority.high,
      due: DateTime.utc(2026, 8, 21),
      completed: true,
    ),
    _item(
      title: 'Buy milk',
      priority: TaskPriority.medium,
      due: DateTime.utc(2026, 8, 20),
    ),
  ];

  test('filters by title locally', () {
    final result = TaskQuery.apply(
      tasks: tasks,
      query: 'project',
      filter: TaskFilter.all,
      sort: TaskSort.dueDate,
    );
    expect(result.map((item) => item.task.title), [
      'Project review',
      'Project plan',
    ]);
  });

  test('filters pending and completed', () {
    final pending = TaskQuery.apply(
      tasks: tasks,
      query: '',
      filter: TaskFilter.pending,
      sort: TaskSort.dueDate,
    );
    final completed = TaskQuery.apply(
      tasks: tasks,
      query: '',
      filter: TaskFilter.completed,
      sort: TaskSort.dueDate,
    );
    expect(pending, hasLength(2));
    expect(completed.single.task.title, 'Project review');
  });

  test('sorts by due date then priority', () {
    final byDue = TaskQuery.apply(
      tasks: tasks,
      query: '',
      filter: TaskFilter.all,
      sort: TaskSort.dueDate,
    );
    expect(byDue.first.task.title, 'Buy milk');

    final byPriority = TaskQuery.apply(
      tasks: tasks,
      query: '',
      filter: TaskFilter.all,
      sort: TaskSort.priority,
    );
    expect(byPriority.first.task.priority, TaskPriority.high);
    expect(byPriority.last.task.priority, TaskPriority.low);
  });

  test('all and pending sort by created day then due date', () {
    final mixedDays = [
      _item(
        title: 'Older high',
        priority: TaskPriority.high,
        due: DateTime.utc(2026, 8, 10),
        createdAt: DateTime.utc(2026, 8, 10),
      ),
      _item(
        title: 'Newer later due',
        priority: TaskPriority.low,
        due: DateTime.utc(2026, 8, 22),
        createdAt: DateTime.utc(2026, 8, 20, 16),
      ),
      _item(
        title: 'Newer earlier due',
        priority: TaskPriority.medium,
        due: DateTime.utc(2026, 8, 21),
        createdAt: DateTime.utc(2026, 8, 20, 8),
      ),
    ];

    final all = TaskQuery.apply(
      tasks: mixedDays,
      query: '',
      filter: TaskFilter.all,
      sort: TaskSort.dueDate,
    );
    expect(all.map((item) => item.task.title), [
      'Newer earlier due',
      'Newer later due',
      'Older high',
    ]);
  });

  test('completed sort ignores created day', () {
    final completed = [
      _item(
        title: 'Newer completed',
        priority: TaskPriority.low,
        due: DateTime.utc(2026, 8, 22),
        createdAt: DateTime.utc(2026, 8, 20),
        completed: true,
      ),
      _item(
        title: 'Older completed',
        priority: TaskPriority.high,
        due: DateTime.utc(2026, 8, 10),
        createdAt: DateTime.utc(2026, 8, 10),
        completed: true,
      ),
    ];

    final byDue = TaskQuery.apply(
      tasks: completed,
      query: '',
      filter: TaskFilter.completed,
      sort: TaskSort.dueDate,
    );
    expect(byDue.map((item) => item.task.title), [
      'Older completed',
      'Newer completed',
    ]);
  });
}
