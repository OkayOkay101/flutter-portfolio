import 'package:material_ui/material_ui.dart';

import '../../app/feature.dart';
import 'music_page.dart';

final List<FeatureEntry> mediaFeatures = [
  FeatureEntry(
    id: 'music',
    category: FeatureCategory.media,
    icon: Icons.music_note,
    title: (l10n) => l10n.musicTitle,
    summary: (l10n) => l10n.musicSummary,
    sources: const ['musicplayer', 'musicplaytest'],
    builder: (_) => const MusicPage(),
  ),
];
