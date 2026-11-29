import 'package:material_ui/material_ui.dart';

import 'album_repository.dart';

/// An album cover drawn on the device: a two-colour square with rings.
class AlbumCoverPainter extends CustomPainter {
  const AlbumCoverPainter(this.art);

  final AlbumArt art;

  @override
  void paint(Canvas canvas, Size size) {
    final bounds = Offset.zero & size;
    final dark = HSLColor.fromAHSL(1, art.hue, 0.55, 0.35).toColor();
    final light = HSLColor.fromAHSL(
      1,
      (art.hue + 50) % 360,
      0.65,
      0.65,
    ).toColor();
    canvas.drawRect(
      bounds,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [dark, light],
        ).createShader(bounds),
    );
    final ring = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.shortestSide * 0.04
      ..color = const Color(0x99FFFFFF);
    for (var i = 1; i <= art.rings; i++) {
      canvas.drawCircle(
        Offset(size.width * 0.65, size.height * 0.4),
        size.shortestSide * 0.38 * i / art.rings,
        ring,
      );
    }
  }

  @override
  bool shouldRepaint(AlbumCoverPainter oldDelegate) => oldDelegate.art != art;
}
