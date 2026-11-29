import 'mock_network.dart';

/// One row of the sample task API, with the columns the original server had.
typedef RestTask = ({
  int id,
  String title,
  String description,
  String firstName,
  String lastName,
  String email,
  String phone,
  String group,
});

/// A task as sent by the insert and update requests.
typedef RestTaskDraft = ({
  String title,
  String description,
  String firstName,
  String lastName,
  String email,
  String phone,
  String group,
});

/// The requests the original apps sent to their REST servers.
abstract interface class RestTaskRepository {
  MockNetwork get network;

  /// All tasks, oldest first.
  Future<List<RestTask>> list();
  Future<RestTask> detail(int id);
  Future<int> insert(RestTaskDraft draft);
  Future<void> update(int id, RestTaskDraft draft);
  Future<void> delete(int id);

  /// The item names that the second API listed.
  Future<List<String>> items();
}

const List<RestTaskDraft> _seed = [
  (
    title: 'Prepare presentation',
    description: 'Slides for the mobile programming class.',
    firstName: 'Alex',
    lastName: 'Example',
    email: 'alex@example.com',
    phone: '000-000-0001',
    group: 'Group A',
  ),
  (
    title: 'Review pull request',
    description: 'Check the layout on a small screen.',
    firstName: 'Bailey',
    lastName: 'Sample',
    email: 'bailey@example.com',
    phone: '000-000-0002',
    group: 'Group B',
  ),
  (
    title: 'Write test cases',
    description: 'Cover insert, update and delete.',
    firstName: 'Casey',
    lastName: 'Demo',
    email: 'casey@example.com',
    phone: '000-000-0003',
    group: 'Group A',
  ),
];

const List<String> restItemSeed = [
  'Notebook',
  'Pencil',
  'Eraser',
  'Ruler',
  'USB drive',
];

/// A server held in memory. Its data lasts until the app is closed.
class InMemoryRestTaskRepository implements RestTaskRepository {
  InMemoryRestTaskRepository({MockNetwork? network})
    : network = network ?? MockNetwork() {
    _seed.forEach(_add);
  }

  @override
  final MockNetwork network;

  final _rows = <int, RestTask>{};
  int _lastId = 0;

  int _add(RestTaskDraft draft) {
    final id = ++_lastId;
    _rows[id] = _row(id, draft);
    return id;
  }

  RestTask _row(int id, RestTaskDraft draft) => (
    id: id,
    title: draft.title,
    description: draft.description,
    firstName: draft.firstName,
    lastName: draft.lastName,
    email: draft.email,
    phone: draft.phone,
    group: draft.group,
  );

  RestTask _find(int id) =>
      _rows[id] ?? (throw const MockRequestException('no such task'));

  @override
  Future<List<RestTask>> list() => network.send(() => _rows.values.toList());

  @override
  Future<RestTask> detail(int id) => network.send(() => _find(id));

  @override
  Future<int> insert(RestTaskDraft draft) => network.send(() => _add(draft));

  @override
  Future<void> update(int id, RestTaskDraft draft) => network.send(() {
    _find(id);
    _rows[id] = _row(id, draft);
  });

  @override
  Future<void> delete(int id) => network.send(() {
    _find(id);
    _rows.remove(id);
  });

  @override
  Future<List<String>> items() => network.send(() => [...restItemSeed]);
}

/// The repository the page uses. Widget tests replace it.
RestTaskRepository restTaskRepository = InMemoryRestTaskRepository();
