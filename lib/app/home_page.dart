import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import 'about_page.dart';
import 'feature.dart';
import 'l10n_ext.dart';
import 'registry.dart';
import 'settings.dart';

String categoryTitle(AppLocalizations l10n, FeatureCategory category) =>
    switch (category) {
      FeatureCategory.tools => l10n.categoryTools,
      FeatureCategory.games => l10n.categoryGames,
      FeatureCategory.localData => l10n.categoryLocalData,
      FeatureCategory.mockApi => l10n.categoryMockApi,
      FeatureCategory.maps => l10n.categoryMaps,
      FeatureCategory.media => l10n.categoryMedia,
      FeatureCategory.basics => l10n.categoryBasics,
    };

class HomePage extends StatelessWidget {
  const HomePage({required this.settings, super.key});

  final AppSettings settings;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            tooltip: l10n.settingsTitle,
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => AboutPage(settings: settings),
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(12, 4, 12, 24),
        children: [
          for (final category in FeatureCategory.values) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 16, 4, 8),
              child: Text(
                categoryTitle(l10n, category),
                style: textTheme.titleMedium,
              ),
            ),
            for (final entry in featureRegistry.where(
              (e) => e.category == category,
            ))
              Card(
                child: ListTile(
                  key: ValueKey('feature-${entry.id}'),
                  leading: Icon(entry.icon),
                  title: Text(entry.title(l10n)),
                  subtitle: Text(entry.summary(l10n)),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.of(context)
                      .push(MaterialPageRoute<void>(builder: entry.builder)),
                ),
              ),
          ],
        ],
      ),
    );
  }
}
