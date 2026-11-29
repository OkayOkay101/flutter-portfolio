import 'package:flame/game.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/l10n_ext.dart';
import 'bullethell_game.dart';

/// The start screen and the game share this page. Back leaves the game for the
/// start screen first, which also stops the game loop.
class BulletHellPage extends StatefulWidget {
  const BulletHellPage({super.key});

  @override
  State<BulletHellPage> createState() => _BulletHellPageState();
}

class _BulletHellPageState extends State<BulletHellPage> {
  /// Null on the start screen.
  BulletHellGame? _game;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final game = _game;
    return PopScope(
      canPop: game == null,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) setState(() => _game = null);
      },
      child: Scaffold(
        appBar: AppBar(title: Text(l10n.bullethellTitle)),
        body: game == null ? _startScreen() : _gameScreen(game),
      ),
    );
  }

  Widget _startScreen() {
    return ColoredBox(
      color: Colors.black,
      child: Center(
        child: FilledButton(
          style: FilledButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
          ),
          onPressed: () => setState(() => _game = BulletHellGame()),
          child: Text(
            context.l10n.bullethellStart,
            style: const TextStyle(fontSize: 24),
          ),
        ),
      ),
    );
  }

  Widget _gameScreen(BulletHellGame game) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8),
          child: ValueListenableBuilder(
            valueListenable: game.health,
            builder: (context, health, _) => Text(
              context.l10n.bullethellStatus(health),
              textAlign: TextAlign.center,
            ),
          ),
        ),
        Expanded(
          child: ClipRect(
            child: GameWidget<BulletHellGame>(
              game: game,
              overlayBuilderMap: {
                BulletHellGame.gameOverOverlay: (context, game) =>
                    _GameOver(onRestart: game.restart),
              },
            ),
          ),
        ),
      ],
    );
  }
}

class _GameOver extends StatelessWidget {
  const _GameOver({required this.onRestart});

  final VoidCallback onRestart;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            l10n.bullethellGameOver,
            style: const TextStyle(fontSize: 32, color: Colors.white),
          ),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: onRestart,
            child: Text(l10n.bullethellRestart),
          ),
        ],
      ),
    );
  }
}
