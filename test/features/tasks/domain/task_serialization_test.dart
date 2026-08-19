import 'package:flutter_test/flutter_test.dart';
import 'package:task_manager/features/tasks/domain/entities/task.dart';

void main() {
  test('Task serializes to and from JSON', () {
    final task = Task(
      id: 'abc',
      title: 'Write tests',
      description: 'Cover serialization',
      priority: TaskPriority.high,
      dueDate: DateTime.utc(2026, 8, 20),
      isCompleted: false,
      createdAt: DateTime.utc(2026, 8, 19),
    );

    final json = task.toJson();
    final restored = Task.fromJson(json);

    expect(restored, task);
    expect(json['priority'], 'high');
  });
}
