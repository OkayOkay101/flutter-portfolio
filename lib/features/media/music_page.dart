import 'package:material_ui/material_ui.dart';

import '../../app/l10n_ext.dart';
import '../../app/widgets.dart';
import 'music_controller.dart';
import 'music_player.dart';

String _clock(Duration time) =>
    '${time.inMinutes}:${(time.inSeconds % 60).toString().padLeft(2, '0')}';

class MusicPage extends StatefulWidget {
  const MusicPage({super.key});

  @override
  State<MusicPage> createState() => _MusicPageState();
}

class _MusicPageState extends State<MusicPage> {
  late final MusicController _controller = MusicController(createMusicPlayer());
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _controller.load();
    // There are no notification controls, so a hidden app should be silent.
    _lifecycle = AppLifecycleListener(onHide: _controller.pause);
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.musicTitle)),
      body: ListenableBuilder(
        listenable: _controller,
        builder: (context, _) {
          final status = _controller.status;
          if (status == MusicStatus.failed) {
            return ErrorRetry(
              message: l10n.musicError,
              onRetry: _controller.load,
            );
          }
          final playing = status == MusicStatus.playing;
          final ready = status != MusicStatus.loading;
          final total = _controller.duration.inMilliseconds;
          return Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  Icon(
                    Icons.music_note,
                    size: 96,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  Text(l10n.musicTrack, textAlign: TextAlign.center),
                  const SizedBox(height: 24),
                  LinearProgressIndicator(
                    value: total == 0
                        ? 0
                        : (_controller.position.inMilliseconds / total).clamp(
                            0.0,
                            1.0,
                          ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.musicTime(
                      _clock(_controller.position),
                      _clock(_controller.duration),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        iconSize: 96,
                        icon: Icon(playing ? Icons.pause : Icons.play_arrow),
                        tooltip: playing ? l10n.musicPause : l10n.musicPlay,
                        onPressed: ready ? _controller.toggle : null,
                      ),
                      IconButton(
                        iconSize: 56,
                        icon: const Icon(Icons.stop),
                        tooltip: l10n.musicStop,
                        onPressed: playing || status == MusicStatus.paused
                            ? _controller.stop
                            : null,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(switch (status) {
                    MusicStatus.loading => l10n.musicLoading,
                    MusicStatus.playing => l10n.musicPlaying,
                    MusicStatus.paused => l10n.musicPaused,
                    MusicStatus.stopped ||
                    MusicStatus.failed => l10n.musicStopped,
                  }, style: Theme.of(context).textTheme.headlineSmall),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
