import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/task_model.dart';

class TaskRepository {
  final SharedPreferences prefs;
  static const String _tasksKey = 'local_tasks_db';

  TaskRepository({required this.prefs});

  Future<List<TaskModel>> getTasks() async {
    final String? tasksJson = prefs.getString(_tasksKey);
    if (tasksJson != null) {
      final List<dynamic> decoded = jsonDecode(tasksJson);
      return decoded.map((item) => TaskModel.fromJson(item)).toList();
    }
    return [];
  }

  Future<TaskModel?> createTask(TaskModel task) async {
    final List<TaskModel> tasks = await getTasks();
    tasks.add(task);
    await _saveToPrefs(tasks);
    return task;
  }

  Future<TaskModel?> updateTask(TaskModel task) async {
    final List<TaskModel> tasks = await getTasks();
    final index = tasks.indexWhere((t) => t.id == task.id);
    if (index != -1) {
      tasks[index] = task;
      await _saveToPrefs(tasks);
      return task;
    }
    return null;
  }

  Future<bool> deleteTask(String taskId) async {
    final List<TaskModel> tasks = await getTasks();
    tasks.removeWhere((t) => t.id == taskId);
    await _saveToPrefs(tasks);
    return true;
  }

  Future<void> _saveToPrefs(List<TaskModel> tasks) async {
    final String encoded = jsonEncode(tasks.map((t) => t.toJson()).toList());
    await prefs.setString(_tasksKey, encoded);
  }
}