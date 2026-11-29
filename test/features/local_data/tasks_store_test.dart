import 'dart:io';

import 'package:flutter_portfolio/features/local_data/tasks_store.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/fake_local_stores.dart';
import '../../support/temp_databases.dart';

/// Text that would break a query built by string concatenation.
const _hostile = "Robert'); DROP TABLE tasks;-- \"%?";

/// Behaviour shared by the SQLite store and the widget-test fake.
void _contract(TaskStore Function() create) {
  late TaskStore store;
  setUp(() => store = create());

  Future<List<String>> titles() async => [
    for (final task in await store.all()) task.title,
  ];

  test('starts empty', () async {
    addTearDown(store.close);
    expect(await store.all(), isEmpty);
  });

  test('creates tasks and reads them newest first', () async {
    addTearDown(store.close);
    final first = await store.add('first', 'a');
    final second = await store.add('second', '');

    expect(await store.all(), [
      (id: second, title: 'second', description: ''),
      (id: first, title: 'first', description: 'a'),
    ]);
  });

  test('updates only the chosen task', () async {
    addTearDown(store.close);
    final first = await store.add('first', 'a');
    final second = await store.add('second', 'b');

    await store.update(first, 'changed', 'c');

    expect(await store.all(), [
      (id: second, title: 'second', description: 'b'),
      (id: first, title: 'changed', description: 'c'),
    ]);
  });

  test('deletes only the chosen task', () async {
    addTearDown(store.close);
    final first = await store.add('first', 'a');
    await store.add('second', 'b');

    await store.delete(first);

    expect(await titles(), ['second']);
  });

  test('stores SQL-looking text as plain text', () async {
    addTearDown(store.close);
    final id = await store.add(_hostile, _hostile);
    await store.update(id, _hostile, '$_hostile!');

    expect(await store.all(), [
      (id: id, title: _hostile, description: '$_hostile!'),
    ]);
  });
}

void main() {
  group('in-memory fake', () => _contract(FakeTaskStore.new));

  group('SQLite', () {
    final directory = useTempDatabases();
    _contract(SqliteTaskStore.new);

    test('keeps rows after the database is closed and reopened', () async {
      final writer = SqliteTaskStore();
      final id = await writer.add('keep me', 'details');
      await writer.close();

      final reader = SqliteTaskStore();
      addTearDown(reader.close);
      expect(await reader.all(), [
        (id: id, title: 'keep me', description: 'details'),
      ]);
      expect(
        File('${directory().path}/portfolio_tasks.db').existsSync(),
        isTrue,
      );
    });

    test('a failed open is not remembered, so retrying works', () async {
      // A directory where the database file should be makes opening fail.
      final blocker = Directory('${directory().path}/portfolio_tasks.db');
      await blocker.create();
      final store = SqliteTaskStore();
      addTearDown(store.close);

      await expectLater(store.all(), throwsA(isA<Exception>()));

      await blocker.delete();
      expect(await store.all(), isEmpty);
    });

    test('can be used again after close', () async {
      final store = SqliteTaskStore();
      addTearDown(store.close);
      await store.add('one', '');
      await store.close();

      expect(await store.all(), hasLength(1));
    });
  });
}
