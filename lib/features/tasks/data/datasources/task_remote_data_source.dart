import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:task_manager/features/tasks/domain/entities/task.dart';

class RemoteTaskRecord {
  const RemoteTaskRecord({required this.task, required this.lastModifiedAt});

  final Task task;
  final DateTime lastModifiedAt;
}

class RemoteTaskPage {
  const RemoteTaskPage({required this.records, this.lastDocument});

  final List<RemoteTaskRecord> records;
  final QueryDocumentSnapshot<Map<String, dynamic>>? lastDocument;

  bool hasMore(int pageSize) => records.length >= pageSize;
}

class TaskRemoteDataSource {
  TaskRemoteDataSource(this._firestore);

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> _tasks(String userId) {
    return _firestore.collection('users').doc(userId).collection('tasks');
  }

  Future<RemoteTaskPage> fetchTasksPage({
    required String userId,
    DateTime? modifiedAfter,
    Object? startAfter,
    int limit = 100,
  }) async {
    Query<Map<String, dynamic>> query = _tasks(
      userId,
    ).orderBy('lastModifiedAt');
    if (modifiedAfter != null) {
      query = _tasks(userId)
          .where(
            'lastModifiedAt',
            isGreaterThan: Timestamp.fromDate(modifiedAfter.toUtc()),
          )
          .orderBy('lastModifiedAt');
    }
    final cursor = startAfter;
    if (cursor is QueryDocumentSnapshot<Map<String, dynamic>>) {
      query = query.startAfterDocument(cursor);
    }
    final snapshot = await query.limit(limit).get();
    return RemoteTaskPage(
      records: snapshot.docs.map(_fromDoc).toList(),
      lastDocument: snapshot.docs.isEmpty ? null : snapshot.docs.last,
    );
  }

  Future<void> upsertTask({
    required String userId,
    required Task task,
    required DateTime lastModifiedAt,
  }) {
    return _tasks(userId).doc(task.id).set(_toMap(task, lastModifiedAt));
  }

  Future<void> deleteTask({required String userId, required String taskId}) {
    return _tasks(userId).doc(taskId).delete();
  }

  Map<String, dynamic> _toMap(Task task, DateTime lastModifiedAt) {
    return {
      'id': task.id,
      'title': task.title,
      'description': task.description,
      'priority': task.priority.name,
      'dueDate': Timestamp.fromDate(task.dueDate),
      'isCompleted': task.isCompleted,
      'createdAt': Timestamp.fromDate(task.createdAt),
      'lastModifiedAt': Timestamp.fromDate(lastModifiedAt),
    };
  }

  RemoteTaskRecord _fromDoc(QueryDocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data();
    return RemoteTaskRecord(
      task: Task(
        id: data['id'] as String? ?? doc.id,
        title: data['title'] as String? ?? '',
        description: data['description'] as String? ?? '',
        priority: _priorityFrom(data['priority']),
        dueDate: _dateFrom(data['dueDate']),
        isCompleted: data['isCompleted'] as bool? ?? false,
        createdAt: _dateFrom(data['createdAt']),
      ),
      lastModifiedAt: _dateFrom(data['lastModifiedAt']),
    );
  }

  TaskPriority _priorityFrom(Object? value) {
    return TaskPriority.values.firstWhere(
      (item) => item.name == value,
      orElse: () => TaskPriority.medium,
    );
  }

  DateTime _dateFrom(Object? value) {
    if (value is Timestamp) {
      return value.toDate();
    }
    if (value is DateTime) {
      return value;
    }
    if (value is String) {
      return DateTime.parse(value);
    }
    return DateTime.now();
  }
}
