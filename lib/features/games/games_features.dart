import 'package:material_ui/material_ui.dart';

import '../../app/feature.dart';
import 'bullethell_page.dart';
import 'flame_page.dart';
import 'guess_page.dart';
import 'puzzle_page.dart';
import 'tap_page.dart';

final List<FeatureEntry> gameFeatures = [
  FeatureEntry(
    id: 'puzzle',
    category: FeatureCategory.games,
    icon: Icons.grid_view,
    title: (l10n) => l10n.puzzleTitle,
    summary: (l10n) => l10n.puzzleSummary,
    sources: const ['puzzlegame'],
    builder: (_) => const PuzzlePage(),
  ),
  FeatureEntry(
    id: 'guess',
    category: FeatureCategory.games,
    icon: Icons.question_mark,
    title: (l10n) => l10n.guessTitle,
    summary: (l10n) => l10n.guessSummary,
    sources: const ['guessthenumber'],
    builder: (_) => const GuessPage(),
  ),
  FeatureEntry(
    id: 'tap',
    category: FeatureCategory.games,
    icon: Icons.touch_app,
    title: (l10n) => l10n.tapTitle,
    summary: (l10n) => l10n.tapSummary,
    sources: const ['flutter_game_1'],
    builder: (_) => const TapPage(),
  ),
  FeatureEntry(
    id: 'bullethell',
    category: FeatureCategory.games,
    icon: Icons.rocket_launch,
    title: (l10n) => l10n.bullethellTitle,
    summary: (l10n) => l10n.bullethellSummary,
    sources: const ['flutter_bullethell_1'],
    builder: (_) => const BulletHellPage(),
  ),
  FeatureEntry(
    id: 'flame',
    category: FeatureCategory.games,
    icon: Icons.local_fire_department,
    title: (l10n) => l10n.flameTitle,
    summary: (l10n) => l10n.flameSummary,
    sources: const ['f_lol_like'],
    builder: (_) => const FlamePage(),
  ),
];
