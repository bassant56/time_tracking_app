import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/task.dart';

class TaskProvider extends ChangeNotifier {
  final box = Hive.box<Task>('tasks');

  List<Task> get tasks => box.values.toList();

  List<Task> tasksByProject(String project) =>
      box.values.where((t) => t.project == project).toList();

  void addTask(String name, String project) {
    box.add(Task(name, project));
    notifyListeners();
  }
}
