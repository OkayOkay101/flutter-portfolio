import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/services.dart';
import 'package:flutter_portfolio/features/media/audioplayers_music_player.dart';
import 'package:flutter_test/flutter_test.dart';

/// Skips copying the asset to a temporary folder.
class _FakeAudioCache extends AudioCache {
  @override
  Future<String> loadPath(String fileName) async => '/cache/$fileName';
}

/// The part of the Android player that matters here. Setting the source it
/// already has only reports "prepared" again; it does not prepare. After a
/// native error it therefore stays unprepared until it is released.
class _FakeAndroidPlayer {
  _FakeAndroidPlayer(this._messenger);

  final TestDefaultBinaryMessenger _messenger;

  String? source;
  bool prepared = false;
  MockStreamHandlerEventSink? _events;

  Future<Object?> handle(MethodCall call) async {
    final arguments = call.arguments as Map<Object?, Object?>;
    switch (call.method) {
      case 'create':
        _messenger.setMockStreamHandler(
          EventChannel('xyz.luan/audioplayers/events/${arguments['playerId']}'),
          MockStreamHandler.inline(onListen: (_, events) => _events = events),
        );
      case 'setSourceUrl':
        final url = arguments['url'] as String;
        if (url != source) {
          source = url;
          prepared = true;
        }
        _events!.success({'event': 'audio.onPrepared', 'value': true});
      case 'release':
        source = null;
        prepared = false;
      case 'getDuration':
        return prepared ? 8000 : null;
      case 'getCurrentPosition':
        return prepared ? 0 : null;
    }
    return null;
  }
}

void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();
  final messenger = binding.defaultBinaryMessenger;
  const players = MethodChannel('xyz.luan/audioplayers');
  const global = MethodChannel('xyz.luan/audioplayers.global');
  const globalEvents = EventChannel('xyz.luan/audioplayers.global/events');

  late _FakeAndroidPlayer native;
  late AudioCache realCache;

  setUp(() {
    realCache = AudioCache.instance;
    AudioCache.instance = _FakeAudioCache();
    native = _FakeAndroidPlayer(messenger);
    messenger.setMockMethodCallHandler(players, native.handle);
    messenger.setMockMethodCallHandler(global, (_) async => null);
    messenger.setMockStreamHandler(
      globalEvents,
      MockStreamHandler.inline(onListen: (_, _) {}),
    );
  });

  tearDown(() {
    AudioCache.instance = realCache;
    messenger.setMockMethodCallHandler(players, null);
    messenger.setMockMethodCallHandler(global, null);
    messenger.setMockStreamHandler(globalEvents, null);
  });

  test(
    'loading again after a native error prepares the player again',
    () async {
      final player = AudioplayersMusicPlayer();
      expect(await player.load('audio/melody.wav'), const Duration(seconds: 8));

      // What the Android player does when MediaPlayer reports an error.
      native.prepared = false;

      expect(await player.load('audio/melody.wav'), const Duration(seconds: 8));
      expect(native.prepared, isTrue);
      await player.dispose();
    },
  );
}
