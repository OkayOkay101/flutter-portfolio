import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../../app/l10n_ext.dart';
import 'puzzle_logic.dart';

class PuzzlePage extends StatefulWidget {
  const PuzzlePage({this.random, super.key});

  final Random? random;

  @override
  State<PuzzlePage> createState() => _PuzzlePageState();
}

class _PuzzlePageState extends State<PuzzlePage> {
  late final Random _random = widget.random ?? Random();
  late List<int> _tiles = generatePuzzle(_random);
  bool _showHint = false;

  Widget _tile(int index) {
    final tile = _tiles[index];
    final isGap = tile == _tiles.length - 1;
    final color = isGap
        ? Theme.of(context).colorScheme.surface
        : _showHint && tile != index
        ? Colors.redAccent
        : Colors.blueAccent;
    return Padding(
      key: ValueKey('puzzle-tile-$index'),
      padding: const EdgeInsets.all(2),
      child: Material(
        color: color,
        child: InkWell(
          onTap: () => setState(() => moveTile(_tiles, index)),
          child: Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                isGap ? '' : '${tile + 1}',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.puzzleTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.shuffle),
            tooltip: l10n.puzzleShuffle,
            onPressed: () => setState(() => _tiles = generatePuzzle(_random)),
          ),
          IconButton(
            icon: const Icon(Icons.help_outline),
            tooltip: l10n.puzzleHint,
            isSelected: _showHint,
            onPressed: () => setState(() => _showHint = !_showHint),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            // The board stays square in portrait and landscape.
            child: Center(
              child: AspectRatio(
                aspectRatio: 1,
                child: Column(
                  children: [
                    for (var row = 0; row < puzzleSide; row++)
                      Expanded(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            for (var column = 0; column < puzzleSide; column++)
                              Expanded(child: _tile(row * puzzleSide + column)),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text(
                  l10n.puzzleMinMoves(manhattanDistance(_tiles)),
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 20),
                ),
                if (isPuzzleSolved(_tiles))
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      l10n.puzzleSolved,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 20, color: Colors.green),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
