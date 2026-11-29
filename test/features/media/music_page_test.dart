import 'dart:async';

import 'package:flutter_portfolio/features/media/media_features.dart';
import 'package:flutter_portfolio/features/media/music_player.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/pump_feature.dart';
import '../../support/test_overrides.dart';

void main() {
  setUp(installTestOverrides);

  Future<void> open(WidgetTester tester, [String code = 'en']) async {
    await pumpFeature(
      tester,
      mediaFeatures.singleWhere((e) => e.id == 'music'),
      Locale(code),
    );
    await tester.pumpAndSettle();
  }

  Future<void> tapTooltip(WidgetTester tester, String tooltip) async {
    await tester.tap(find.byTooltip(tooltip));
    await tester.pumpAndSettle();
  }

  testWidgets('opening the page loads one player and stays quiet', (
    tester,
  ) async {
    await open(tester);
    expect(createdMusicPlayers, hasLength(1));
    expect(createdMusicPlayers.single.playing, isFalse);
    expect(find.text('Stopped'), findsOneWidget);
    expect(find.text('0:00 / 0:08'), findsOneWidget);
  });

  testWidgets('play, pause and stop', (tester) async {
    await open(tester);
    final player = createdMusicPlayers.single;

    await tapTooltip(tester, 'Play');
    expect(player.playing, isTrue);
    expect(find.text('Playing...'), findsOneWidget);

    player.positionEvents.add(const Duration(seconds: 4));
    await tester.pumpAndSettle();
    expect(find.text('0:04 / 0:08'), findsOneWidget);
    expect(
      tester
          .widget<LinearProgressIndicator>(find.byType(LinearProgressIndicator))
          .value,
      0.5,
    );

    await tapTooltip(tester, 'Pause');
    expect(player.playing, isFalse);
    expect(find.text('Paused'), findsOneWidget);

    await tapTooltip(tester, 'Stop');
    expect(find.text('Stopped'), findsOneWidget);
    expect(find.text('0:00 / 0:08'), findsOneWidget);
  });

  testWidgets('leaving the page stops and releases the player', (tester) async {
    await open(tester);
    final player = createdMusicPlayers.single;
    await tapTooltip(tester, 'Play');

    await disposeFeature(tester);

    expect(player.playing, isFalse);
    expect(player.calls.sublist(player.calls.length - 2), ['stop', 'dispose']);
    expect(tester.takeException(), isNull);
  });

  testWidgets('leaving while the sound is loading is safe', (tester) async {
    final gate = Completer<void>();
    createMusicPlayer = () {
      final player = FakeMusicPlayer()..gate = gate;
      createdMusicPlayers.add(player);
      return player;
    };
    await pumpFeature(
      tester,
      mediaFeatures.singleWhere((e) => e.id == 'music'),
      const Locale('en'),
    );
    await tester.pump();
    expect(find.text('Loading...'), findsOneWidget);

    await disposeFeature(tester);
    gate.complete();
    await tester.pump();

    expect(createdMusicPlayers.single.calls.last, 'dispose');
    expect(tester.takeException(), isNull);
  });

  testWidgets('hiding the app pauses the sound', (tester) async {
    await open(tester);
    final player = createdMusicPlayers.single;
    await tapTooltip(tester, 'Play');

    for (final state in [
      AppLifecycleState.resumed,
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(state);
    }
    await tester.pumpAndSettle();
    expect(player.playing, isFalse);

    for (final state in [
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(state);
    }
    await tester.pumpAndSettle();
    expect(find.text('Paused'), findsOneWidget);
  });

  testWidgets('a load failure offers Retry', (tester) async {
    var broken = true;
    createMusicPlayer = () {
      final player = FakeMusicPlayer()..broken = broken;
      createdMusicPlayers.add(player);
      return player;
    };
    await open(tester);
    expect(find.text('Could not play the sound.'), findsOneWidget);

    broken = false;
    createdMusicPlayers.single.broken = false;
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    expect(find.text('Stopped'), findsOneWidget);
  });

  testWidgets('the page is translated', (tester) async {
    await open(tester, 'th');
    expect(find.text('หยุดอยู่'), findsOneWidget);
    expect(find.byTooltip('เล่น'), findsOneWidget);
  });
}
