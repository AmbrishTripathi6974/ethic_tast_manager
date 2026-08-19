import 'package:flutter/material.dart';
import 'package:task_manager/features/tasks/domain/entities/task_query.dart';

class TaskFilterBar extends StatelessWidget {
  const TaskFilterBar({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final TaskFilter selected;
  final ValueChanged<TaskFilter> onChanged;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: SegmentedButton<TaskFilter>(
        showSelectedIcon: false,
        expandedInsets: EdgeInsets.zero,
        segments: const [
          ButtonSegment(value: TaskFilter.all, label: Text('All')),
          ButtonSegment(value: TaskFilter.pending, label: Text('Pending')),
          ButtonSegment(value: TaskFilter.completed, label: Text('Completed')),
        ],
        selected: {selected},
        onSelectionChanged: (value) {
          if (value.isNotEmpty) {
            onChanged(value.first);
          }
        },
      ),
    );
  }
}
