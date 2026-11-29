import 'dart:math';

import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';
import 'package:flutter/services.dart';

import 'bullethell_logic.dart';

class BulletHellGame extends FlameGame
    with HasKeyboardHandlerComponents, DragCallbacks {
  static const gameOverOverlay = 'GameOver';
  static const maxHealth = 3;
  static const _volleySeconds = 0.1;

  /// The ship's remaining health, watched by the page.
  final health = ValueNotifier<int>(maxHealth);

  late PlayerShip player;
  late Shooter shooter;

  double _sinceVolley = 0;
  double _spinAngle = 0;

  bool get isOver => health.value <= 0;

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    _addShips();
  }

  void _addShips() {
    player = PlayerShip(size / 2);
    shooter = Shooter(Vector2(200, 100));
    addAll([player, shooter]);
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (isOver) return;

    _sinceVolley += dt;
    _spinAngle += dt;

    if (_sinceVolley >= _volleySeconds) {
      _sinceVolley = 0;
      addAll([
        for (final angle in volleyAngles(_spinAngle))
          EnemyBullet(shooter.position, angle),
      ]);
    }
  }

  @override
  void onDragUpdate(DragUpdateEvent event) {
    if (isOver) return;
    player.moveBy(event.localDelta);
  }

  void hitPlayer() {
    if (isOver) return;
    health.value--;
    if (isOver) {
      overlays.add(gameOverOverlay);
      pauseEngine();
    }
  }

  void restart() {
    // Only the game's own pieces: the camera and world are children too.
    removeAll([player, shooter, ...children.whereType<EnemyBullet>()]);
    _addShips();
    _sinceVolley = 0;
    _spinAngle = 0;
    health.value = maxHealth;
    overlays.remove(gameOverOverlay);
    resumeEngine();
  }
}

class PlayerShip extends CircleComponent
    with HasGameReference<BulletHellGame>, KeyboardHandler {
  PlayerShip(Vector2 position)
    : super(
        position: position,
        radius: shipRadius,
        anchor: Anchor.center,
        paint: Paint()..color = const Color(0xFF0000FF),
      );

  static const shipRadius = 10.0;
  static const _speed = 200.0;

  /// Direction held on a hardware keyboard.
  final velocity = Vector2.zero();

  @override
  void update(double dt) {
    super.update(dt);
    moveBy(velocity * _speed * dt);
  }

  void moveBy(Vector2 delta) {
    position.add(delta);
    _stayOnScreen();
  }

  void _stayOnScreen() {
    final area = game.size;
    position.setValues(
      position.x.clamp(radius, max(radius, area.x - radius)),
      position.y.clamp(radius, max(radius, area.y - radius)),
    );
  }

  @override
  bool onKeyEvent(KeyEvent event, Set<LogicalKeyboardKey> keysPressed) {
    velocity.setZero();
    if (keysPressed.contains(LogicalKeyboardKey.arrowUp)) {
      velocity.y = -1;
    } else if (keysPressed.contains(LogicalKeyboardKey.arrowDown)) {
      velocity.y = 1;
    }
    if (keysPressed.contains(LogicalKeyboardKey.arrowLeft)) {
      velocity.x = -1;
    } else if (keysPressed.contains(LogicalKeyboardKey.arrowRight)) {
      velocity.x = 1;
    }
    return true;
  }
}

class Shooter extends CircleComponent with HasGameReference<BulletHellGame> {
  Shooter(Vector2 position)
    : super(
        position: position,
        radius: 15,
        anchor: Anchor.center,
        paint: Paint()..color = const Color(0xFF00FF00),
      );

  /// Units per second, sideways only.
  final velocity = Vector2(100, 0);

  @override
  void update(double dt) {
    super.update(dt);
    position.addScaled(velocity, dt);
    velocity.x = bounceVelocity(
      position: position.x,
      velocity: velocity.x,
      radius: radius,
      width: game.size.x,
    );
  }
}

class EnemyBullet extends CircleComponent
    with HasGameReference<BulletHellGame> {
  EnemyBullet(Vector2 position, double angle)
    : velocity = Vector2(cos(angle), sin(angle))..scale(150),
      super(
        position: position,
        radius: 5,
        anchor: Anchor.center,
        paint: Paint()..color = const Color(0xFFFF0000),
      );

  final Vector2 velocity;

  @override
  void update(double dt) {
    super.update(dt);
    position.addScaled(velocity, dt);

    if (position.x < 0 ||
        position.x > game.size.x ||
        position.y < 0 ||
        position.y > game.size.y) {
      removeFromParent();
    } else if (!game.isOver && game.player.toRect().overlaps(toRect())) {
      removeFromParent();
      game.hitPlayer();
    }
  }
}
