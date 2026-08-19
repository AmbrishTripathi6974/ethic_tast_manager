import 'package:task_manager/core/utils/date_formatters.dart';
import 'package:task_manager/features/tasks/domain/entities/display_task.dart';

class TaskDaySection {
  const TaskDaySection({required this.label, required this.items});

  final String label;
  final List<DisplayTask> items;
}

abstract final class TaskDaySections {
  static List<TaskDaySection> groupByCreatedDay(
    List<DisplayTask> tasks, {
    DateTime? now,
    int Function(DisplayTask a, DisplayTask b)? compareWithinDay,
  }) {
    if (tasks.isEmpty) {
      return const [];
    }

    final clock = now ?? DateTime.now();
    final sections = <TaskDaySection>[];
    String? currentLabel;
    var bucket = <DisplayTask>[];

    void flush() {
      if (currentLabel == null) {
        return;
      }
      if (compareWithinDay != null) {
        bucket.sort(compareWithinDay);
      }
      sections.add(
        TaskDaySection(label: currentLabel, items: List.unmodifiable(bucket)),
      );
      bucket = <DisplayTask>[];
    }

    for (final item in tasks) {
      final label = DateFormatters.createdSectionLabel(
        item.task.createdAt,
        now: clock,
      );
      if (currentLabel != null && label != currentLabel) {
        flush();
      }
      currentLabel = label;
      bucket.add(item);
    }
    flush();
    return sections;
  }
}
