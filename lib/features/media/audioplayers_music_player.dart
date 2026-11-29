import 'package:audioplayers/audioplayers.dart';

import 'music_player.dart';

/// [MusicPlayer] on top of the audioplayers plugin.
class AudioplayersMusicPlayer implements MusicPlayer {
  final AudioPlayer _player = AudioPlayer();

  @override
  Future<Duration> load(String asset) async {
    // The Android player does not prepare the source it already has a second
    // time, so a retry after a native error has to release it first.
    await _player.release();
    // The default release mode drops the sound when it ends or is stopped.
    await _player.setReleaseMode(ReleaseMode.stop);
    await _player.setSource(AssetSource(asset));
    return await _player.getDuration() ?? Duration.zero;
  }

  @override
  Future<void> play() => _player.resume();

  @override
  Future<void> pause() => _player.pause();

  @override
  Future<void> stop() => _player.stop();

  @override
  Stream<Duration> get positions => _player.onPositionChanged;

  @override
  Stream<void> get completions => _player.onPlayerComplete;

  @override
  Future<void> dispose() => _player.dispose();
}
