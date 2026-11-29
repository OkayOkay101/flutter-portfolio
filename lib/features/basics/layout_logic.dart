/// How many boxes fit side by side in [width] logical pixels.
int columnsForWidth(double width) {
  if (width <= 500) return 2;
  return width < 700 ? 3 : 5;
}

/// The box numbers in each row of the grid with [columns] columns.
List<List<int>> gridRows(int columns) {
  final count = columns == 5 ? 10 : 6;
  return [
    for (var first = 1; first <= count; first += columns)
      [for (var n = first; n < first + columns; n++) n],
  ];
}
