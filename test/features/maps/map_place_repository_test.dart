import 'package:flutter_portfolio/features/maps/map_place_repository.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late InMemoryMapPlaceRepository repository;

  setUp(() => repository = InMemoryMapPlaceRepository(delay: Duration.zero));

  test('seed places are around Udon Thani with unique ids', () async {
    final places = await repository.all();
    expect(places, isNotEmpty);
    expect(places.map((p) => p.id).toSet().length, places.length);
    for (final place in places) {
      expect(place.point.lat, closeTo(17.41, 0.05), reason: place.name);
      expect(place.point.lng, closeTo(102.79, 0.05), reason: place.name);
    }
  });

  test('add, update and delete a place', () async {
    final count = (await repository.all()).length;

    final id = await repository.add('Cafe', (lat: 17.42, lng: 102.78));
    expect((await repository.all()).last, (
      id: id,
      name: 'Cafe',
      point: (lat: 17.42, lng: 102.78),
    ));

    await repository.update(id, 'Library', (lat: 17.4, lng: 102.8));
    expect((await repository.all()).last, (
      id: id,
      name: 'Library',
      point: (lat: 17.4, lng: 102.8),
    ));

    await repository.delete(id);
    expect((await repository.all()).length, count);
    expect(await repository.add('Again', (lat: 17.4, lng: 102.8)), isNot(id));
  });

  test('updating a missing place adds nothing', () async {
    final before = await repository.all();
    await repository.update(999, 'Ghost', (lat: 0, lng: 0));
    expect(await repository.all(), before);
  });

  test('the current location is a fixed sample point near the seeds', () async {
    final first = await repository.currentLocation();
    expect(first, mockCurrentLocation);
    expect(await repository.currentLocation(), first);
    expect(first.lat, closeTo(17.41, 0.05));
    expect(first.lng, closeTo(102.79, 0.05));
  });
}
