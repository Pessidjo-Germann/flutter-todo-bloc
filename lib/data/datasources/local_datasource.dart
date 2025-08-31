import '../../domain/entities/task.dart';

abstract class LocalDataSource {
  Future<List<Task>> getAllTasks();
  Future<Task?> getTaskById(String id);
  Future<void> insertTask(Task task);
  Future<void> updateTask(Task task);
  Future<void> deleteTask(String id);
}