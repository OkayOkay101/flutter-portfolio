import 'package:flutter_portfolio/features/mock_api/mock_network.dart';
import 'package:flutter_portfolio/features/mock_api/rest_task_repository.dart';
import 'package:flutter_test/flutter_test.dart';

const RestTaskDraft _draft = (
  title: 'Write report',
  description: 'Two pages',
  firstName: 'Sam',
  lastName: 'Sample',
  email: 'sam@example.com',
  phone: '000-000-0000',
  group: 'Class A',
);

void main() {
  late InMemoryRestTaskRepository repository;

  setUp(
    () => repository = InMemoryRestTaskRepository(
      network: MockNetwork(delay: Duration.zero),
    ),
  );

  test('the list starts with the seed tasks and unique ids', () async {
    final tasks = await repository.list();
    expect(tasks, isNotEmpty);
    expect(tasks.map((t) => t.id).toSet().length, tasks.length);
  });

  test('seed contact data is obviously fake', () async {
    for (final task in await repository.list()) {
      expect(task.email, endsWith('@example.com'));
      expect(task.phone, startsWith('000-'));
    }
  });

  test('insert adds a task that detail returns with every field', () async {
    final before = (await repository.list()).length;
    final id = await repository.insert(_draft);

    expect((await repository.list()).length, before + 1);
    expect(await repository.detail(id), (
      id: id,
      title: 'Write report',
      description: 'Two pages',
      firstName: 'Sam',
      lastName: 'Sample',
      email: 'sam@example.com',
      phone: '000-000-0000',
      group: 'Class A',
    ));
  });

  test('update changes that task only', () async {
    final before = await repository.list();
    final target = before.first.id;

    await repository.update(target, _draft);

    final after = await repository.list();
    expect((await repository.detail(target)).title, 'Write report');
    expect(after.skip(1), before.skip(1));
  });

  test('delete removes the task and its id is not reused', () async {
    final id = await repository.insert(_draft);
    await repository.delete(id);

    expect((await repository.list()).map((t) => t.id), isNot(contains(id)));
    await expectLater(
      repository.detail(id),
      throwsA(isA<MockRequestException>()),
    );
    expect(await repository.insert(_draft), isNot(id));
  });

  test('updating or deleting a missing task is an error', () async {
    await expectLater(
      repository.update(999, _draft),
      throwsA(isA<MockRequestException>()),
    );
    await expectLater(
      repository.delete(999),
      throwsA(isA<MockRequestException>()),
    );
  });

  test('a failed insert changes nothing and a retry succeeds once', () async {
    final before = (await repository.list()).length;
    repository.network.failNext.value = true;

    await expectLater(
      repository.insert(_draft),
      throwsA(isA<MockRequestException>()),
    );
    expect((await repository.list()).length, before);

    await repository.insert(_draft);
    expect((await repository.list()).length, before + 1);
  });

  test('a failed list succeeds on retry', () async {
    repository.network.failNext.value = true;
    await expectLater(repository.list(), throwsA(isA<MockRequestException>()));
    expect(await repository.list(), isNotEmpty);
  });

  test('changing a returned list does not change the server data', () async {
    (await repository.list()).clear();
    expect(await repository.list(), isNotEmpty);
  });

  test('items returns the item names of the second API', () async {
    expect(await repository.items(), restItemSeed);
    expect(restItemSeed, isNotEmpty);
  });
}
