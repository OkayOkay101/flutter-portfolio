import 'dart:math';

import 'package:flutter_portfolio/features/games/bullethell_logic.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('a volley is five bullets spread evenly from the spin angle', () {
    final angles = volleyAngles(1.5);
    expect(angles.length, 5);
    for (var i = 0; i < 5; i++) {
      expect(angles[i], closeTo(1.5 + i * 2 * pi / 5, 1e-9));
    }
  });

  group('bounce', () {
    test('keeps the direction while inside the screen', () {
      expect(
        bounceVelocity(position: 200, velocity: 100, radius: 15, width: 360),
        100,
      );
      expect(
        bounceVelocity(position: 200, velocity: -100, radius: 15, width: 360),
        -100,
      );
    });

    test('turns back inwards at each edge', () {
      expect(
        bounceVelocity(position: 346, velocity: 100, radius: 15, width: 360),
        -100,
      );
      expect(
        bounceVelocity(position: 14, velocity: -100, radius: 15, width: 360),
        100,
      );
    });

    test('does not flip back and forth while still past an edge', () {
      expect(
        bounceVelocity(position: 400, velocity: -100, radius: 15, width: 360),
        -100,
      );
      expect(
        bounceVelocity(position: -20, velocity: 100, radius: 15, width: 360),
        100,
      );
    });
  });
}
