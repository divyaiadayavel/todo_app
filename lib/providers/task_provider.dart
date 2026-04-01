import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/task.dart';

class TaskProvider extends ChangeNotifier {
  final box = Hive.box('tasks');

  List<Task> get tasks => box.values
      .map((e) => Task.fromMap(Map<String, dynamic>.from(e)))
      .toList();

  Task? _lastDeletedTask;
  int? _lastDeletedIndex;

  // ✅ NEW: undo state flag
  bool isUndoTriggered = false;

  void setUndo(bool value) {
    isUndoTriggered = value;
  }

  // ➕ ADD
  void addTask(Task task) {
    box.add(task.toMap());
    notifyListeners();
  }

  // ✅ TOGGLE
  void toggleTask(int index) {
    final task = tasks[index];
    task.isDone = !task.isDone;
    box.putAt(index, task.toMap());
    notifyListeners();
  }

  // ✏️ UPDATE
  void updateTask(int index, Task updatedTask) {
    box.putAt(index, updatedTask.toMap());
    notifyListeners();
  }

  // 🗑 DELETE WITH SAVE
  void deleteTask(int index) {
    _lastDeletedTask = tasks[index];
    _lastDeletedIndex = index;

    isUndoTriggered = false; // reset before delete

    box.deleteAt(index);
    notifyListeners();
  }

  // ♻️ UNDO DELETE
  void undoDelete() {
    if (_lastDeletedTask != null && _lastDeletedIndex != null) {
      isUndoTriggered = true;

      box.putAt(_lastDeletedIndex!, _lastDeletedTask!.toMap());

      // clear after restore (best practice)
      _lastDeletedTask = null;
      _lastDeletedIndex = null;

      notifyListeners();
    }
  }
}
