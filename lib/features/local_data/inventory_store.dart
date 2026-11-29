import 'package:sqflite/sqflite.dart';

import 'lazy_database.dart';

typedef InventoryItem = ({
  int id,
  String name,
  int quantity,
  String description,
});

/// Sample rows written when the database is first created.
const List<(String, int)> inventorySeed = [('Item 1', 1), ('Item 2', 2)];

abstract interface class InventoryStore {
  /// All items, in the order they were added.
  Future<List<InventoryItem>> all();
  Future<int> add(String name, int quantity, String description);
  Future<void> update(int id, String name, int quantity, String description);
  Future<void> delete(int id);
  Future<void> close();
}

/// Runs only when the file is new, so reopening never seeds twice.
Future<void> _createTable(Database db, int version) async {
  await db.execute(
    'CREATE TABLE items('
    'id INTEGER PRIMARY KEY AUTOINCREMENT, '
    'name TEXT NOT NULL, '
    'quantity INTEGER NOT NULL, '
    'description TEXT NOT NULL)',
  );
  for (final (name, quantity) in inventorySeed) {
    await db.insert('items', _values(name, quantity, ''));
  }
}

Map<String, Object?> _values(String name, int quantity, String description) => {
  'name': name,
  'quantity': quantity,
  'description': description,
};

class SqliteInventoryStore implements InventoryStore {
  final _database = LazyDatabase('portfolio_inventory.db', _createTable);

  @override
  Future<List<InventoryItem>> all() async {
    final db = await _database.get();
    final rows = await db.query('items', orderBy: 'id');
    return [
      for (final row in rows)
        (
          id: row['id']! as int,
          name: row['name']! as String,
          quantity: row['quantity']! as int,
          description: row['description']! as String,
        ),
    ];
  }

  @override
  Future<int> add(String name, int quantity, String description) async {
    final db = await _database.get();
    return db.insert('items', _values(name, quantity, description));
  }

  @override
  Future<void> update(
    int id,
    String name,
    int quantity,
    String description,
  ) async {
    final db = await _database.get();
    await db.update(
      'items',
      _values(name, quantity, description),
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  @override
  Future<void> delete(int id) async {
    final db = await _database.get();
    await db.delete('items', where: 'id = ?', whereArgs: [id]);
  }

  @override
  Future<void> close() => _database.close();
}

/// The store the page uses. Widget tests replace it.
InventoryStore inventoryStore = SqliteInventoryStore();
