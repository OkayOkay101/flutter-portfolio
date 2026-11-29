import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_portfolio/features/basics/html_view.dart';
import 'package:flutter_portfolio/features/local_data/contacts_store.dart';
import 'package:flutter_portfolio/features/local_data/inventory_store.dart';
import 'package:flutter_portfolio/features/local_data/tasks_store.dart';
import 'package:flutter_portfolio/features/maps/map_place_repository.dart';
import 'package:flutter_portfolio/features/media/music_player.dart';
import 'package:flutter_portfolio/features/mock_api/ai_text_service.dart';
import 'package:flutter_portfolio/features/mock_api/album_repository.dart';
import 'package:flutter_portfolio/features/mock_api/mock_network.dart';
import 'package:flutter_portfolio/features/mock_api/rest_task_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'fake_local_stores.dart';

/// How long a mock request takes in widget tests: long enough to see the
/// loading state, short enough for `pumpAndSettle`.
const Duration testRequestDelay = Duration(milliseconds: 100);

/// A silent [MusicPlayer] that records what it was asked to do.
class FakeMusicPlayer implements MusicPlayer {
  final calls = <String>[];
  final positionEvents = StreamController<Duration>.broadcast();
  final completionEvents = StreamController<void>.broadcast();
  final Duration length = const Duration(seconds: 8);

  /// Whether sound would be coming out.
  bool playing = false;

  /// While true every call except [dispose] fails.
  bool broken = false;

  /// While set, calls do not finish until it completes.
  Completer<void>? gate;

  Future<void> _call(String name, [void Function()? effect]) async {
    calls.add(name);
    await gate?.future;
    if (broken) throw Exception('audio unavailable');
    effect?.call();
  }

  @override
  Future<Duration> load(String asset) async {
    await _call('load $asset');
    return length;
  }

  @override
  Future<void> play() => _call('play', () => playing = true);

  @override
  Future<void> pause() => _call('pause', () => playing = false);

  @override
  Future<void> stop() => _call('stop', () => playing = false);

  @override
  Stream<Duration> get positions => positionEvents.stream;

  @override
  Stream<void> get completions => completionEvents.stream;

  @override
  Future<void> dispose() async {
    calls.add('dispose');
    playing = false;
  }
}

/// Every fake player the app created since [installTestOverrides].
final List<FakeMusicPlayer> createdMusicPlayers = [];

/// Stands in for the WebView: it shows the HTML source it was given.
class FakeHtmlView extends StatelessWidget {
  const FakeHtmlView(this.html, {super.key});

  final String html;

  @override
  Widget build(BuildContext context) =>
      Text(html, maxLines: 4, overflow: TextOverflow.ellipsis);
}

/// Replaces platform plugins with host-safe fakes. Each feature that needs a
/// plugin adds its override here.
void installTestOverrides() {
  SharedPreferences.setMockInitialValues({});
  taskStore = FakeTaskStore();
  contactStore = FakeContactStore();
  inventoryStore = FakeInventoryStore();
  // Fresh in-memory servers, so that tests never see each other's rows.
  MockNetwork network() => MockNetwork(delay: testRequestDelay);
  restTaskRepository = InMemoryRestTaskRepository(network: network());
  albumRepository = InMemoryAlbumRepository(network: network());
  aiTextService = CannedAiTextService(network: network());
  mapPlaceRepository = InMemoryMapPlaceRepository(delay: testRequestDelay);
  buildHtmlView = FakeHtmlView.new;
  createdMusicPlayers.clear();
  createMusicPlayer = () {
    final player = FakeMusicPlayer();
    createdMusicPlayers.add(player);
    return player;
  };
}
