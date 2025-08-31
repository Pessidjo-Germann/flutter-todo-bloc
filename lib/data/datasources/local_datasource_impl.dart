import 'dart:async';
import '../../core/storage/storage_helper.dart';
import '../../domain/entities/task.dart';
import 'local_datasource.dart';

class LocalDataSourceImpl implements LocalDataSource {
  final StorageHelper storageHelper;
  final StreamController<List<Task>> _tasksController = StreamController<List<Task>>.broadcast();

  LocalDataSourceImpl({required this.storageHelper});

  Stream<List<Task>> get tasksStream => _tasksController.stream;

  @override
  Future<List<Task>> getAllTasks() async {
    final tasks = await storageHelper.getAllTasks();
    _tasksController.add(tasks);
    return tasks;
  }

  @override
  Future<Task?> getTaskById(String id) async {
    return await storageHelper.getTaskById(id);
  }

  @override
  Future<void> insertTask(Task task) async {
    await storageHelper.insertTask(task);
    final tasks = await storageHelper.getAllTasks();
    _tasksController.add(tasks);
  }

  @override
  Future<void> updateTask(Task task) async {
    await storageHelper.updateTask(task);
    final tasks = await storageHelper.getAllTasks();
    _tasksController.add(tasks);
  }

  @override
  Future<void> deleteTask(String id) async {
    await storageHelper.deleteTask(id);
    final tasks = await storageHelper.getAllTasks();
    _tasksController.add(tasks);
  }

  void dispose() {
    _tasksController.close();
  }
}