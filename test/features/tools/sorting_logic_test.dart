import 'dart:math';

import 'package:flutter_portfolio/features/tools/sorting_logic.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('offers the six original algorithms', () {
    expect(SortAlgorithm.values.map((a) => a.name), [
      'insertion',
      'selection',
      'bubble',
      'merge',
      'quick',
      'heap',
    ]);
  });

  final random = Random(7);
  final inputs = <List<int>>[
    [],
    [4],
    [2, 1],
    [1, 2, 3, 4, 5],
    [5, 4, 3, 2, 1],
    [3, 3, 3],
    [9, 1, 9, 0, 1, 99, 0],
    for (var i = 0; i < 50; i++) List.generate(10, (_) => random.nextInt(100)),
  ];

  for (final algorithm in SortAlgorithm.values) {
    group(algorithm.name, () {
      test('ends sorted, as a permutation of the input', () {
        for (final input in inputs) {
          final steps = sortSteps(algorithm, input);
          expect(steps.last.values, [...input]..sort(), reason: '$input');
        }
      });

      test('does not change the input list', () {
        final input = [5, 2, 8, 1];
        sortSteps(algorithm, input);
        expect(input, [5, 2, 8, 1]);
      });

      test('frames are independent, in range and end without highlights', () {
        final steps = sortSteps(algorithm, [5, 2, 8, 1, 9, 3]);
        expect(steps.length, greaterThan(2));
        expect(steps.first.values, isNot(steps.last.values));
        for (final step in steps) {
          expect(step.values, hasLength(6));
          for (final index in [step.active, step.swapping]) {
            if (index != null) expect(index, inInclusiveRange(0, 5));
          }
        }
        expect(steps.last.active, isNull);
        expect(steps.last.swapping, isNull);
      });
    });
  }
}
