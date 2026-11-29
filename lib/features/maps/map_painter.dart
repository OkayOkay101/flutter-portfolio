import 'package:material_ui/material_ui.dart';

import 'map_place_repository.dart';
import 'map_projection.dart';

/// Invented roads and water, so that the view has something to read positions
/// against. They do not show real streets.
const List<List<GeoPoint>> _roads = [
  [
    (lat: 17.3900, lng: 102.7870),
    (lat: 17.4100, lng: 102.7885),
    (lat: 17.4140, lng: 102.7890),
    (lat: 17.4400, lng: 102.7940),
  ],
  [
    (lat: 17.4120, lng: 102.7600),
    (lat: 17.4135, lng: 102.7880),
    (lat: 17.4105, lng: 102.8150),
  ],
  [
    (lat: 17.4240, lng: 102.7650),
    (lat: 17.4200, lng: 102.7930),
    (lat: 17.3980, lng: 102.8100),
  ],
];

const List<GeoPoint> _pond = [
  (lat: 17.4205, lng: 102.7790),
  (lat: 17.4215, lng: 102.7835),
  (lat: 17.4170, lng: 102.7850),
  (lat: 17.4155, lng: 102.7805),
];

/// Draws the whole map on the device: no tiles and no map service.
class MapPainter extends CustomPainter {
  const MapPainter({
    required this.camera,
    required this.places,
    required this.currentLocation,
    required this.selectedId,
    required this.colors,
    required this.textDirection,
    required this.labelStyle,
  });

  final MapCamera camera;
  final List<MapPlace> places;
  final GeoPoint currentLocation;
  final int? selectedId;
  final ColorScheme colors;
  final TextDirection textDirection;
  final TextStyle labelStyle;

  @override
  void paint(Canvas canvas, Size size) {
    final projection = MapProjection(camera: camera, size: size);
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = colors.surfaceContainerHighest,
    );
    _paintGrid(canvas, size, projection);
    _paintScenery(canvas, projection);
    _paintCurrentLocation(canvas, projection.toScreen(currentLocation));
    // The selected marker is drawn last, on top of the others.
    for (final place in places) {
      if (place.id != selectedId) _paintMarker(canvas, projection, place);
    }
    for (final place in places) {
      if (place.id == selectedId) _paintMarker(canvas, projection, place);
    }
  }

  void _paintGrid(Canvas canvas, Size size, MapProjection projection) {
    final line = Paint()
      ..color = colors.outlineVariant
      ..strokeWidth = 1;
    // The lines are tied to coordinates, so they move when the map is dragged.
    final step = camera.latSpan / 4;
    final topLeft = projection.toGeo(Offset.zero);
    final bottomRight = projection.toGeo(size.bottomRight(Offset.zero));
    for (
      var i = (bottomRight.lat / step).ceil();
      i <= (topLeft.lat / step).floor();
      i++
    ) {
      final y = projection.toScreen((lat: i * step, lng: topLeft.lng)).dy;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), line);
    }
    for (
      var i = (topLeft.lng / step).ceil();
      i <= (bottomRight.lng / step).floor();
      i++
    ) {
      final x = projection.toScreen((lat: topLeft.lat, lng: i * step)).dx;
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), line);
    }
  }

  void _paintScenery(Canvas canvas, MapProjection projection) {
    Path path(List<GeoPoint> points) =>
        Path()..addPolygon(points.map(projection.toScreen).toList(), false);

    canvas.drawPath(
      path(_pond)..close(),
      Paint()..color = const Color(0x8064B5F6),
    );
    final road = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round
      ..color = colors.outline.withValues(alpha: 0.45);
    for (final points in _roads) {
      canvas.drawPath(path(points), road);
    }
  }

  void _paintCurrentLocation(Canvas canvas, Offset at) {
    canvas
      ..drawCircle(at, 16, Paint()..color = const Color(0x402962FF))
      ..drawCircle(at, 8, Paint()..color = Colors.white)
      ..drawCircle(at, 6, Paint()..color = const Color(0xFF2962FF));
  }

  void _paintMarker(Canvas canvas, MapProjection projection, MapPlace place) {
    final at = projection.toScreen(place.point);
    final selected = place.id == selectedId;
    final radius = selected ? 11.0 : 8.0;
    canvas
      ..drawCircle(at, radius + 2, Paint()..color = Colors.white)
      ..drawCircle(
        at,
        radius,
        Paint()..color = selected ? colors.primary : const Color(0xFFD32F2F),
      );
    final label = TextPainter(
      text: TextSpan(
        text: place.name,
        style: labelStyle.copyWith(
          color: colors.onSurface,
          backgroundColor: colors.surface.withValues(alpha: 0.75),
          fontWeight: selected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      textDirection: textDirection,
      maxLines: 1,
      ellipsis: '…',
    )..layout(maxWidth: 120);
    label
      ..paint(canvas, at + Offset(-label.width / 2, radius + 3))
      ..dispose();
  }

  @override
  bool shouldRepaint(MapPainter oldDelegate) =>
      oldDelegate.camera != camera ||
      oldDelegate.places != places ||
      oldDelegate.currentLocation != currentLocation ||
      oldDelegate.selectedId != selectedId ||
      oldDelegate.colors != colors ||
      oldDelegate.textDirection != textDirection ||
      oldDelegate.labelStyle != labelStyle;
}
