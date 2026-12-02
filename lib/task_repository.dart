import 'package:sqflite/sqflite.dart';
import 'database_helper.dart';
import 'task.dart';

class TaskRepository {
  final _dbHelper = DatabaseHelper.instance;

  Future<int> insertTask(Task task) async {
    final db = await _dbHelper.database;
    final now = DateTime.now().toIso8601String();
    return await db.insert(
      'tasks',
      {
        'title': task.title,
        'is_done': task.isDone ? 1 : 0,
        'updated_at': now,
        'is_synced': 0,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Task>> getTasks() async {
    final db = await _dbHelper.database;
    final rows = await db.query('tasks', orderBy: 'id DESC');
    return rows.map((row) {
      return Task(
        id: row['id'] as int?,
        title: (row['title'] ?? '') as String,
        isDone: (row['is_done'] ?? 0) == 1,
        updatedAt: row['updated_at'] as String?,
        isSynced: (row['is_synced'] ?? 0) == 1,
      );
    }).toList();
  }

  Future<int> updateTaskStatus(int id, bool isDone) async {
    final db = await _dbHelper.database;
    final now = DateTime.now().toIso8601String();
    return await db.update(
      'tasks',
      {
        'is_done': isDone ? 1 : 0,
        'updated_at': now,
        'is_synced': 0,
      },
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> deleteTask(int id) async {
    final db = await _dbHelper.database;
    return await db.delete('tasks', where: 'id = ?', whereArgs: [id]);
  }

  Future<int> syncAllTasks() async {
    final db = await _dbHelper.database;
    final now = DateTime.now().toIso8601String();
    return await db.update('tasks', {'is_synced': 1, 'updated_at': now});
  }
}