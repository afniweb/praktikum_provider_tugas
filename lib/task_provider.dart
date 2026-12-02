import 'package:flutter/foundation.dart';
import 'task.dart';

class TaskProvider extends ChangeNotifier {
  final List<Task> _tasks = [];

  List<Task> get tasks => List.unmodifiable(_tasks);

  int get completedCount => _tasks.where((task) => task.isDone).length;

  int get uncompletedCount =>
      _tasks.where((task) => !task.isDone).length;

  void addTask(String title) {
    final trimmed = title.trim();
    if (trimmed.isEmpty) return;

    final newTask = Task(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: trimmed,
      isDone: false,
    );
    _tasks.add(newTask);
    notifyListeners();
  }

  void toggleTask(String id) {
    final index = _tasks.indexWhere((task) => task.id == id);
    if (index == -1) return;

    final current = _tasks[index];
    _tasks[index] = current.copyWith(isDone: !current.isDone);
    notifyListeners();
  }

  void deleteTask(String id) {
    final removed = _tasks.any((task) => task.id == id);
    if (!removed) return;

    _tasks.removeWhere((task) => task.id == id);
    notifyListeners();
  }
}