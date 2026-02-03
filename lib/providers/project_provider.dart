import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/project.dart';

class ProjectProvider extends ChangeNotifier {
  final box = Hive.box<Project>('projects');

  List<Project> get projects => box.values.toList();

  void addProject(String name) {
    box.add(Project(name));
    notifyListeners();
  }
}
