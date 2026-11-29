import 'mock_network.dart';

typedef Album = ({int id, String title});

/// What the cover of an album looks like. The original downloaded pictures;
/// here they are drawn from these values.
typedef AlbumArt = ({double hue, int rings});

/// The same id always gives the same cover.
AlbumArt albumArt(int id) =>
    // Steps of the golden angle keep neighbouring hues far apart.
    (hue: (id * 137.508) % 360, rings: 2 + id.abs() % 4);

abstract interface class AlbumRepository {
  MockNetwork get network;
  Future<List<Album>> all();
}

const List<String> _titles = [
  'Morning Light',
  'Quiet River',
  'Paper Planes',
  'Green Fields',
  'Night Market',
  'Rainy Season',
  'Blue Hour',
  'Old Bicycle',
  'Mountain Road',
  'Lotus Pond',
  'Harvest Days',
  'City Lamps',
];

class InMemoryAlbumRepository implements AlbumRepository {
  InMemoryAlbumRepository({MockNetwork? network})
    : network = network ?? MockNetwork();

  @override
  final MockNetwork network;

  @override
  Future<List<Album>> all() => network.send(
    () => [
      for (final (index, title) in _titles.indexed)
        (id: index + 1, title: title),
    ],
  );
}

/// The repository the page uses. Widget tests replace it.
AlbumRepository albumRepository = InMemoryAlbumRepository();
