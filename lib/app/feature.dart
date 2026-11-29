import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';

enum FeatureCategory { tools, games, localData, mockApi, maps, media, basics }

/// One page of the portfolio. The home menu is built from these.
class FeatureEntry {
  const FeatureEntry({
    required this.id,
    required this.category,
    required this.icon,
    required this.title,
    required this.summary,
    required this.sources,
    required this.builder,
  });

  final String id;
  final FeatureCategory category;
  final IconData icon;
  final String Function(AppLocalizations l10n) title;
  final String Function(AppLocalizations l10n) summary;

  /// Names of the original projects or files this page came from.
  final List<String> sources;

  /// Returns a [Scaffold] with its own [AppBar].
  final WidgetBuilder builder;
}
