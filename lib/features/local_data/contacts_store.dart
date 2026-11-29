import 'package:sqflite/sqflite.dart';

import 'lazy_database.dart';

typedef ContactGroup = ({int id, String name});

/// The editable fields of a contact. A null [groupId] means no group.
typedef ContactDraft = ({
  String firstName,
  String lastName,
  String email,
  String phone,
  int? groupId,
});

typedef Contact = ({
  int id,
  String firstName,
  String lastName,
  String email,
  String phone,
  int? groupId,
});

abstract interface class ContactStore {
  /// All groups, in the order they were added.
  Future<List<ContactGroup>> groups();
  Future<int> addGroup(String name);
  Future<void> renameGroup(int id, String name);

  /// Deletes the group. Its contacts stay, with no group.
  Future<void> deleteGroup(int id);

  /// All contacts, in the order they were added.
  Future<List<Contact>> contacts();
  Future<int> addContact(ContactDraft draft);
  Future<void> updateContact(int id, ContactDraft draft);
  Future<void> deleteContact(int id);
  Future<void> close();
}

Future<void> _createTables(Database db, int version) async {
  await db.execute(
    'CREATE TABLE contact_groups('
    'id INTEGER PRIMARY KEY AUTOINCREMENT, '
    'name TEXT NOT NULL)',
  );
  await db.execute(
    'CREATE TABLE contacts('
    'id INTEGER PRIMARY KEY AUTOINCREMENT, '
    'first_name TEXT NOT NULL, '
    'last_name TEXT NOT NULL, '
    'email TEXT NOT NULL, '
    'phone TEXT NOT NULL, '
    'group_id INTEGER REFERENCES contact_groups(id))',
  );
}

Map<String, Object?> _values(ContactDraft draft) => {
  'first_name': draft.firstName,
  'last_name': draft.lastName,
  'email': draft.email,
  'phone': draft.phone,
  'group_id': draft.groupId,
};

class SqliteContactStore implements ContactStore {
  final _database = LazyDatabase('portfolio_contacts.db', _createTables);

  @override
  Future<List<ContactGroup>> groups() async {
    final db = await _database.get();
    final rows = await db.query('contact_groups', orderBy: 'id');
    return [
      for (final row in rows)
        (id: row['id']! as int, name: row['name']! as String),
    ];
  }

  @override
  Future<int> addGroup(String name) async {
    final db = await _database.get();
    return db.insert('contact_groups', {'name': name});
  }

  @override
  Future<void> renameGroup(int id, String name) async {
    final db = await _database.get();
    await db.update(
      'contact_groups',
      {'name': name},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  @override
  Future<void> deleteGroup(int id) async {
    final db = await _database.get();
    await db.transaction((txn) async {
      await txn.update(
        'contacts',
        {'group_id': null},
        where: 'group_id = ?',
        whereArgs: [id],
      );
      await txn.delete('contact_groups', where: 'id = ?', whereArgs: [id]);
    });
  }

  @override
  Future<List<Contact>> contacts() async {
    final db = await _database.get();
    final rows = await db.query('contacts', orderBy: 'id');
    return [
      for (final row in rows)
        (
          id: row['id']! as int,
          firstName: row['first_name']! as String,
          lastName: row['last_name']! as String,
          email: row['email']! as String,
          phone: row['phone']! as String,
          groupId: row['group_id'] as int?,
        ),
    ];
  }

  @override
  Future<int> addContact(ContactDraft draft) async {
    final db = await _database.get();
    return db.insert('contacts', _values(draft));
  }

  @override
  Future<void> updateContact(int id, ContactDraft draft) async {
    final db = await _database.get();
    await db.update(
      'contacts',
      _values(draft),
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  @override
  Future<void> deleteContact(int id) async {
    final db = await _database.get();
    await db.delete('contacts', where: 'id = ?', whereArgs: [id]);
  }

  @override
  Future<void> close() => _database.close();
}

/// The store the page uses. Widget tests replace it.
ContactStore contactStore = SqliteContactStore();
