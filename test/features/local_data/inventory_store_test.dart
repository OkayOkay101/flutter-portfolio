import 'dart:io';

import 'package:flutter_portfolio/features/local_data/inventory_store.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/fake_local_stores.dart';
import '../../support/temp_databases.dart';

/// Text that would break a query built by string concatenation.
const _hostile = "Nuts'); DROP TABLE items;-- \"%?";

/// Behaviour shared by the SQLite store and the widget-test fake.
void _contract(InventoryStore Function() create) {
  late InventoryStore store;
  setUp(() => store = create());

  Future<List<(String, int)>> rows() async => [
    for (final item in await store.all()) (item.name, item.quantity),
  ];

  test('a new database holds the two sample items', () async {
    addTearDown(store.close);
    expect(await rows(), [('Item 1', 1), ('Item 2', 2)]);
  });

  test('creates items and reads them in the order added', () async {
    addTearDown(store.close);
    final id = await store.add('Bolt', 40, 'M4');

    expect((await store.all()).last, (
      id: id,
      name: 'Bolt',
      quantity: 40,
      description: 'M4',
    ));
    expect(await store.all(), hasLength(3));
  });

  test('updates only the chosen item', () async {
    addTearDown(store.close);
    final id = await store.add('Bolt', 40, 'M4');

    await store.update(id, 'Screw', 0, '');

    expect(await rows(), [('Item 1', 1), ('Item 2', 2), ('Screw', 0)]);
    expect((await store.all()).last.description, '');
  });

  test('deletes only the chosen item', () async {
    addTearDown(store.close);
    final first = (await store.all()).first;

    await store.delete(first.id);

    expect(await rows(), [('Item 2', 2)]);
  });

  test('stores SQL-looking text as plain text', () async {
    addTearDown(store.close);
    final id = await store.add(_hostile, 1, _hostile);
    await store.update(id, _hostile, 2, '$_hostile!');

    expect((await store.all()).last, (
      id: id,
      name: _hostile,
      quantity: 2,
      description: '$_hostile!',
    ));
  });
}

void main() {
  group('in-memory fake', () => _contract(FakeInventoryStore.new));

  group('SQLite', () {
    final directory = useTempDatabases();
    _contract(SqliteInventoryStore.new);

    test('keeps rows after reopen without seeding them again', () async {
      final writer = SqliteInventoryStore();
      await writer.add('Bolt', 40, 'M4');
      await writer.close();

      final reader = SqliteInventoryStore();
      addTearDown(reader.close);
      expect(
        [for (final item in await reader.all()) item.name],
        ['Item 1', 'Item 2', 'Bolt'],
      );
      expect(
        File('${directory().path}/portfolio_inventory.db').existsSync(),
        isTrue,
      );
    });

    test('deleted sample items do not come back after reopen', () async {
      final writer = SqliteInventoryStore();
      for (final item in await writer.all()) {
        await writer.delete(item.id);
      }
      await writer.close();

      final reader = SqliteInventoryStore();
      addTearDown(reader.close);
      expect(await reader.all(), isEmpty);
    });

    test('a failed open is not remembered, so retrying works', () async {
      final blocker = Directory('${directory().path}/portfolio_inventory.db');
      await blocker.create();
      final store = SqliteInventoryStore();
      addTearDown(store.close);

      await expectLater(store.all(), throwsA(isA<Exception>()));

      await blocker.delete();
      expect(await store.all(), hasLength(2));
    });
  });
}
