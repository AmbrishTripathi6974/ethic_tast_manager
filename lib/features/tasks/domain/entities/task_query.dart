import 'package:task_manager/core/utils/date_formatters.dart';
import 'package:task_manager/features/tasks/domain/entities/display_task.dart';
import 'package:task_manager/features/tasks/domain/entities/task.dart';

enum TaskFilter { all, completed, pending }

enum TaskSort { dueDate, priority }

abstract final class TaskQuery {
  static List<DisplayTask> apply({
    required List<DisplayTask> tasks,
    required String query,
    required TaskFilter filter,
    required TaskSort sort,
  }) {
    final needle = query.trim().toLowerCase();
    Iterable<DisplayTask> result = tasks;

    if (needle.isNotEmpty) {
      result = result.where(
        (item) => item.task.title.toLowerCase().contains(needle),
      );
    }

    result = switch (filter) {
      TaskFilter.all => result,
      TaskFilter.completed => result.where((item) => item.task.isCompleted),
      TaskFilter.pending => result.where((item) => !item.task.isCompleted),
    };

    final list = result.toList();
    final groupByCreatedDay = filter != TaskFilter.completed;
    list.sort((a, b) => _compare(a.task, b.task, sort, groupByCreatedDay));
    return list;
  }

  static int compareWithinDay(DisplayTask a, DisplayTask b, TaskSort sort) {
    return _compareSecondary(a.task, b.task, sort);
  }

  static int _compare(Task a, Task b, TaskSort sort, bool groupByCreatedDay) {
    if (groupByCreatedDay) {
      final byDay = DateFormatters.calendarDay(
        b.createdAt,
      ).compareTo(DateFormatters.calendarDay(a.createdAt));
      if (byDay != 0) {
        return byDay;
      }
    }
    return _compareSecondary(a, b, sort);
  }

  static int _compareSecondary(Task a, Task b, TaskSort sort) {
    return switch (sort) {
      TaskSort.dueDate => a.dueDate.compareTo(b.dueDate),
      TaskSort.priority => _priorityRank(
        b.priority,
      ).compareTo(_priorityRank(a.priority)),
    };
  }

  static int _priorityRank(TaskPriority priority) {
    return switch (priority) {
      TaskPriority.high => 3,
      TaskPriority.medium => 2,
      TaskPriority.low => 1,
    };
  }
}
