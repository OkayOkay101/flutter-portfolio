import 'package:material_ui/material_ui.dart';

import '../../app/l10n_ext.dart';
import 'guess_logic.dart';

class GuessStartView extends StatelessWidget {
  const GuessStartView({required this.onStart, super.key});

  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    return Column(
      children: [
        Text(
          l10n.guessWelcome,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: scheme.primary,
          ),
        ),
        const SizedBox(height: 20),
        Text(
          l10n.guessIntro(guessMin, guessMax, guessAttemptLimit),
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 18, color: scheme.onSurfaceVariant),
        ),
        const SizedBox(height: 40),
        FilledButton(onPressed: onStart, child: Text(l10n.guessStart)),
      ],
    );
  }
}

class GuessPlayView extends StatelessWidget {
  const GuessPlayView({
    required this.game,
    required this.needNumber,
    required this.onDigit,
    required this.onClear,
    required this.onSubmit,
    super.key,
  });

  final GuessGame game;
  final bool needNumber;
  final ValueChanged<int> onDigit;
  final VoidCallback onClear;
  final VoidCallback onSubmit;

  Widget _key(String name, String label, VoidCallback onPressed) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: SizedBox(
          height: 52,
          child: FilledButton.tonal(
            key: ValueKey('guess-key-$name'),
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 4),
            ),
            onPressed: onPressed,
            child: FittedBox(fit: BoxFit.scaleDown, child: Text(label)),
          ),
        ),
      ),
    );
  }

  Widget _digit(int digit) => _key('$digit', '$digit', () => onDigit(digit));

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final hint = needNumber
        ? l10n.guessNeedNumber
        : switch (game.lastResult) {
            GuessResult.tooLow => l10n.guessTooLow,
            GuessResult.tooHigh => l10n.guessTooHigh,
            _ => null,
          };
    return Column(
      children: [
        Text(l10n.guessPrompt(guessMin, guessMax), textAlign: TextAlign.center),
        const SizedBox(height: 12),
        Text(l10n.guessAttemptsOf(game.attempts, guessAttemptLimit)),
        const SizedBox(height: 12),
        Text(l10n.guessCurrent(game.entry?.toString() ?? '-')),
        if (hint != null) ...[
          const SizedBox(height: 12),
          Text(
            hint,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Theme.of(context).colorScheme.error,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
        const SizedBox(height: 12),
        Text(
          l10n.guessHistory(game.guesses.join(', ')),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 12),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 300),
          child: Column(
            children: [
              for (final first in [1, 4, 7])
                Row(
                  children: [for (var d = first; d < first + 3; d++) _digit(d)],
                ),
              Row(
                children: [
                  _digit(0),
                  _key('clear', l10n.guessClear, onClear),
                  _key('submit', l10n.guessSubmit, onSubmit),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class GuessVictoryView extends StatelessWidget {
  const GuessVictoryView({
    required this.game,
    required this.onBackToStart,
    super.key,
  });

  final GuessGame game;
  final VoidCallback onBackToStart;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      children: [
        Text(l10n.guessVictoryMessage, textAlign: TextAlign.center),
        const SizedBox(height: 20),
        Text(l10n.guessVictoryAttempts(game.attempts)),
        const SizedBox(height: 20),
        Text(
          l10n.guessVictoryGuesses(game.guesses.join(', ')),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 20),
        FilledButton(
          onPressed: onBackToStart,
          child: Text(l10n.guessBackToStart),
        ),
      ],
    );
  }
}

class GuessOverView extends StatelessWidget {
  const GuessOverView({
    required this.secret,
    required this.onRestart,
    required this.onBackToStart,
    super.key,
  });

  final int secret;
  final VoidCallback onRestart;
  final VoidCallback onBackToStart;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      children: [
        Text(l10n.guessOverMessage, textAlign: TextAlign.center),
        const SizedBox(height: 12),
        Text(l10n.guessReveal(secret), textAlign: TextAlign.center),
        const SizedBox(height: 20),
        FilledButton(onPressed: onRestart, child: Text(l10n.guessRestart)),
        const SizedBox(height: 8),
        OutlinedButton(
          onPressed: onBackToStart,
          child: Text(l10n.guessBackToStart),
        ),
      ],
    );
  }
}
