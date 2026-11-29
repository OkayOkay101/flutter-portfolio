import 'dart:math';

import 'package:flutter_portfolio/features/games/puzzle_logic.dart';
import 'package:flutter_test/flutter_test.dart';

/// Every board that real moves can reach from the solved one. This does not use
/// any parity rule, so it checks [isSolvable] independently.
Set<String> reachable(int side) {
  final start = solvedBoard(side);
  final seen = {start.join(',')};
  final todo = [start];
  while (todo.isNotEmpty) {
    final board = todo.removeLast();
    for (var i = 0; i < board.length; i++) {
      final next = [...board];
      if (moveTile(next, i, side: side) && seen.add(next.join(','))) {
        todo.add(next);
      }
    }
  }
  return seen;
}

Iterable<List<int>> permutations(List<int> items) sync* {
  if (items.length <= 1) {
    yield [...items];
    return;
  }
  for (var i = 0; i < items.length; i++) {
    final rest = [...items]..removeAt(i);
    for (final tail in permutations(rest)) {
      yield [items[i], ...tail];
    }
  }
}

List<int> board(String text) => text.split(' ').map(int.parse).toList();

void main() {
  const solved = '0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15';

  group('moveTile', () {
    test('slides a neighbour of the gap into it', () {
      final tiles = board(solved);
      expect(moveTile(tiles, 14), isTrue);
      expect(tiles, board('0 1 2 3 4 5 6 7 8 9 10 11 12 13 15 14'));
      expect(moveTile(tiles, 10), isTrue);
      expect(tiles, board('0 1 2 3 4 5 6 7 8 9 15 11 12 13 10 14'));
    });

    test('refuses far tiles, diagonals, the gap and bad indexes', () {
      final tiles = board(solved);
      for (final index in [0, 13, 10, 15, -1, 16]) {
        expect(moveTile(tiles, index), isFalse, reason: '$index');
      }
      expect(tiles, board(solved));
    });

    test('does not wrap from the end of one row to the next', () {
      final tiles = board('0 1 2 3 15 5 6 7 8 9 10 11 12 13 14 4');
      expect(moveTile(tiles, 3), isFalse);
    });
  });

  group('isSolvable', () {
    for (final side in [2, 3]) {
      test('matches what real moves can reach on a $side x $side board', () {
        final possible = reachable(side);
        var checked = 0;
        for (final tiles in permutations(solvedBoard(side))) {
          expect(
            isSolvable(tiles, side: side),
            possible.contains(tiles.join(',')),
            reason: '$tiles',
          );
          checked++;
        }
        expect(possible.length, checked ~/ 2);
      });
    }

    test('knows the classic 14-15 swap cannot be solved', () {
      expect(isSolvable(board(solved)), isTrue);
      expect(
        isSolvable(board('0 1 2 3 4 5 6 7 8 9 10 11 12 14 13 15')),
        isFalse,
      );
    });
  });

  group('generatePuzzle', () {
    test('is always a solvable, unsolved arrangement of all 16 tiles', () {
      final random = Random(7);
      for (var i = 0; i < 2000; i++) {
        final tiles = generatePuzzle(random);
        expect([...tiles]..sort(), solvedBoard(4));
        expect(isSolvable(tiles), isTrue, reason: '$tiles');
        expect(isPuzzleSolved(tiles), isFalse);
      }
    });

    test('never hands out a finished board, even on a tiny puzzle', () {
      final random = Random(3);
      for (var i = 0; i < 500; i++) {
        final tiles = generatePuzzle(random, side: 2);
        expect(isSolvable(tiles, side: 2), isTrue);
        expect(isPuzzleSolved(tiles), isFalse);
      }
    });
  });

  test('isPuzzleSolved is true only for the finished board', () {
    expect(isPuzzleSolved(board(solved)), isTrue);
    expect(
      isPuzzleSolved(board('0 1 2 3 4 5 6 7 8 9 10 11 12 13 15 14')),
      isFalse,
    );
  });

  test('manhattanDistance adds up how far each tile is from home', () {
    expect(manhattanDistance(board(solved)), 0);
    expect(
      manhattanDistance(board('0 1 2 3 4 5 6 7 8 9 10 11 12 13 15 14')),
      1,
    );
    // Tiles 0 and 15 swapped: tile 0 is 3 rows and 3 columns from home.
    expect(
      manhattanDistance(board('15 1 2 3 4 5 6 7 8 9 10 11 12 13 14 0')),
      6,
    );
  });
}
