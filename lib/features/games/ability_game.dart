import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

import 'ability_logic.dart';

/// What happened on the latest tap. [x] and [y] are where the player aimed.
typedef AbilityCast = ({bool used, int x, int y});

/// A small prototype: a blue player, a red enemy and one ability on a cooldown.
class AbilityGame extends FlameGame with TapCallbacks {
  static const cooldownSeconds = 2;

  final ability = Ability(cooldown: cooldownSeconds.toDouble());

  /// The latest tap, or null while there is nothing to report: before the
  /// first tap and again each time the cooldown ends.
  final lastCast = ValueNotifier<AbilityCast?>(null);

  late RectangleComponent player;
  late RectangleComponent enemy;

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    player = RectangleComponent(
      size: Vector2.all(50),
      position: size / 2,
      paint: Paint()..color = const Color(0xFF2196F3),
    );
    enemy = RectangleComponent(
      size: Vector2.all(50),
      position: Vector2.all(200),
      paint: Paint()..color = const Color(0xFFF44336),
    );
    addAll([player, enemy]);
  }

  @override
  void update(double dt) {
    super.update(dt);
    final wasCoolingDown = ability.remaining > 0;
    ability.update(dt);
    if (wasCoolingDown && ability.remaining == 0) lastCast.value = null;
  }

  @override
  void onTapDown(TapDownEvent event) {
    final target = event.localPosition;
    lastCast.value = (
      used: ability.use(),
      x: target.x.round(),
      y: target.y.round(),
    );
  }
}
