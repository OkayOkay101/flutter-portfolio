import 'dart:math';

import 'package:flutter_portfolio/features/games/tap_logic.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TapGame newGame() => TapGame(random: Random(2));

  test('starts with 30 seconds and no score', () {
    final game = newGame();
    expect(game.timeLeft, 30);
    expect(game.score, 0);
    expect(game.isOver, isFalse);
  });

  test('every tap scores one point while time is left', () {
    final game = newGame();
    game.tap();
    game.tap();
    expect(game.score, 2);
  });

  test('the timer ends at 0, never goes below, and the score stops', () {
    final game = newGame();
    game.tap();
    for (var i = 0; i < 29; i++) {
      game.tick();
    }
    expect(game.timeLeft, 1);
    expect(game.isOver, isFalse);
    game.tick();
    expect(game.timeLeft, 0);
    expect(game.isOver, isTrue);

    game.tick();
    game.tap();
    expect(game.timeLeft, 0);
    expect(game.score, 1);
  });

  test('the button moves each second inside the area, then stays put', () {
    final game = newGame();
    final seen = <(double, double)>{(game.buttonX, game.buttonY)};
    for (var i = 0; i < 29; i++) {
      game.tick();
      expect(game.buttonX, inInclusiveRange(0, 1));
      expect(game.buttonY, inInclusiveRange(0, 1));
      seen.add((game.buttonX, game.buttonY));
    }
    expect(seen.length, 30);

    game.tick();
    final last = (game.buttonX, game.buttonY);
    game.tick();
    expect((game.buttonX, game.buttonY), last);
  });

  test('restart resets the time and the score', () {
    final game = newGame();
    game.tap();
    for (var i = 0; i < 30; i++) {
      game.tick();
    }
    game.restart();
    expect(game.timeLeft, 30);
    expect(game.score, 0);
    expect(game.isOver, isFalse);
    game.tap();
    expect(game.score, 1);
  });
}
