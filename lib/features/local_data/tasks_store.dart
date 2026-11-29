import 'lazy_database.dart';

typedef TaskItem = ({int id, String title, String description});

abstract interface class TaskStore {
  /// All tasks, newest first.
  Future<List<TaskItem>> all();
  Future<int> add(String title, String description);
  Future<void> update(int id, String title, String description);
  Future<void> delete(int id);
  Future<void> close();
}

class SqliteTaskStore implements TaskStore {
  final _database = LazyDatabase(
    'portfolio_tasks.db',
    (db, _) => db.execute(
      'CREATE TABLE tasks('
      'id INTEGER PRIMARY KEY AUTOINCREMENT, '
      'title TEXT NOT NULL, '
      'description TEXT NOT NULL)',
    ),
  );

  @override
  Future<List<TaskItem>> all() async {
    final db = await _database.get();
    final rows = await db.query('tasks', orderBy: 'id DESC');
    return [
      for (final row in rows)
        (
          id: row['id']! as int,
          title: row['title']! as String,
          description: row['description']! as String,
        ),
    ];
  }

  @override
  Future<int> add(String title, String description) async {
    final db = await _database.get();
    return db.insert('tasks', {'title': title, 'description': description});
  }

  @override
  Future<void> update(int id, String title, String description) async {
    final db = await _database.get();
    await db.update(
      'tasks',
      {'title': title, 'description': description},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  @override
  Future<void> delete(int id) async {
    final db = await _database.get();
    await db.delete('tasks', where: 'id = ?', whereArgs: [id]);
  }

  @override
  Future<void> close() => _database.close();
}

/// The store the page uses. Widget tests replace it.
TaskStore taskStore = SqliteTaskStore();
