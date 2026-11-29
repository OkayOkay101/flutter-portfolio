import 'dart:math' as math;
import 'dart:ui';

typedef GeoPoint = ({double lat, double lng});

/// What the map shows: [latSpan] degrees of latitude fit across the shorter
/// side of the view, around [center].
typedef MapCamera = ({GeoPoint center, double latSpan});

const double minLatSpan = 0.005;
const double maxLatSpan = 2;

/// Converts between coordinates and view pixels. It is a flat projection that
/// scales longitude by the latitude of the camera, which keeps shapes true at
/// town scale.
class MapProjection {
  const MapProjection({required this.camera, required this.size});

  final MapCamera camera;
  final Size size;

  double get _pixelsPerLat => math.max(size.shortestSide, 1) / camera.latSpan;

  // The floor keeps the scale above zero at the poles.
  double get _pixelsPerLng =>
      _pixelsPerLat *
      math.max(math.cos(camera.center.lat * math.pi / 180), 0.01);

  Offset toScreen(GeoPoint point) => Offset(
    size.width / 2 + (point.lng - camera.center.lng) * _pixelsPerLng,
    size.height / 2 - (point.lat - camera.center.lat) * _pixelsPerLat,
  );

  GeoPoint toGeo(Offset offset) => (
    lat: camera.center.lat - (offset.dy - size.height / 2) / _pixelsPerLat,
    lng: camera.center.lng + (offset.dx - size.width / 2) / _pixelsPerLng,
  );
}

GeoPoint clampGeo(GeoPoint point) =>
    (lat: point.lat.clamp(-90.0, 90.0), lng: point.lng.clamp(-180.0, 180.0));

/// A [factor] below one zooms in.
MapCamera zoomCamera(MapCamera camera, double factor) => (
  center: camera.center,
  latSpan: (camera.latSpan * factor).clamp(minLatSpan, maxLatSpan),
);

/// Moves the camera so that the map follows a finger that moved by [drag].
MapCamera panCamera(MapCamera camera, Offset drag, Size size) {
  final projection = MapProjection(camera: camera, size: size);
  return (
    center: clampGeo(projection.toGeo(size.center(Offset.zero) - drag)),
    latSpan: camera.latSpan,
  );
}

/// The number typed for a latitude or longitude, or null unless it is within
/// plus or minus [limit].
double? parseCoordinate(String text, double limit) {
  final value = double.tryParse(text.trim());
  if (value == null || !value.isFinite || value.abs() > limit) return null;
  return value;
}

/// The index of the point drawn nearest to [tap], if one is within [reach]
/// pixels of it.
int? markerAt(
  MapProjection projection,
  List<GeoPoint> points,
  Offset tap, {
  double reach = 24,
}) {
  int? nearest;
  var best = reach;
  for (final (index, point) in points.indexed) {
    final distance = (projection.toScreen(point) - tap).distance;
    if (distance <= best) {
      best = distance;
      nearest = index;
    }
  }
  return nearest;
}
