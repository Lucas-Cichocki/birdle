import 'package:sqflite/sqflite.dart';

import 'connection_db.dart';
import 'task.dart';

class TaskRepository {
  Future<int> create(Task task) async {
    final db = await ConnectionDb.instance.database;

    return await db.insert(
      'tasks',
      task.toMap(),
    );
  }

  Future<List<Task>> findAll() async {
    final db = await ConnectionDb.instance.database;

    final result = await db.query('tasks');

    return result.map((e) => Task.fromMap(e)).toList();
  }

  Future<Task?> findById(int id) async {
    final db = await ConnectionDb.instance.database;

    final result = await db.query(
      'tasks',
      where: 'id = ?',
      whereArgs: [id],
    );

    if (result.isEmpty) {
      return null;
    }

    return Task.fromMap(result.first);
  }

  Future<int> update(Task task) async {
    final db = await ConnectionDb.instance.database;

    return await db.update(
      'tasks',
      task.toMap(),
      where: 'id = ?',
      whereArgs: [task.id],
    );
  }

  Future<int> delete(int id) async {
    final db = await ConnectionDb.instance.database;

    return await db.delete(
      'tasks',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}