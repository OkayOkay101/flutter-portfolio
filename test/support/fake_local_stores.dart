import 'dart:async';

import 'package:flutter_portfolio/features/local_data/contacts_store.dart';
import 'package:flutter_portfolio/features/local_data/inventory_store.dart';
import 'package:flutter_portfolio/features/local_data/tasks_store.dart';

/// In-memory stand-ins for the SQLite stores. Widget tests run on a fake clock
/// that real database IO does not advance with. Each store's contract test
/// runs against both the fake and real SQLite, so they cannot drift apart.
class FakeDatabase {
  /// While true every call fails, like a database that cannot be used.
  bool broken = false;

  /// While set, calls do not finish until it completes.
  Completer<void>? gate;

  int _lastId = 0;

  int nextId() => ++_lastId;

  Future<T> run<T>(T Function() body) async {
    await gate?.future;
    if (broken) throw Exception('database unavailable');
    return body();
  }
}

class FakeTaskStore extends FakeDatabase implements TaskStore {
  final _rows = <int, TaskItem>{};

  @override
  Future<List<TaskItem>> all() =>
      run(() => _rows.values.toList().reversed.toList());

  @override
  Future<int> add(String title, String description) => run(() {
    final id = nextId();
    _rows[id] = (id: id, title: title, description: description);
    return id;
  });

  @override
  Future<void> update(int id, String title, String description) => run(() {
    if (_rows.containsKey(id)) {
      _rows[id] = (id: id, title: title, description: description);
    }
  });

  @override
  Future<void> delete(int id) => run(() => _rows.remove(id));

  @override
  Future<void> close() async {}
}

class FakeContactStore extends FakeDatabase implements ContactStore {
  final _groups = <int, ContactGroup>{};
  final _contacts = <int, Contact>{};

  Contact _row(int id, ContactDraft draft) => (
    id: id,
    firstName: draft.firstName,
    lastName: draft.lastName,
    email: draft.email,
    phone: draft.phone,
    groupId: draft.groupId,
  );

  @override
  Future<List<ContactGroup>> groups() => run(() => _groups.values.toList());

  @override
  Future<int> addGroup(String name) => run(() {
    final id = nextId();
    _groups[id] = (id: id, name: name);
    return id;
  });

  @override
  Future<void> renameGroup(int id, String name) => run(() {
    if (_groups.containsKey(id)) _groups[id] = (id: id, name: name);
  });

  @override
  Future<void> deleteGroup(int id) => run(() {
    _groups.remove(id);
    for (final c in _contacts.values.where((c) => c.groupId == id).toList()) {
      _contacts[c.id] = _row(c.id, (
        firstName: c.firstName,
        lastName: c.lastName,
        email: c.email,
        phone: c.phone,
        groupId: null,
      ));
    }
  });

  @override
  Future<List<Contact>> contacts() => run(() => _contacts.values.toList());

  @override
  Future<int> addContact(ContactDraft draft) => run(() {
    final id = nextId();
    _contacts[id] = _row(id, draft);
    return id;
  });

  @override
  Future<void> updateContact(int id, ContactDraft draft) => run(() {
    if (_contacts.containsKey(id)) _contacts[id] = _row(id, draft);
  });

  @override
  Future<void> deleteContact(int id) => run(() => _contacts.remove(id));

  @override
  Future<void> close() async {}
}

class FakeInventoryStore extends FakeDatabase implements InventoryStore {
  FakeInventoryStore() {
    for (final (name, quantity) in inventorySeed) {
      final id = nextId();
      _rows[id] = (id: id, name: name, quantity: quantity, description: '');
    }
  }

  final _rows = <int, InventoryItem>{};

  @override
  Future<List<InventoryItem>> all() => run(() => _rows.values.toList());

  @override
  Future<int> add(String name, int quantity, String description) => run(() {
    final id = nextId();
    _rows[id] = (
      id: id,
      name: name,
      quantity: quantity,
      description: description,
    );
    return id;
  });

  @override
  Future<void> update(int id, String name, int quantity, String description) =>
      run(() {
        if (_rows.containsKey(id)) {
          _rows[id] = (
            id: id,
            name: name,
            quantity: quantity,
            description: description,
          );
        }
      });

  @override
  Future<void> delete(int id) => run(() => _rows.remove(id));

  @override
  Future<void> close() async {}
}
