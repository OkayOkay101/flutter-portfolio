import 'dart:io';

import 'package:flutter_portfolio/features/local_data/contacts_store.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/fake_local_stores.dart';
import '../../support/temp_databases.dart';

/// Text that would break a query built by string concatenation.
const _hostile = "O'Brien'); DROP TABLE contacts;-- \"%?";

ContactDraft _draft(String firstName, {int? groupId}) => (
  firstName: firstName,
  lastName: 'Last',
  email: 'a@example.com',
  phone: '000 111',
  groupId: groupId,
);

Contact _contact(int id, String firstName, {int? groupId}) => (
  id: id,
  firstName: firstName,
  lastName: 'Last',
  email: 'a@example.com',
  phone: '000 111',
  groupId: groupId,
);

/// Behaviour shared by the SQLite store and the widget-test fake.
void _contract(ContactStore Function() create) {
  late ContactStore store;
  setUp(() => store = create());

  test('starts with no groups and no contacts', () async {
    addTearDown(store.close);
    expect(await store.groups(), isEmpty);
    expect(await store.contacts(), isEmpty);
  });

  test('creates, renames and reads groups in the order added', () async {
    addTearDown(store.close);
    final family = await store.addGroup('Family');
    final work = await store.addGroup('Work');

    await store.renameGroup(family, 'Home');

    expect(await store.groups(), [
      (id: family, name: 'Home'),
      (id: work, name: 'Work'),
    ]);
  });

  test('creates contacts with and without a group', () async {
    addTearDown(store.close);
    final group = await store.addGroup('Family');
    final ann = await store.addContact(_draft('Ann', groupId: group));
    final bob = await store.addContact(_draft('Bob'));

    expect(await store.contacts(), [
      _contact(ann, 'Ann', groupId: group),
      _contact(bob, 'Bob'),
    ]);
  });

  test('updates only the chosen contact, including its group', () async {
    addTearDown(store.close);
    final group = await store.addGroup('Family');
    final ann = await store.addContact(_draft('Ann', groupId: group));
    final bob = await store.addContact(_draft('Bob'));

    await store.updateContact(ann, _draft('Anna'));
    await store.updateContact(bob, _draft('Bob', groupId: group));

    expect(await store.contacts(), [
      _contact(ann, 'Anna'),
      _contact(bob, 'Bob', groupId: group),
    ]);
  });

  test('deletes only the chosen contact', () async {
    addTearDown(store.close);
    final ann = await store.addContact(_draft('Ann'));
    final bob = await store.addContact(_draft('Bob'));

    await store.deleteContact(ann);

    expect(await store.contacts(), [_contact(bob, 'Bob')]);
  });

  test('deleting a group keeps its contacts, now without a group', () async {
    addTearDown(store.close);
    final family = await store.addGroup('Family');
    final work = await store.addGroup('Work');
    final ann = await store.addContact(_draft('Ann', groupId: family));
    final bob = await store.addContact(_draft('Bob', groupId: work));

    await store.deleteGroup(family);

    expect(await store.groups(), [(id: work, name: 'Work')]);
    expect(await store.contacts(), [
      _contact(ann, 'Ann'),
      _contact(bob, 'Bob', groupId: work),
    ]);
  });

  test('stores SQL-looking text as plain text', () async {
    addTearDown(store.close);
    final group = await store.addGroup(_hostile);
    await store.renameGroup(group, '$_hostile!');
    final ContactDraft draft = (
      firstName: _hostile,
      lastName: _hostile,
      email: _hostile,
      phone: _hostile,
      groupId: group,
    );
    final id = await store.addContact(draft);
    await store.updateContact(id, draft);

    expect(await store.groups(), [(id: group, name: '$_hostile!')]);
    expect((await store.contacts()).single.lastName, _hostile);
    expect((await store.contacts()).single.firstName, _hostile);
  });
}

void main() {
  group('in-memory fake', () => _contract(FakeContactStore.new));

  group('SQLite', () {
    final directory = useTempDatabases();
    _contract(SqliteContactStore.new);

    test('keeps rows after the database is closed and reopened', () async {
      final writer = SqliteContactStore();
      final group = await writer.addGroup('Family');
      final ann = await writer.addContact(_draft('Ann', groupId: group));
      await writer.close();

      final reader = SqliteContactStore();
      addTearDown(reader.close);
      expect(await reader.groups(), [(id: group, name: 'Family')]);
      expect(await reader.contacts(), [_contact(ann, 'Ann', groupId: group)]);
      expect(
        File('${directory().path}/portfolio_contacts.db').existsSync(),
        isTrue,
      );
    });

    test('a failed open is not remembered, so retrying works', () async {
      final blocker = Directory('${directory().path}/portfolio_contacts.db');
      await blocker.create();
      final store = SqliteContactStore();
      addTearDown(store.close);

      await expectLater(store.groups(), throwsA(isA<Exception>()));

      await blocker.delete();
      expect(await store.groups(), isEmpty);
    });
  });
}
