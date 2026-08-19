import 'package:flutter_test/flutter_test.dart';
import 'package:task_manager/features/tasks/domain/entities/display_task.dart';
import 'package:task_manager/features/tasks/domain/entities/task.dart';
import 'package:task_manager/features/tasks/domain/entities/task_day_section.dart';

DisplayTask _item({
  required String title,
  required DateTime createdAt,
  DateTime? due,
}) {
  return DisplayTask(
    task: Task(
      id: title,
      title: title,
      description: '',
      priority: TaskPriority.medium,
      dueDate: due ?? createdAt,
      isCompleted: false,
      createdAt: createdAt,
    ),
    syncStatus: SyncUiStatus.synced,
  );
}

void main() {
  final now = DateTime(2026, 8, 20, 15, 30);

  test('groupByCreatedDay keeps consecutive days and sorts within a day', () {
    final todayMorning = DateTime(2026, 8, 20, 8);
    final todayAfternoon = DateTime(2026, 8, 20, 16);
    final yesterday = DateTime(2026, 8, 19, 12);
    final tasks = [
      _item(
        title: 'Later due',
        createdAt: todayAfternoon,
        due: DateTime(2026, 8, 22),
      ),
      _item(
        title: 'Earlier due',
        createdAt: todayMorning,
        due: DateTime(2026, 8, 21),
      ),
      _item(title: 'Yesterday task', createdAt: yesterday),
    ];

    final sections = TaskDaySections.groupByCreatedDay(
      tasks,
      now: now,
      compareWithinDay: (a, b) => a.task.dueDate.compareTo(b.task.dueDate),
    );

    expect(sections.map((section) => section.label), ['Today', 'Yesterday']);
    expect(sections.first.items.map((item) => item.task.title), [
      'Earlier due',
      'Later due',
    ]);
    expect(sections.last.items.single.task.title, 'Yesterday task');
  });
}
