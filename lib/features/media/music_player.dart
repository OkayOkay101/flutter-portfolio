import 'audioplayers_music_player.dart';

/// Plays one bundled sound. Widget tests use a silent fake.
abstract interface class MusicPlayer {
  /// Prepares [asset], a path below `assets/`, and returns its length.
  Future<Duration> load(String asset);

  /// Plays from the current position.
  Future<void> play();
  Future<void> pause();

  /// Stops and goes back to the start.
  Future<void> stop();

  Stream<Duration> get positions;

  /// An event each time the sound plays to its end.
  Stream<void> get completions;

  Future<void> dispose();
}

/// Makes the player for a page. Widget tests replace it.
MusicPlayer Function() createMusicPlayer = AudioplayersMusicPlayer.new;
