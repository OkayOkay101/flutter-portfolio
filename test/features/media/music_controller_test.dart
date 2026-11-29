import 'dart:async';

import 'package:flutter_portfolio/features/media/music_controller.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/test_overrides.dart';

void main() {
  late FakeMusicPlayer player;
  late MusicController controller;
  var disposed = false;

  setUp(() {
    player = FakeMusicPlayer();
    controller = MusicController(player);
    disposed = false;
  });

  tearDown(() {
    if (!disposed) controller.dispose();
  });

  Future<void> dispose() {
    disposed = true;
    controller.dispose();
    return controller.closed;
  }

  /// Lets stream events and queued commands run.
  Future<void> settle() => Future<void>.delayed(Duration.zero);

  test('loading prepares the bundled melody and stays quiet', () async {
    expect(controller.status, MusicStatus.loading);
    await controller.load();
    expect(controller.status, MusicStatus.stopped);
    expect(controller.duration, player.length);
    expect(controller.position, Duration.zero);
    expect(player.calls, ['load audio/melody.wav']);
  });

  test('toggle plays, pauses and resumes', () async {
    await controller.load();
    await controller.toggle();
    expect(controller.status, MusicStatus.playing);
    await controller.toggle();
    expect(controller.status, MusicStatus.paused);
    await controller.toggle();
    expect(controller.status, MusicStatus.playing);
    expect(player.calls.skip(1), ['play', 'pause', 'play']);
  });

  test('toggle does nothing before loading has finished', () async {
    player.gate = Completer<void>();
    final loading = controller.load();
    final early = controller.toggle();
    player.gate!.complete();
    await loading;
    await early;
    expect(controller.status, MusicStatus.stopped);
    expect(player.calls, ['load audio/melody.wav']);
  });

  test('two quick taps run one after the other', () async {
    await controller.load();
    player.gate = Completer<void>();
    final first = controller.toggle();
    final second = controller.toggle();
    await settle();
    expect(player.calls.skip(1), ['play']);
    player.gate!.complete();
    await Future.wait([first, second]);
    expect(player.calls.skip(1), ['play', 'pause']);
    expect(controller.status, MusicStatus.paused);
  });

  test('position follows the player', () async {
    await controller.load();
    await controller.toggle();
    player.positionEvents.add(const Duration(seconds: 2));
    await settle();
    expect(controller.position, const Duration(seconds: 2));
  });

  test('stop goes back to the start and ignores late positions', () async {
    await controller.load();
    await controller.toggle();
    player.positionEvents.add(const Duration(seconds: 2));
    await settle();
    await controller.stop();
    player.positionEvents.add(const Duration(seconds: 3));
    await settle();
    expect(controller.status, MusicStatus.stopped);
    expect(controller.position, Duration.zero);
    expect(player.calls.last, 'stop');
  });

  test('pause only acts while playing', () async {
    await controller.load();
    await controller.pause();
    expect(controller.status, MusicStatus.stopped);
    expect(player.calls, hasLength(1));
  });

  test('the end of the melody rewinds so it can be played again', () async {
    await controller.load();
    await controller.toggle();
    player.positionEvents.add(const Duration(seconds: 7));
    player.completionEvents.add(null);
    await settle();
    expect(controller.status, MusicStatus.stopped);
    expect(controller.position, Duration.zero);
    await controller.toggle();
    expect(controller.status, MusicStatus.playing);
  });

  test('a failed load can be retried', () async {
    player.broken = true;
    await controller.load();
    expect(controller.status, MusicStatus.failed);
    player.broken = false;
    await controller.load();
    expect(controller.status, MusicStatus.stopped);
  });

  test('a failed command or playback error is reported, not thrown', () async {
    await controller.load();
    player.broken = true;
    await controller.toggle();
    expect(controller.status, MusicStatus.failed);

    player.broken = false;
    await controller.load();
    await controller.toggle();
    player.completionEvents.addError(Exception('decoder died'));
    await settle();
    expect(controller.status, MusicStatus.failed);
  });

  test('dispose stops the sound and releases the player', () async {
    await controller.load();
    await controller.toggle();
    await dispose();
    expect(player.calls.skip(2), ['stop', 'dispose']);
    expect(player.playing, isFalse);
    expect(player.positionEvents.hasListener, isFalse);
    expect(player.completionEvents.hasListener, isFalse);
  });

  test('dispose while a command is pending still ends in silence', () async {
    await controller.load();
    player.gate = Completer<void>();
    var notified = 0;
    controller.addListener(() => notified++);
    final starting = controller.toggle();
    await settle();
    final closing = dispose();
    player.gate!.complete();
    await starting;
    await closing;
    expect(player.calls.skip(1), ['play', 'stop', 'dispose']);
    expect(player.playing, isFalse);
    expect(notified, 0);
  });

  test('the player is released even if stopping it fails', () async {
    await controller.load();
    player.broken = true;
    await dispose();
    expect(player.calls.last, 'dispose');
  });

  test('commands after dispose do nothing', () async {
    await controller.load();
    await dispose();
    final calls = player.calls.length;
    await controller.toggle();
    await controller.stop();
    await controller.load();
    expect(player.calls, hasLength(calls));
  });
}
