import 'package:flutter_portfolio/features/games/ability_logic.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('is ready at first and then cools down for its full time', () {
    final ability = Ability(cooldown: 2);
    expect(ability.use(), isTrue);
    expect(ability.use(), isFalse);

    ability.update(1.5);
    expect(ability.use(), isFalse);
    expect(ability.remaining, closeTo(0.5, 1e-9));

    ability.update(0.5);
    expect(ability.use(), isTrue);
    expect(ability.remaining, 2);
  });

  test('the remaining time never goes below zero', () {
    final ability = Ability(cooldown: 2)..use();
    ability.update(10);
    expect(ability.remaining, 0);
    ability.update(1);
    expect(ability.remaining, 0);
  });
}
