import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/entities/task.dart';

class StorageHelper {
  static const String _tasksKey = 'tasks';

  Future<SharedPreferences> get _prefs async => await SharedPreferences.getInstance();

  Future<List<Task>> getAllTasks() async {
    final prefs = await _prefs;
    final tasksJson = prefs.getStringList(_tasksKey) ?? [];
    
    return tasksJson.map((jsonString) {
      final json = jsonDecode(jsonString) as Map<String, dynamic>;
      return Task.fromMap(json);
    }).toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt)); // Sort by newest first
  }

  Future<Task?> getTaskById(String id) async {
    final tasks = await getAllTasks();
    try {
      return tasks.firstWhere((task) => task.id == id);
    } catch (e) {
      return null;
    }
  }

  Future<void> insertTask(Task task) async {
    final tasks = await getAllTasks();
    tasks.add(task);
    await _saveTasks(tasks);
  }

  Future<void> updateTask(Task task) async {
    final tasks = await getAllTasks();
    final index = tasks.indexWhere((t) => t.id == task.id);
    
    if (index != -1) {
      tasks[index] = task.copyWith(updatedAt: DateTime.now());
      await _saveTasks(tasks);
    }
  }

  Future<void> deleteTask(String id) async {
    final tasks = await getAllTasks();
    tasks.removeWhere((task) => task.id == id);
    await _saveTasks(tasks);
  }

  Future<void> _saveTasks(List<Task> tasks) async {
    final prefs = await _prefs;
    final tasksJson = tasks.map((task) => jsonEncode(task.toMap())).toList();
    await prefs.setStringList(_tasksKey, tasksJson);
  }

  Future<void> clearAllTasks() async {
    final prefs = await _prefs;
    await prefs.remove(_tasksKey);
  }
}