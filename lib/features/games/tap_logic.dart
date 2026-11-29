import 'dart:math';

const tapGameSeconds = 30;

/// A timed tapping round. [tick] is called once per second.
class TapGame {
  TapGame({Random? random}) : _random = random ?? Random() {
    restart();
  }

  final Random _random;

  int get score => _score;
  int _score = 0;

  int get timeLeft => _timeLeft;
  int _timeLeft = tapGameSeconds;

  bool get isOver => _timeLeft == 0;

  /// Where the button sits, as a share (0 to 1) of the room it can move in, so
  /// it stays on screen at every screen size.
  double get buttonX => _buttonX;
  double _buttonX = 0;
  double get buttonY => _buttonY;
  double _buttonY = 0;

  void tap() {
    if (!isOver) _score++;
  }

  void tick() {
    if (isOver) return;
    _timeLeft--;
    if (!isOver) _moveButton();
  }

  void restart() {
    _score = 0;
    _timeLeft = tapGameSeconds;
    _moveButton();
  }

  void _moveButton() {
    _buttonX = _random.nextDouble();
    _buttonY = _random.nextDouble();
  }
}
