import 'dart:async';

import 'package:flutter/foundation.dart';

import 'music_player.dart';

/// Made by `tool/generate_melody.dart`. The path is below `assets/`.
const String melodyAsset = 'audio/melody.wav';

enum MusicStatus { loading, stopped, playing, paused, failed }

/// What the music page shows and does. It owns its player.
class MusicController extends ChangeNotifier {
  MusicController(this._player) {
    _subscriptions = [
      _player.positions.listen(_onPosition, onError: _onError),
      _player.completions.listen((_) => _onCompleted(), onError: _onError),
    ];
  }

  final MusicPlayer _player;
  late final List<StreamSubscription<Object?>> _subscriptions;

  MusicStatus _status = MusicStatus.loading;
  Duration _position = Duration.zero;
  Duration _duration = Duration.zero;
  Future<void> _queue = Future.value();
  bool _disposed = false;

  MusicStatus get status => _status;
  Duration get position => _position;
  Duration get duration => _duration;

  /// Completes when all commands so far, including the clean-up that [dispose]
  /// starts, have finished.
  Future<void> get closed => _queue;

  /// Prepares the melody. Call again to retry after a failure.
  Future<void> load() {
    _change(MusicStatus.loading, position: Duration.zero);
    return _enqueue(() async {
      _duration = await _player.load(melodyAsset);
      _change(MusicStatus.stopped);
    });
  }

  /// Plays, or pauses if already playing.
  Future<void> toggle() {
    // A tap that arrives while loading is dropped, not saved up.
    if (_status == MusicStatus.loading) return Future.value();
    return _enqueue(() async {
      switch (_status) {
        case MusicStatus.playing:
          await _player.pause();
          _change(MusicStatus.paused);
        case MusicStatus.stopped || MusicStatus.paused:
          await _player.play();
          _change(MusicStatus.playing);
        case MusicStatus.loading || MusicStatus.failed:
          break;
      }
    });
  }

  Future<void> pause() => _enqueue(() async {
    if (_status != MusicStatus.playing) return;
    await _player.pause();
    _change(MusicStatus.paused);
  });

  Future<void> stop() => _enqueue(() async {
    if (_status != MusicStatus.playing && _status != MusicStatus.paused) return;
    await _player.stop();
    _change(MusicStatus.stopped, position: Duration.zero);
  });

  /// Runs commands one at a time, so that quick taps cannot overtake each
  /// other. Nothing new starts after [dispose].
  Future<void> _enqueue(Future<void> Function() command) =>
      _queue = _queue.then((_) async {
        if (_disposed) return;
        try {
          await command();
        } catch (error) {
          _onError(error);
        }
      });

  void _onPosition(Duration position) {
    if (_status == MusicStatus.playing || _status == MusicStatus.paused) {
      _change(_status, position: position);
    }
  }

  void _onCompleted() {
    _enqueue(() async {
      if (_status != MusicStatus.playing) return;
      await _player.stop();
      _change(MusicStatus.stopped, position: Duration.zero);
    });
  }

  void _onError(Object error) {
    debugPrint('Audio error: $error');
    _change(MusicStatus.failed, position: Duration.zero);
  }

  void _change(MusicStatus status, {Duration? position}) {
    if (_disposed) return;
    _status = status;
    _position = position ?? _position;
    notifyListeners();
  }

  /// Silences and releases the player, after any command still running.
  @override
  void dispose() {
    if (_disposed) return;
    _disposed = true;
    for (final subscription in _subscriptions) {
      subscription.cancel();
    }
    _queue = _queue.then((_) async {
      for (final step in [_player.stop, _player.dispose]) {
        try {
          await step();
        } catch (error) {
          debugPrint('Audio error while closing: $error');
        }
      }
    });
    super.dispose();
  }
}
