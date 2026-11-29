import 'package:flame/game.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/l10n_ext.dart';
import 'ability_game.dart';

class FlamePage extends StatefulWidget {
  const FlamePage({super.key});

  @override
  State<FlamePage> createState() => _FlamePageState();
}

class _FlamePageState extends State<FlamePage> {
  /// The [GameWidget] stops the game loop when this page goes away.
  final _game = AbilityGame();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.flameTitle)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              children: [
                Text(
                  l10n.flameInstructions(AbilityGame.cooldownSeconds),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 4),
                ValueListenableBuilder(
                  valueListenable: _game.lastCast,
                  builder: (context, cast, _) => Text(
                    switch (cast) {
                      null => l10n.flameReady,
                      (used: true, :final x, :final y) => l10n.flameUsed(x, y),
                      _ => l10n.flameCooldown,
                    },
                    key: const ValueKey('flame-status'),
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ClipRect(child: GameWidget<AbilityGame>(game: _game)),
          ),
        ],
      ),
    );
  }
}
