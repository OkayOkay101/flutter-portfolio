import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flutter/services.dart';
import 'package:flutter_portfolio/app/app.dart';
import 'package:flutter_portfolio/app/settings.dart';
import 'package:flutter_portfolio/features/games/ability_game.dart';
import 'package:flutter_portfolio/features/games/bullethell_game.dart';
import 'package:flutter_portfolio/features/games/games_features.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/pump_feature.dart';
import '../../support/test_overrides.dart';

/// A running game never settles, so frames are pumped one at a time.
Future<void> frames(WidgetTester tester, [int count = 5]) async {
  for (var i = 0; i < count; i++) {
    await tester.pump(const Duration(milliseconds: 16));
  }
}

T gameOf<T extends Game>(WidgetTester tester) =>
    tester.widget<GameWidget<T>>(find.byType(GameWidget<T>)).game!;

void main() {
  setUp(installTestOverrides);

  Future<void> open(WidgetTester tester, String id, [String code = 'en']) =>
      pumpFeature(
        tester,
        gameFeatures.singleWhere((e) => e.id == id),
        Locale(code),
      );

  Future<void> openFromMenu(WidgetTester tester, String id) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final settings = AppSettings();
    await settings.setLocale(const Locale('en'));
    await tester.pumpWidget(PortfolioApp(settings: settings));
    await tester.pumpAndSettle();
    final tile = find.byKey(ValueKey('feature-$id'));
    await tester.scrollUntilVisible(tile, 200);
    await tester.pumpAndSettle();
    await tester.tap(tile);
    await tester.pumpAndSettle();
  }

  Future<void> systemBack(WidgetTester tester) async {
    await tester.binding.handlePopRoute();
    // Long enough for a route transition, without waiting for a game to stop.
    await frames(tester, 40);
  }

  group('bullethell', () {
    Future<BulletHellGame> start(
      WidgetTester tester, [
      String code = 'en',
    ]) async {
      await open(tester, 'bullethell', code);
      await tester.tap(find.byType(FilledButton));
      await frames(tester);
      return gameOf<BulletHellGame>(tester);
    }

    PlayerShip player(BulletHellGame game) => game.player;
    Shooter shooter(BulletHellGame game) => game.shooter;
    Iterable<EnemyBullet> bullets(BulletHellGame game) =>
        game.children.whereType<EnemyBullet>();

    /// Puts the ship on the shooter, where new bullets appear, until it dies.
    Future<void> die(WidgetTester tester, BulletHellGame game) async {
      for (var i = 0; i < 200 && !game.isOver; i++) {
        player(game).position.setFrom(shooter(game).position);
        await frames(tester, 1);
      }
      await frames(tester);
    }

    for (final code in ['en', 'th']) {
      testWidgets('builds and runs on a small screen ($code)', (tester) async {
        await open(tester, 'bullethell', code);
        expect(find.byType(GameWidget<BulletHellGame>), findsNothing);
        await tester.tap(find.byType(FilledButton));
        await frames(tester, 30);
        final game = gameOf<BulletHellGame>(tester);
        expect(game.paused, isFalse);
        expect(game.health.value, 3);
        expect(bullets(game).length, greaterThanOrEqualTo(5));
        final x = shooter(game).position.x;
        await frames(tester);
        expect(shooter(game).position.x, isNot(x));
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('the shooter turns around and stays on screen', (tester) async {
      final game = await start(tester);
      final directions = <double>{};
      for (var i = 0; i < 80; i++) {
        // Keep the ship away from the bullets so the game stays alive.
        game.health.value = 3;
        await tester.pump(const Duration(milliseconds: 100));
        directions.add(shooter(game).velocity.x.sign);
        expect(shooter(game).position.x, inInclusiveRange(0, game.size.x));
      }
      expect(directions, {-1.0, 1.0});
    });

    testWidgets('dragging moves the ship, which cannot leave the screen', (
      tester,
    ) async {
      final game = await start(tester);
      final area = find.byType(GameWidget<BulletHellGame>);
      final before = player(game).position.clone();
      final drag = await tester.startGesture(tester.getCenter(area));
      for (var i = 0; i < 5; i++) {
        await drag.moveBy(const Offset(10, 8));
        await frames(tester, 1);
      }
      expect(player(game).position.x, greaterThan(before.x + 20));
      expect(player(game).position.y, greaterThan(before.y + 15));

      await drag.moveBy(const Offset(-2000, -2000));
      await frames(tester);
      await drag.up();
      await frames(tester);
      expect(player(game).position.x, PlayerShip.shipRadius);
      expect(player(game).position.y, PlayerShip.shipRadius);
    });

    testWidgets('arrow keys still move the ship', (tester) async {
      final game = await start(tester);
      final before = player(game).position.x;
      await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowRight);
      await frames(tester);
      expect(player(game).position.x, greaterThan(before));
      await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowRight);
      await frames(tester, 1);
      final stopped = player(game).position.x;
      await frames(tester);
      expect(player(game).position.x, stopped);
    });

    testWidgets('three hits end the game and everything stops', (tester) async {
      final game = await start(tester);
      await die(tester, game);
      expect(game.isOver, isTrue);
      expect(game.paused, isTrue);
      expect(game.health.value, 0);
      expect(find.text('Game Over'), findsOneWidget);
      expect(find.textContaining('Health: 0'), findsOneWidget);

      final at = shooter(game).position.clone();
      final shots = bullets(game).length;
      final ship = player(game).position.clone();
      await tester.drag(
        find.byType(GameWidget<BulletHellGame>),
        const Offset(60, 120),
        warnIfMissed: false,
      );
      await tester.pump(const Duration(seconds: 2));
      expect(shooter(game).position, at);
      expect(bullets(game).length, shots);
      expect(player(game).position, ship);

      // Coming back to the app must not wake a finished game.
      for (final state in [
        AppLifecycleState.inactive,
        AppLifecycleState.hidden,
        AppLifecycleState.paused,
        AppLifecycleState.hidden,
        AppLifecycleState.inactive,
        AppLifecycleState.resumed,
      ]) {
        tester.binding.handleAppLifecycleStateChanged(state);
      }
      await frames(tester);
      expect(game.paused, isTrue);
      expect(shooter(game).position, at);
      expect(game.health.value, 0);
    });

    testWidgets('restart gives a fresh running game', (tester) async {
      final game = await start(tester);
      await die(tester, game);
      await tester.tap(find.text('Restart'));
      await frames(tester, 2);

      expect(find.text('Game Over'), findsNothing);
      expect(game.isOver, isFalse);
      expect(game.paused, isFalse);
      expect(game.health.value, 3);
      expect(game.children.whereType<PlayerShip>().single, game.player);
      expect(game.children.whereType<Shooter>().single, game.shooter);
      expect(bullets(game), isEmpty);
      expect(game.camera.parent, game);
      expect(game.world.parent, game);
      await frames(tester, 20);
      expect(bullets(game), isNotEmpty);
      expect(tester.takeException(), isNull);
    });

    testWidgets('a finger already dragging survives a restart', (tester) async {
      final game = await start(tester);
      final area = find.byType(GameWidget<BulletHellGame>);
      final drag = await tester.startGesture(
        tester.getBottomLeft(area) + const Offset(30, -30),
      );
      await drag.moveBy(const Offset(30, 0));
      await die(tester, game);

      game.restart();
      // Moves before the new ship's first frame.
      await drag.moveBy(const Offset(25, 0));
      await frames(tester);
      expect(tester.takeException(), isNull);

      final before = game.player.position.x;
      await drag.moveBy(const Offset(25, 0));
      await frames(tester);
      expect(game.player.position.x, greaterThan(before));
      await drag.up();
    });

    testWidgets('leaving the page stops the game loop', (tester) async {
      final game = await start(tester);
      await tester.pumpWidget(const SizedBox());
      await tester.pump();
      final at = shooter(game).position.clone();
      await tester.pump(const Duration(seconds: 2));
      expect(game.isAttached, isFalse);
      expect(shooter(game).position, at);
      expect(tester.binding.transientCallbackCount, 0);
      expect(tester.takeException(), isNull);
    });

    testWidgets('system back: game, then start screen, then menu', (
      tester,
    ) async {
      await openFromMenu(tester, 'bullethell');
      await tester.tap(find.text('Start Game'));
      await frames(tester);
      final game = gameOf<BulletHellGame>(tester);

      await systemBack(tester);
      expect(find.text('Start Game'), findsOneWidget);
      expect(find.byType(GameWidget<BulletHellGame>), findsNothing);
      expect(game.isAttached, isFalse);

      await systemBack(tester);
      await tester.pumpAndSettle();
      expect(find.text('Flutter Portfolio'), findsOneWidget);
      expect(find.text('Start Game'), findsNothing);
    });
  });

  testWidgets('guess: system back goes to the start screen, then the menu', (
    tester,
  ) async {
    await openFromMenu(tester, 'guess');
    await tester.tap(find.text('Start Game'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Attempts'), findsOneWidget);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('Start Game'), findsOneWidget);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('Flutter Portfolio'), findsOneWidget);
  });

  group('flame', () {
    String status(WidgetTester tester) =>
        tester.widget<Text>(find.byKey(const ValueKey('flame-status'))).data!;

    Future<void> tapGame(WidgetTester tester, Offset at) async {
      final origin = tester.getTopLeft(find.byType(GameWidget<AbilityGame>));
      await tester.tapAt(origin + at);
      // Flame delivers a tap once the gesture is no longer ambiguous.
      await tester.pump(const Duration(milliseconds: 150));
      await frames(tester, 2);
    }

    testWidgets('the status says ready again once the cooldown ends', (
      tester,
    ) async {
      await open(tester, 'flame');
      await frames(tester);
      await tapGame(tester, const Offset(40, 60));
      await tapGame(tester, const Offset(90, 90));
      expect(status(tester), 'Ability on cooldown!');

      // Still cooling down: the label must not change early.
      await tester.pump(const Duration(seconds: 1));
      expect(status(tester), 'Ability on cooldown!');

      for (var i = 0; i < 15; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(status(tester), 'Ability ready');
      expect(tester.takeException(), isNull);
    });

    for (final code in ['en', 'th']) {
      testWidgets('builds a blue player and a red enemy ($code)', (
        tester,
      ) async {
        await open(tester, 'flame', code);
        await frames(tester);
        final game = gameOf<AbilityGame>(tester);
        final boxes = game.children.whereType<RectangleComponent>().toList();
        expect(boxes, [game.player, game.enemy]);
        expect(game.player.paint.color.toARGB32(), Colors.blue.toARGB32());
        expect(game.enemy.paint.color.toARGB32(), Colors.red.toARGB32());
        expect(game.player.size, Vector2.all(50));
        expect(game.player.position, game.size / 2);
        expect(game.enemy.position, Vector2.all(200));
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('a tap uses the ability, which then has to cool down', (
      tester,
    ) async {
      await open(tester, 'flame');
      await frames(tester);
      expect(status(tester), 'Ability ready');

      await tapGame(tester, const Offset(40, 60));
      expect(status(tester), 'Ability used! Target: (40, 60)');

      await tapGame(tester, const Offset(90, 90));
      expect(status(tester), 'Ability on cooldown!');

      for (var i = 0; i < 25; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      await tapGame(tester, const Offset(90, 90));
      expect(status(tester), 'Ability used! Target: (90, 90)');
      expect(tester.takeException(), isNull);
    });

    testWidgets('leaving the page stops the game loop', (tester) async {
      await open(tester, 'flame');
      await frames(tester);
      final game = gameOf<AbilityGame>(tester);
      await tapGame(tester, const Offset(40, 60));
      await tester.pumpWidget(const SizedBox());
      await tester.pump();
      final remaining = game.ability.remaining;
      expect(remaining, greaterThan(0));
      await tester.pump(const Duration(seconds: 5));
      expect(game.ability.remaining, remaining);
      expect(game.isAttached, isFalse);
      expect(tester.binding.transientCallbackCount, 0);
      expect(tester.takeException(), isNull);
    });
  });
}
