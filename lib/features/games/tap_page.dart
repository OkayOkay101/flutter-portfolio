import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../app/l10n_ext.dart';
import 'tap_logic.dart';

class TapPage extends StatefulWidget {
  const TapPage({super.key});

  @override
  State<TapPage> createState() => _TapPageState();
}

class _TapPageState extends State<TapPage> {
  static const _buttonSize = 100.0;

  final _game = TapGame();
  Timer? _timer;
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _startTimer();
    // The round must not run out while the player is in another app.
    _lifecycle = AppLifecycleListener(
      onHide: () => _timer?.cancel(),
      onShow: () {
        if (!_game.isOver) _startTimer();
      },
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    _timer?.cancel();
    super.dispose();
  }

  /// One timer drives both the countdown and the jumping button.
  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(_game.tick);
      if (_game.isOver) timer.cancel();
    });
  }

  void _restart() {
    setState(_game.restart);
    _startTimer();
  }

  Widget _button() {
    return GestureDetector(
      key: const ValueKey('tap-button'),
      onTap: () => setState(_game.tap),
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.blue,
          shape: BoxShape.circle,
        ),
        alignment: Alignment.center,
        padding: const EdgeInsets.all(8),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            context.l10n.tapButton,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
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
      appBar: AppBar(title: Text(l10n.tapTitle)),
      body: Column(
        children: [
          const SizedBox(height: 16),
          if (!_game.isOver)
            Text(
              l10n.tapTimeLeft(_game.timeLeft),
              style: const TextStyle(fontSize: 24),
            ),
          const SizedBox(height: 8),
          Text(
            l10n.tapScore(_game.score),
            style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
          ),
          Expanded(
            child: LayoutBuilder(
              key: const ValueKey('tap-area'),
              builder: (context, area) {
                final size = _buttonSize.clamp(0.0, area.biggest.shortestSide);
                return Stack(
                  children: [
                    AnimatedPositioned(
                      duration: const Duration(milliseconds: 500),
                      left: _game.buttonX * (area.maxWidth - size),
                      top: _game.buttonY * (area.maxHeight - size),
                      width: size,
                      height: size,
                      child: _button(),
                    ),
                  ],
                );
              },
            ),
          ),
          if (_game.isOver)
            Padding(
              padding: const EdgeInsets.all(8),
              child: Wrap(
                alignment: WrapAlignment.center,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 16,
                children: [
                  Text(
                    l10n.tapGameOver,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  FilledButton(
                    onPressed: _restart,
                    child: Text(l10n.tapRestart),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
