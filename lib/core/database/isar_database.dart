import 'package:isar_community/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:task_manager/features/tasks/data/models/task_collection.dart';

class IsarDatabase {
  static Future<Isar> open() async {
    final directory = await getApplicationDocumentsDirectory();
    return Isar.open(
      [TaskCollectionSchema],
      directory: directory.path,
      name: 'task_manager',
    );
  }
}
