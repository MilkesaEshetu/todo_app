import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/entities/task.dart';
import '../../domain/repositories/task_repository.dart';
import '../models/task_model.dart';

class TaskRepositoryImpl implements TaskRepository {
  static const String _tasksKey = 'tasks';

  @override
  Future<void> addTask(Task task) async {
    final prefs = await SharedPreferences.getInstance();
    final tasksJson = prefs.getStringList(_tasksKey) ?? [];

    final taskModel = TaskModel(
      id: task.id,
      title: task.title,
      description: task.description,
      isCompleted: task.isCompleted,
      day: task.day,
      createdAt: task.createdAt,
    );

    tasksJson.add(jsonEncode(taskModel.toJson()));
    await prefs.setStringList(_tasksKey, tasksJson);
  }

  @override
  Future<void> updateTask(Task task) async {
    final prefs = await SharedPreferences.getInstance();
    final tasksJson = prefs.getStringList(_tasksKey) ?? [];

    final updatedTasks = tasksJson.map((json) {
      final taskMap = jsonDecode(json);
      if (taskMap['id'] == task.id) {
        final taskModel = TaskModel(
          id: task.id,
          title: task.title,
          description: task.description,
          isCompleted: task.isCompleted,
          day: task.day,
          createdAt: task.createdAt,
        );
        return jsonEncode(taskModel.toJson());
      }
      return json;
    }).toList();

    await prefs.setStringList(_tasksKey, updatedTasks);
  }

  @override
  Future<void> deleteTask(String taskId) async {
    final prefs = await SharedPreferences.getInstance();
    final tasksJson = prefs.getStringList(_tasksKey) ?? [];

    final updatedTasks = tasksJson.where((json) {
      final taskMap = jsonDecode(json);
      return taskMap['id'] != taskId;
    }).toList();

    await prefs.setStringList(_tasksKey, updatedTasks);
  }

  @override
  Future<List<Task>> getTasksByDay(String day) async {
    final allTasks = await getAllTasks();
    return allTasks.where((task) => task.day == day).toList();
  }

  @override
  Future<List<Task>> getAllTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final tasksJson = prefs.getStringList(_tasksKey) ?? [];

    return tasksJson.map((json) {
      final taskMap = jsonDecode(json);
      return TaskModel.fromJson(taskMap);
    }).toList();
  }
}
