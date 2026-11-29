import 'package:material_ui/material_ui.dart';

import '../../app/feature.dart';
import 'ai_text_page.dart';
import 'albums_page.dart';
import 'rest_tasks_page.dart';

final List<FeatureEntry> mockApiFeatures = [
  FeatureEntry(
    id: 'restTasks',
    category: FeatureCategory.mockApi,
    icon: Icons.cloud_sync,
    title: (l10n) => l10n.restTasksTitle,
    summary: (l10n) => l10n.restTasksSummary,
    sources: const ['f_php_api', 'f_php_api2'],
    builder: (_) => const RestTasksPage(),
  ),
  FeatureEntry(
    id: 'albums',
    category: FeatureCategory.mockApi,
    icon: Icons.photo_album,
    title: (l10n) => l10n.albumsTitle,
    summary: (l10n) => l10n.albumsSummary,
    sources: const ['f_php_app3'],
    builder: (_) => const AlbumsPage(),
  ),
  FeatureEntry(
    id: 'aiText',
    category: FeatureCategory.mockApi,
    icon: Icons.auto_awesome,
    title: (l10n) => l10n.aiTextTitle,
    summary: (l10n) => l10n.aiTextSummary,
    sources: const ['aitest'],
    builder: (_) => const AiTextPage(),
  ),
];
