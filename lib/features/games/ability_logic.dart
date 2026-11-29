/// A skill that needs [cooldown] seconds to recharge after each use.
class Ability {
  Ability({required this.cooldown});

  final double cooldown;

  double get remaining => _remaining;
  double _remaining = 0;

  /// Uses the ability if it is ready. Returns whether it was used.
  bool use() {
    if (_remaining > 0) return false;
    _remaining = cooldown;
    return true;
  }

  void update(double dt) {
    _remaining = (_remaining - dt).clamp(0, cooldown);
  }
}
