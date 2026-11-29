/// Sliding puzzle rules. A board is a list of tile numbers, row by row. Tile
/// `side * side - 1` is the gap, and tile `i` belongs at index `i`.
library;

import 'dart:math';

const puzzleSide = 4;

List<int> solvedBoard(int side) => List.generate(side * side, (i) => i);

bool isPuzzleSolved(List<int> tiles) {
  for (var i = 0; i < tiles.length; i++) {
    if (tiles[i] != i) return false;
  }
  return true;
}

/// Slides the tile at [index] into the gap if they are neighbours. Returns
/// whether the board changed.
bool moveTile(List<int> tiles, int index, {int side = puzzleSide}) {
  if (index < 0 || index >= tiles.length) return false;
  final gap = tiles.length - 1;
  final empty = tiles.indexOf(gap);
  final rows = (index ~/ side - empty ~/ side).abs();
  final columns = (index % side - empty % side).abs();
  if (rows + columns != 1) return false;
  tiles[empty] = tiles[index];
  tiles[index] = gap;
  return true;
}

/// Half of all arrangements can never be finished. The test is the parity of
/// the inversions, plus the gap's distance from the bottom row when [side] is
/// even.
bool isSolvable(List<int> tiles, {int side = puzzleSide}) {
  final gap = tiles.length - 1;
  var inversions = 0;
  for (var i = 0; i < tiles.length; i++) {
    if (tiles[i] == gap) continue;
    for (var j = i + 1; j < tiles.length; j++) {
      if (tiles[j] != gap && tiles[i] > tiles[j]) inversions++;
    }
  }
  if (side.isOdd) return inversions.isEven;
  final rowsFromBottom = side - 1 - tiles.indexOf(gap) ~/ side;
  return (inversions + rowsFromBottom).isEven;
}

/// A random board that can be finished and is not finished already.
List<int> generatePuzzle(Random random, {int side = puzzleSide}) {
  final tiles = solvedBoard(side);
  final gap = tiles.length - 1;
  do {
    tiles.shuffle(random);
    if (!isSolvable(tiles, side: side)) {
      // Swapping any two numbered tiles changes the parity.
      final first = tiles.indexWhere((t) => t != gap);
      final second = tiles.indexWhere((t) => t != gap, first + 1);
      final swap = tiles[first];
      tiles[first] = tiles[second];
      tiles[second] = swap;
    }
  } while (isPuzzleSolved(tiles));
  return tiles;
}

/// The sum of each tile's grid distance from home. No solution can be shorter.
int manhattanDistance(List<int> tiles, {int side = puzzleSide}) {
  var total = 0;
  for (var i = 0; i < tiles.length; i++) {
    final tile = tiles[i];
    if (tile == tiles.length - 1) continue;
    total += (tile ~/ side - i ~/ side).abs() + (tile % side - i % side).abs();
  }
  return total;
}
