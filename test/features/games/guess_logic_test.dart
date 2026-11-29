import 'dart:math';

import 'package:flutter_portfolio/features/games/guess_logic.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  /// Seed 1 is only used to get a known secret.
  GuessGame newGame() => GuessGame(random: Random(1));
  final secret = Random(1).nextInt(100);

  /// A number that is not the secret.
  final miss = secret == 0 ? 1 : 0;

  void type(GuessGame game, int number) {
    for (final digit in '$number'.split('')) {
      game.typeDigit(int.parse(digit));
    }
  }

  GuessResult? guess(GuessGame game, int number) {
    type(game, number);
    return game.submit();
  }

  test('the secret is between 0 and 99', () {
    final random = Random(5);
    final seen = <int>{};
    for (var i = 0; i < 3000; i++) {
      seen.add(GuessGame(random: random).secret);
    }
    expect(seen.reduce(min), 0);
    expect(seen.reduce(max), 99);
  });

  test('typed digits build the entry and stop at 99', () {
    final game = newGame();
    expect(game.entry, isNull);
    game.typeDigit(0);
    expect(game.entry, 0);
    game.typeDigit(7);
    expect(game.entry, 7);
    game.typeDigit(5);
    expect(game.entry, 75);
    game.typeDigit(9);
    expect(game.entry, 75, reason: 'a third digit would pass 99');
  });

  test('hints say too low, too high or correct', () {
    final low = newGame();
    expect(guess(low, secret - 1), GuessResult.tooLow);
    expect(low.lastResult, GuessResult.tooLow);
    expect(low.entry, isNull);
    expect(low.status, GuessStatus.playing);

    expect(guess(low, secret + 1), GuessResult.tooHigh);
    expect(guess(low, secret), GuessResult.correct);
    expect(low.status, GuessStatus.won);
    expect(low.attempts, 3);
  });

  test('guesses are listed in ascending order, repeats included', () {
    final game = newGame();
    for (final number in [secret + 2, secret - 2, secret + 2]) {
      guess(game, number);
    }
    expect(game.guesses, [secret - 2, secret + 2, secret + 2]);
  });

  test('submitting nothing costs no attempt', () {
    final game = newGame();
    expect(game.submit(), isNull);
    expect(game.attempts, 0);
    expect(game.guesses, isEmpty);
  });

  test('clear removes the entry and the hint', () {
    final game = newGame();
    guess(game, secret - 1);
    type(game, 5);
    game.clear();
    expect(game.entry, isNull);
    expect(game.lastResult, isNull);
    expect(game.attempts, 1);
  });

  test('the game is lost after ten wrong guesses and then ignores input', () {
    expect(guessAttemptLimit, 10);
    final game = newGame();
    for (var i = 0; i < guessAttemptLimit; i++) {
      expect(game.status, GuessStatus.playing);
      expect(game.attemptsLeft, guessAttemptLimit - i);
      guess(game, miss);
    }
    expect(game.status, GuessStatus.lost);
    expect(game.attemptsLeft, 0);

    expect(guess(game, secret), isNull);
    expect(game.status, GuessStatus.lost);
    expect(game.attempts, guessAttemptLimit);
    expect(game.entry, isNull);
  });

  test('a correct guess on the last attempt wins', () {
    final game = newGame();
    for (var i = 0; i < guessAttemptLimit - 1; i++) {
      guess(game, miss);
    }
    expect(guess(game, secret), GuessResult.correct);
    expect(game.status, GuessStatus.won);
  });

  test('a finished game ignores more guesses', () {
    final game = newGame();
    guess(game, secret);
    expect(guess(game, miss), isNull);
    expect(game.attempts, 1);
  });

  test('restart gives a clean game with a new secret', () {
    final random = Random(1);
    final game = GuessGame(random: random);
    guess(game, game.secret);
    final secrets = {game.secret};
    for (var i = 0; i < 5; i++) {
      game.restart();
      secrets.add(game.secret);
    }
    expect(secrets.length, greaterThan(1));
    expect(game.status, GuessStatus.playing);
    expect(game.attempts, 0);
    expect(game.guesses, isEmpty);
    expect(game.entry, isNull);
    expect(game.lastResult, isNull);
  });
}
