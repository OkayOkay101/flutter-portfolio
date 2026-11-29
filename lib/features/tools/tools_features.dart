import 'package:material_ui/material_ui.dart';

import '../../app/feature.dart';
import 'bmr_page.dart';
import 'queue_page.dart';
import 'sorting_page.dart';
import 'spam_page.dart';

final List<FeatureEntry> toolFeatures = [
  FeatureEntry(
    id: 'bmr',
    category: FeatureCategory.tools,
    icon: Icons.monitor_weight,
    title: (l10n) => l10n.bmrTitle,
    summary: (l10n) => l10n.bmrSummary,
    sources: const ['app-main', 'appmain2', 'MYTDEE.dart'],
    builder: (_) => const BmrPage(),
  ),
  FeatureEntry(
    id: 'spam',
    category: FeatureCategory.tools,
    icon: Icons.mark_email_unread,
    title: (l10n) => l10n.spamTitle,
    summary: (l10n) => l10n.spamSummary,
    sources: const ['f_spamdetector'],
    builder: (_) => const SpamPage(),
  ),
  FeatureEntry(
    id: 'sorting',
    category: FeatureCategory.tools,
    icon: Icons.bar_chart,
    title: (l10n) => l10n.sortingTitle,
    summary: (l10n) => l10n.sortingSummary,
    sources: const ['f_sortingalgorithms'],
    builder: (_) => const SortingPage(),
  ),
  FeatureEntry(
    id: 'queue',
    category: FeatureCategory.tools,
    icon: Icons.loop,
    title: (l10n) => l10n.queueTitle,
    summary: (l10n) => l10n.queueSummary,
    sources: const ['f_bst'],
    builder: (_) => const QueuePage(),
  ),
];
