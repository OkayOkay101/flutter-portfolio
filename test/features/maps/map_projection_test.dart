import 'dart:ui';

import 'package:flutter_portfolio/features/maps/map_projection.dart';
import 'package:flutter_test/flutter_test.dart';

const GeoPoint _udon = (lat: 17.4138, lng: 102.7872);
const MapCamera _camera = (center: _udon, latSpan: 0.1);
const Size _size = Size(360, 200);

void main() {
  const projection = MapProjection(camera: _camera, size: _size);

  test('the camera centre is the middle of the screen', () {
    expect(projection.toScreen(_udon), const Offset(180, 100));
  });

  test('north is up and east is right', () {
    final north = projection.toScreen((lat: 17.43, lng: 102.7872));
    final east = projection.toScreen((lat: 17.4138, lng: 102.80));
    expect(north.dy, lessThan(100));
    expect(north.dx, 180);
    expect(east.dx, greaterThan(180));
    expect(east.dy, 100);
  });

  test('the shorter side covers the latitude span', () {
    final top = projection.toScreen((lat: _udon.lat + 0.05, lng: _udon.lng));
    expect(top.dy, closeTo(0, 1e-6));
  });

  test('equal distances on the ground are equal on screen', () {
    // A degree of longitude is shorter than one of latitude away from the
    // equator: cos(17.4138 degrees) is about 0.95417.
    final north = projection.toScreen((lat: _udon.lat + 0.01, lng: _udon.lng));
    final east = projection.toScreen((
      lat: _udon.lat,
      lng: _udon.lng + 0.01 / 0.95417,
    ));
    expect(east.dx - 180, closeTo(100 - north.dy, 0.01));
  });

  test('latitude and longitude survive a round trip through the screen', () {
    for (final point in const <GeoPoint>[
      _udon,
      (lat: 17.4301, lng: 102.8002),
      (lat: 17.0, lng: 103.5),
      (lat: -33.5, lng: -70.6),
    ]) {
      final back = projection.toGeo(projection.toScreen(point));
      expect(back.lat, closeTo(point.lat, 1e-9));
      expect(back.lng, closeTo(point.lng, 1e-9));
    }
  });

  test('screen points survive a round trip through the map', () {
    for (final offset in const [
      Offset.zero,
      Offset(360, 200),
      Offset(17.5, 133.25),
    ]) {
      final back = projection.toScreen(projection.toGeo(offset));
      expect(back.dx, closeTo(offset.dx, 1e-6));
      expect(back.dy, closeTo(offset.dy, 1e-6));
    }
  });

  test('the poles and an empty screen never give invalid numbers', () {
    for (final odd in const [
      MapProjection(
        camera: (center: (lat: 90, lng: 0), latSpan: 1),
        size: _size,
      ),
      MapProjection(camera: _camera, size: Size.zero),
    ]) {
      final geo = odd.toGeo(const Offset(5, 5));
      expect(geo.lat.isFinite && geo.lng.isFinite, isTrue);
    }
  });

  test('zooming is limited in both directions', () {
    var camera = _camera;
    expect(zoomCamera(camera, 0.5).latSpan, 0.05);
    for (var i = 0; i < 40; i++) {
      camera = zoomCamera(camera, 0.5);
    }
    expect(camera.latSpan, minLatSpan);
    for (var i = 0; i < 40; i++) {
      camera = zoomCamera(camera, 2);
    }
    expect(camera.latSpan, maxLatSpan);
    expect(camera.center, _udon);
  });

  test('dragging moves the map with the finger', () {
    const drag = Offset(30, -20);
    final panned = panCamera(_camera, drag, _size);
    final moved = MapProjection(camera: panned, size: _size).toScreen(_udon);
    expect(moved.dx, closeTo(210, 0.1));
    expect(moved.dy, closeTo(80, 0.1));
  });

  test('coordinates are kept on the globe', () {
    expect(clampGeo((lat: 95, lng: -190)), (lat: 90.0, lng: -180.0));
    expect(clampGeo(_udon), _udon);
  });

  test('coordinate text must be a finite number in range', () {
    expect(parseCoordinate(' 17.5 ', 90), 17.5);
    expect(parseCoordinate('-180', 180), -180);
    for (final bad in ['', 'abc', 'NaN', 'Infinity', '-Infinity', '1e999']) {
      expect(parseCoordinate(bad, 180), isNull, reason: bad);
    }
    expect(parseCoordinate('90.1', 90), isNull);
    expect(parseCoordinate('-181', 180), isNull);
  });

  test('a tap finds the nearest marker within reach', () {
    final near = projection.toGeo(const Offset(100, 100));
    final nearer = projection.toGeo(const Offset(110, 100));
    final points = [near, nearer];

    expect(markerAt(projection, points, const Offset(108, 100)), 1);
    expect(markerAt(projection, points, const Offset(90, 100)), 0);
    expect(markerAt(projection, points, const Offset(200, 100)), isNull);
    expect(markerAt(projection, const [], const Offset(100, 100)), isNull);
  });
}
