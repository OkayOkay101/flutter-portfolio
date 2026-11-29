import 'dart:math';

import 'package:flutter_portfolio/app/feature.dart';
import 'package:flutter_portfolio/features/games/games_features.dart';
import 'package:flutter_portfolio/features/games/guess_page.dart';
import 'package:flutter_portfolio/features/games/puzzle_logic.dart';
import 'package:flutter_portfolio/features/games/puzzle_page.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/pump_feature.dart';
import '../../support/test_overrides.dart';

/// Makes `List.shuffle` swap only the last two tiles: one move from solved.
class _AlmostSolvedRandom implements Random {
  var _calls = 0;

  @override
  int nextInt(int max) => _calls++ == 0 ? max - 2 : max - 1;

  @override
  bool nextBool() => false;

  @override
  double nextDouble() => 0;
}

FeatureEntry _entry(String id) => gameFeatures.singleWhere((e) => e.id == id);

FeatureEntry _entryWith(String id, Widget page) {
  final entry = _entry(id);
  return FeatureEntry(
    id: entry.id,
    category: entry.category,
    icon: entry.icon,
    title: entry.title,
    summary: entry.summary,
    sources: entry.sources,
    builder: (_) => page,
  );
}

void main() {
  setUp(installTestOverrides);

  Future<void> open(WidgetTester tester, String id, [String code = 'en']) =>
      pumpFeature(tester, _entry(id), Locale(code));

  test('the five game pages are registered with their sources', () {
    expect(gameFeatures.map((e) => e.id), [
      'puzzle',
      'guess',
      'tap',
      'bullethell',
      'flame',
    ]);
    expect(gameFeatures.map((e) => e.sources), [
      ['puzzlegame'],
      ['guessthenumber'],
      ['flutter_game_1'],
      ['flutter_bullethell_1'],
      ['f_lol_like'],
    ]);
    expect(gameFeatures.map((e) => e.category).toSet(), {
      FeatureCategory.games,
    });
  });

  group('puzzle', () {
    Finder tile(int index) => find.byKey(ValueKey('puzzle-tile-$index'));

    List<int> tiles(WidgetTester tester) => [
      for (var i = 0; i < 16; i++)
        switch (tester
            .widget<Text>(
              find.descendant(of: tile(i), matching: find.byType(Text)),
            )
            .data!) {
          '' => 15,
          final text => int.parse(text) - 1,
        },
    ];

    Color color(WidgetTester tester, int index) => tester
        .widget<Material>(
          find.descendant(of: tile(index), matching: find.byType(Material)),
        )
        .color!;

    testWidgets('starts solvable and only neighbours of the gap move', (
      tester,
    ) async {
      await open(tester, 'puzzle');
      final before = tiles(tester);
      expect(isSolvable(before), isTrue);
      expect(
        find.text('At least ${manhattanDistance(before)} moves to solve'),
        findsOneWidget,
      );

      final gap = before.indexOf(15);
      final far = (gap + 8) % 16;
      await tester.tap(tile(far));
      await tester.pump();
      expect(tiles(tester), before);

      final near = gap % 4 == 0 ? gap + 1 : gap - 1;
      await tester.tap(tile(near));
      await tester.pump();
      final after = tiles(tester);
      expect(after[gap], before[near]);
      expect(after[near], 15);
    });

    testWidgets('shuffle gives another solvable board', (tester) async {
      await open(tester, 'puzzle');
      final seen = {tiles(tester).join(',')};
      for (var i = 0; i < 5; i++) {
        await tester.tap(find.byTooltip('Shuffle'));
        await tester.pump();
        expect(isSolvable(tiles(tester)), isTrue);
        seen.add(tiles(tester).join(','));
      }
      expect(seen.length, greaterThan(1));
    });

    testWidgets('hint reds the misplaced tiles and the last move wins', (
      tester,
    ) async {
      await pumpFeature(
        tester,
        _entryWith('puzzle', PuzzlePage(random: _AlmostSolvedRandom())),
        const Locale('en'),
      );
      expect(tiles(tester), [...solvedBoard(4).take(14), 15, 14]);
      expect(find.textContaining('Congratulations'), findsNothing);
      expect(color(tester, 15), Colors.blueAccent);

      await tester.tap(find.byTooltip('Hint'));
      await tester.pump();
      expect(color(tester, 15), Colors.redAccent);
      expect(color(tester, 0), Colors.blueAccent);

      await tester.tap(tile(15));
      await tester.pump();
      expect(tiles(tester), solvedBoard(4));
      expect(find.text('At least 0 moves to solve'), findsOneWidget);
      expect(find.text('Congratulations! You solved it!'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('fits a landscape phone', (tester) async {
      await open(tester, 'puzzle', 'th');
      tester.view.physicalSize = const Size(640, 360);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await tester.ensureVisible(tile(15));
    });
  });

  group('guess', () {
    final secret = Random(1).nextInt(100);
    final miss = secret == 0 ? 1 : 0;

    Future<void> press(WidgetTester tester, Finder finder) async {
      await tester.ensureVisible(finder);
      await tester.pumpAndSettle();
      await tester.tap(finder);
      await tester.pumpAndSettle();
    }

    Future<void> key(WidgetTester tester, String name) =>
        press(tester, find.byKey(ValueKey('guess-key-$name')));

    Future<void> guess(WidgetTester tester, int number) async {
      for (final digit in '$number'.split('')) {
        await key(tester, digit);
      }
      await key(tester, 'submit');
    }

    Future<void> start(WidgetTester tester, [String code = 'en']) async {
      await pumpFeature(
        tester,
        _entryWith('guess', GuessPage(random: Random(1))),
        Locale(code),
      );
      await press(tester, find.byType(FilledButton));
    }

    testWidgets('shows the welcome screen first', (tester) async {
      await open(tester, 'guess');
      expect(
        find.text('Welcome to the Guess The Number Game!'),
        findsOneWidget,
      );
      await press(tester, find.text('Start Game'));
      expect(
        find.text('Guess the secret number between 0 and 99!'),
        findsOneWidget,
      );
      expect(find.text('Attempts: 0 of 10'), findsOneWidget);
      expect(find.text('Current Guess: -'), findsOneWidget);
    });

    testWidgets('typing, hints, clear and an empty submit', (tester) async {
      await start(tester);
      await key(tester, 'submit');
      expect(find.text('Type a number first.'), findsOneWidget);
      expect(find.text('Attempts: 0 of 10'), findsOneWidget);

      for (final digit in ['9', '9', '9']) {
        await key(tester, digit);
      }
      expect(find.text('Current Guess: 99'), findsOneWidget);
      expect(find.text('Type a number first.'), findsNothing);
      await key(tester, 'clear');
      expect(find.text('Current Guess: -'), findsOneWidget);

      await guess(tester, secret - 1);
      expect(find.text('Too low! Try a higher number.'), findsOneWidget);
      await guess(tester, secret + 1);
      expect(find.text('Too high! Try a lower number.'), findsOneWidget);
      expect(find.text('Attempts: 2 of 10'), findsOneWidget);
      expect(
        find.text('Guesses: ${secret - 1}, ${secret + 1}'),
        findsOneWidget,
      );
      await key(tester, 'clear');
      expect(find.textContaining('Too '), findsNothing);
    });

    testWidgets('a correct guess shows victory, then the start page', (
      tester,
    ) async {
      await start(tester);
      await guess(tester, secret);
      expect(find.text('Victory!'), findsOneWidget);
      expect(find.text('Congratulations! You won!'), findsOneWidget);
      expect(find.text('Attempts: 1'), findsOneWidget);
      expect(find.text('Your guesses: $secret'), findsOneWidget);

      await press(tester, find.text('Back to Start Page'));
      expect(find.text('Start Game'), findsOneWidget);
      await press(tester, find.text('Start Game'));
      expect(find.text('Attempts: 0 of 10'), findsOneWidget);
    });

    testWidgets('ten misses end the game; restart starts a clean one', (
      tester,
    ) async {
      await start(tester);
      for (var i = 0; i < 10; i++) {
        await guess(tester, miss);
      }
      expect(find.text('Game Over!'), findsOneWidget);
      expect(find.text('The number was $secret.'), findsOneWidget);
      expect(find.byKey(const ValueKey('guess-key-submit')), findsNothing);
      expect(find.byType(AppBar), findsOneWidget);

      await press(tester, find.text('Restart Game'));
      expect(find.text('Attempts: 0 of 10'), findsOneWidget);
      expect(find.text('Guesses: '), findsOneWidget);
      expect(find.text('Current Guess: -'), findsOneWidget);
    });

    testWidgets('the app bar back button returns to the start screen', (
      tester,
    ) async {
      // Pushed on top of another route, as from the menu, so there is a back
      // button.
      await pumpFeature(
        tester,
        _entryWith(
          'guess',
          Builder(
            builder: (context) => TextButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => GuessPage(random: Random(1)),
                ),
              ),
              child: const Text('open'),
            ),
          ),
        ),
        const Locale('en'),
      );
      await press(tester, find.text('open'));
      await press(tester, find.text('Start Game'));
      await guess(tester, miss);
      await press(tester, find.byType(BackButton));
      expect(find.text('Start Game'), findsOneWidget);
      await press(tester, find.text('Start Game'));
      expect(find.text('Attempts: 0 of 10'), findsOneWidget);
      await press(tester, find.byType(BackButton));
      await press(tester, find.byType(BackButton));
      expect(find.text('open'), findsOneWidget);
    });

    testWidgets('every screen fits in Thai, also in landscape', (tester) async {
      await start(tester, 'th');
      for (final size in [const Size(640, 360), const Size(360, 640)]) {
        tester.view.physicalSize = size;
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      }
      await guess(tester, secret);
      expect(find.text('ยินดีด้วย! คุณชนะแล้ว!'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await press(tester, find.text('กลับไปหน้าเริ่มต้น'));
      await press(tester, find.text('เริ่มเกม'));
      for (var i = 0; i < 10; i++) {
        await guess(tester, miss);
      }
      expect(find.text('เกมจบแล้ว!'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });

  group('tap', () {
    final button = find.byKey(const ValueKey('tap-button'));
    final area = find.byKey(const ValueKey('tap-area'));

    Future<void> second(WidgetTester tester) async {
      await tester.pump(const Duration(seconds: 1));
    }

    Future<void> tapButton(WidgetTester tester) async {
      await tester.pumpAndSettle();
      await tester.tap(button);
      await tester.pump();
    }

    testWidgets('the button moves each second and stays on screen', (
      tester,
    ) async {
      await open(tester, 'tap');
      final seen = <Offset>{};
      for (var i = 0; i < 20; i++) {
        await tester.pumpAndSettle();
        final rect = tester.getRect(button);
        final room = tester.getRect(area).inflate(0.01);
        expect(room.contains(rect.topLeft), isTrue, reason: '$rect $room');
        expect(room.contains(rect.bottomRight), isTrue, reason: '$rect $room');
        seen.add(rect.topLeft);
        await second(tester);
      }
      expect(seen.length, greaterThan(10));
      await disposeFeature(tester);
    });

    testWidgets('time ends at 0, the score stops, restart plays again', (
      tester,
    ) async {
      await open(tester, 'tap');
      expect(find.text('Time Left: 30'), findsOneWidget);
      await tapButton(tester);
      await tapButton(tester);
      expect(find.text('Score: 2'), findsOneWidget);

      for (var i = 0; i < 29; i++) {
        await second(tester);
      }
      expect(find.text('Time Left: 1'), findsOneWidget);
      await second(tester);
      expect(find.text('Game Over!'), findsOneWidget);
      expect(find.textContaining('Time Left'), findsNothing);

      await tapButton(tester);
      expect(find.text('Score: 2'), findsOneWidget);
      final resting = tester.getRect(button);
      for (var i = 0; i < 5; i++) {
        await second(tester);
        await tester.pumpAndSettle();
        expect(tester.getRect(button), resting);
      }

      await tester.tap(find.text('Restart Game'));
      await tester.pump();
      expect(find.text('Time Left: 30'), findsOneWidget);
      expect(find.text('Score: 0'), findsOneWidget);
      await tapButton(tester);
      expect(find.text('Score: 1'), findsOneWidget);
      await second(tester);
      expect(find.text('Time Left: 29'), findsOneWidget);
      expect(tester.takeException(), isNull);
      // The test fails by itself if a timer is still pending after this.
      await tester.pumpWidget(const SizedBox());
    });

    /// Moves the app through [states] the way Android does.
    Future<void> lifecycle(
      WidgetTester tester,
      List<AppLifecycleState> states,
    ) async {
      for (final state in states) {
        tester.binding.handleAppLifecycleStateChanged(state);
      }
      await tester.pump();
    }

    Future<void> hide(WidgetTester tester) => lifecycle(tester, [
      AppLifecycleState.resumed,
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
    ]);

    Future<void> show(WidgetTester tester) => lifecycle(tester, [
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]);

    testWidgets('the countdown waits while the app is hidden', (tester) async {
      await open(tester, 'tap');
      for (var i = 0; i < 5; i++) {
        await second(tester);
      }
      expect(find.text('Time Left: 25'), findsOneWidget);

      await hide(tester);
      await tester.pump(const Duration(minutes: 1));
      await show(tester);
      expect(find.text('Time Left: 25'), findsOneWidget);
      expect(find.text('Game Over!'), findsNothing);

      await second(tester);
      expect(find.text('Time Left: 24'), findsOneWidget);
      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('coming back does not restart a finished countdown', (
      tester,
    ) async {
      await open(tester, 'tap');
      for (var i = 0; i < 30; i++) {
        await second(tester);
      }
      await hide(tester);
      await show(tester);
      expect(find.text('Game Over!'), findsOneWidget);
      // The test fails by itself if a timer is still pending after this.
      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('game over fits a landscape phone in Thai', (tester) async {
      await open(tester, 'tap', 'th');
      tester.view.physicalSize = const Size(640, 360);
      for (var i = 0; i < 30; i++) {
        await second(tester);
      }
      await tester.pumpAndSettle();
      expect(find.text('จบเกม!'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });
}
