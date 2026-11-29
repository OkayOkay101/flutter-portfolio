import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../../app/l10n_ext.dart';
import 'guess_logic.dart';
import 'guess_views.dart';

/// The start, game, victory and game over screens live in this one page, so no
/// route is pushed. Back goes to the start screen first, then leaves.
class GuessPage extends StatefulWidget {
  const GuessPage({this.random, super.key});

  final Random? random;

  @override
  State<GuessPage> createState() => _GuessPageState();
}

class _GuessPageState extends State<GuessPage> {
  /// Null on the start screen.
  GuessGame? _game;

  /// Set when Submit was pressed with nothing typed.
  bool _needNumber = false;

  void _startGame() => setState(() {
    _needNumber = false;
    _game = GuessGame(random: widget.random);
  });

  void _restartGame() => setState(() {
    _needNumber = false;
    _game?.restart();
  });

  void _backToStart() => setState(() => _game = null);

  void _typeDigit(int digit) => setState(() {
    _needNumber = false;
    _game?.typeDigit(digit);
  });

  void _clear() => setState(() {
    _needNumber = false;
    _game?.clear();
  });

  void _submit() => setState(() {
    _needNumber = _game?.entry == null;
    _game?.submit();
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final game = _game;
    final (String title, Widget body) = game == null
        ? (l10n.guessTitle, GuessStartView(onStart: _startGame))
        : switch (game.status) {
            GuessStatus.playing => (
              l10n.guessGameTitle,
              GuessPlayView(
                game: game,
                needNumber: _needNumber,
                onDigit: _typeDigit,
                onClear: _clear,
                onSubmit: _submit,
              ),
            ),
            GuessStatus.won => (
              l10n.guessVictoryTitle,
              GuessVictoryView(game: game, onBackToStart: _backToStart),
            ),
            GuessStatus.lost => (
              l10n.guessOverTitle,
              GuessOverView(
                secret: game.secret,
                onRestart: _restartGame,
                onBackToStart: _backToStart,
              ),
            ),
          };
    return PopScope(
      canPop: game == null,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _backToStart();
      },
      child: Scaffold(
        appBar: AppBar(centerTitle: true, title: Text(title)),
        body: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: body,
          ),
        ),
      ),
    );
  }
}
