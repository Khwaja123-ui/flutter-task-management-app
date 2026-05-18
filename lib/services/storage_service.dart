import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/task_model.dart';

class StorageService {

  static const String taskKey = "tasks";

  // Save tasks
  static Future<void> saveTasks(
      List<Task> tasks) async {

    SharedPreferences prefs =
    await SharedPreferences.getInstance();

    List<String> taskList =
    tasks.map((task) =>
        jsonEncode(task.toJson())).toList();

    await prefs.setStringList(
      taskKey,
      taskList,
    );
  }

  // Load tasks
  static Future<List<Task>> loadTasks() async {

    SharedPreferences prefs =
    await SharedPreferences.getInstance();

    List<String>? taskList =
    prefs.getStringList(taskKey);

    if (taskList != null) {

      return taskList.map((task) {

        return Task.fromJson(
            jsonDecode(task));

      }).toList();
    }

    return [];
  }
}