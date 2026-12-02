import 'package:flutter/foundation.dart';
import 'task.dart';
import 'task_repository.dart';

class TaskProvider extends ChangeNotifier {
  final TaskRepository _repository = TaskRepository();

  List<Task> _tasks = [];
  bool _isLoading = false;
  bool _isSyncing = false;

  List<Task> get tasks => _tasks;
  bool get isLoading => _isLoading;
  bool get isSyncing => _isSyncing;

  int get completedCount => _tasks.where((t) => t.isDone).length;
  int get pendingCount => _tasks.where((t) => !t.isDone).length;
  int get unsyncedCount => _tasks.where((t) => !t.isSynced).length;

  Future<void> loadTasks() async {
    _isLoading = true;
    notifyListeners();

    try {
      _tasks = await _repository.getTasks();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addTask(String title) async {
    final trimmed = title.trim();
    if (trimmed.isEmpty) return;

    final newTask = Task(
      title: trimmed,
      isDone: false,
      isSynced: false,
    );

    await _repository.insertTask(newTask);
    await loadTasks();
  }

  Future<void> toggleTask(Task task) async {
    if (task.id == null) return;

    await _repository.updateTaskStatus(task.id!, !task.isDone);
    await loadTasks();
  }

  Future<void> deleteTask(Task task) async {
    if (task.id == null) return;

    await _repository.deleteTask(task.id!);
    await loadTasks();
  }

  Future<void> syncTasks() async {
    _isSyncing = true;
    notifyListeners();

    try {
      await Future.delayed(const Duration(milliseconds: 500));
      await _repository.syncAllTasks();
      await loadTasks();
    } finally {
      _isSyncing = false;
      notifyListeners();
    }
  }
}