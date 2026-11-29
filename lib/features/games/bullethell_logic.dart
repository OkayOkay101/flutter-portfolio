import 'dart:math';

const bulletsPerVolley = 5;

/// Directions, in radians, of one ring of bullets.
List<double> volleyAngles(double spinAngle) => [
  for (var i = 0; i < bulletsPerVolley; i++)
    spinAngle + (i / bulletsPerVolley) * 2 * pi,
];

/// The shooter's next horizontal speed. At an edge it always points back
/// inwards, so a shooter that is already outside cannot get stuck there.
double bounceVelocity({
  required double position,
  required double velocity,
  required double radius,
  required double width,
}) {
  if (position - radius < 0) return velocity.abs();
  if (position + radius > width) return -velocity.abs();
  return velocity;
}
