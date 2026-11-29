import 'dart:math';

const guessMin = 0;
const guessMax = 99;

/// Halving the range always finds the number within seven guesses.
const guessAttemptLimit = 10;

enum GuessResult { tooLow, tooHigh, correct }

enum GuessStatus { playing, won, lost }

/// One round of guess the number, including the number being typed.
class GuessGame {
  GuessGame({Random? random}) : _random = random ?? Random() {
    restart();
  }

  final Random _random;
  final _guesses = <int>[];

  late int _secret;
  int get secret => _secret;

  /// The number typed so far, or null when nothing is typed.
  int? get entry => _entry;
  int? _entry;

  /// The answer to the latest guess, shown as the hint.
  GuessResult? get lastResult => _lastResult;
  GuessResult? _lastResult;

  /// Every guess of this round in ascending order.
  List<int> get guesses => List.unmodifiable(_guesses);
  int get attempts => _guesses.length;
  int get attemptsLeft => guessAttemptLimit - attempts;

  GuessStatus get status {
    if (_lastResultWon) return GuessStatus.won;
    return attemptsLeft > 0 ? GuessStatus.playing : GuessStatus.lost;
  }

  bool _lastResultWon = false;

  /// Adds a digit unless the number would pass [guessMax].
  void typeDigit(int digit) {
    if (status != GuessStatus.playing) return;
    final next = (_entry ?? 0) * 10 + digit;
    if (next <= guessMax) _entry = next;
  }

  void clear() {
    _entry = null;
    _lastResult = null;
  }

  /// Guesses the typed number. Returns null, at no cost, when nothing is typed
  /// or the round is over.
  GuessResult? submit() {
    final guess = _entry;
    if (guess == null || status != GuessStatus.playing) return null;
    _entry = null;
    _guesses
      ..add(guess)
      ..sort();
    final result = guess == _secret
        ? GuessResult.correct
        : guess < _secret
        ? GuessResult.tooLow
        : GuessResult.tooHigh;
    _lastResultWon = result == GuessResult.correct;
    return _lastResult = result;
  }

  void restart() {
    _secret = guessMin + _random.nextInt(guessMax - guessMin + 1);
    _guesses.clear();
    _lastResultWon = false;
    clear();
  }
}
