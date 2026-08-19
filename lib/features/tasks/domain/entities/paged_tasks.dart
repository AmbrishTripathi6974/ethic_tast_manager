import 'package:task_manager/features/tasks/domain/entities/display_task.dart';

class PagedTasks {
  const PagedTasks({required this.items, required this.hasMore});

  final List<DisplayTask> items;
  final bool hasMore;
}
