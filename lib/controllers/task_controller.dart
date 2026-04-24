import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/task_model.dart';

class TaskController extends ChangeNotifier {

  final box = Hive.box<TaskModel>('tasks');

  List<TaskModel> get tasks => box.values.toList();

  void addTask(TaskModel task) {
    box.add(task);
    notifyListeners();
  }

  void deleteTask(int index) {
    box.deleteAt(index);
    notifyListeners();
  }

  void toggleTask(int index) {
    final task = box.getAt(index);
    task!.isCompleted = !task.isCompleted;
    task.save();
    notifyListeners();
  }
}