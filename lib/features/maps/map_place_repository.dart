import 'map_projection.dart';

typedef MapPlace = ({int id, String name, GeoPoint point});

/// A sample position. The app never asks the device where it is.
const GeoPoint mockCurrentLocation = (lat: 17.4105, lng: 102.7905);

/// Invented places around Udon Thani.
const List<(String, GeoPoint)> _seed = [
  ('Sample Park', (lat: 17.4185, lng: 102.7815)),
  ('Sample Market', (lat: 17.4062, lng: 102.7978)),
  ('Sample Library', (lat: 17.4221, lng: 102.7992)),
  ('Sample Bus Stop', (lat: 17.4019, lng: 102.7806)),
];

abstract interface class MapPlaceRepository {
  /// All places, in the order they were added.
  Future<List<MapPlace>> all();
  Future<int> add(String name, GeoPoint point);
  Future<void> update(int id, String name, GeoPoint point);
  Future<void> delete(int id);
  Future<GeoPoint> currentLocation();
}

/// Places held in memory until the app is closed.
class InMemoryMapPlaceRepository implements MapPlaceRepository {
  InMemoryMapPlaceRepository({this.delay = const Duration(milliseconds: 400)}) {
    for (final (name, point) in _seed) {
      _insert(name, point);
    }
  }

  final Duration delay;

  final _places = <int, MapPlace>{};
  int _lastId = 0;

  int _insert(String name, GeoPoint point) {
    final id = ++_lastId;
    _places[id] = (id: id, name: name, point: point);
    return id;
  }

  Future<T> _after<T>(T Function() body) => Future.delayed(delay, body);

  @override
  Future<List<MapPlace>> all() => _after(() => _places.values.toList());

  @override
  Future<int> add(String name, GeoPoint point) =>
      _after(() => _insert(name, point));

  @override
  Future<void> update(int id, String name, GeoPoint point) => _after(() {
    if (_places.containsKey(id)) {
      _places[id] = (id: id, name: name, point: point);
    }
  });

  @override
  Future<void> delete(int id) => _after(() {
    _places.remove(id);
  });

  @override
  Future<GeoPoint> currentLocation() => _after(() => mockCurrentLocation);
}

/// The repository the page uses. Widget tests replace it.
MapPlaceRepository mapPlaceRepository = InMemoryMapPlaceRepository();
