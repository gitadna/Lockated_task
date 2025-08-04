import '../models/database.dart';
import 'package:drift/drift.dart';

class TaskController {
  final AppDatabase db = AppDatabase();

  Future<List<Task>> getTasks(DateTime date) async {
    print('getting task $date');
    return await db.getTasksByDate(date);
  }

  Future<void> addTask(Task task) async {
    await db.insertTask(
      TasksCompanion(
        title: Value(task.title),
        description: Value(task.description),
        date: Value(task.date),
        time: Value(task.time),
      ),
    );

    print('added: ${task.title}');
  }

  Future<void> updateTask(Task task) async {
    await db.updateTask(task);
    print('updated: ${task.title}');
  }

  Future<void> deleteTask(int id) async {
    await db.deleteTask(id);
    print('deleted: $id');
  }
}
