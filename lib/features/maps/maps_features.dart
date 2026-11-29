import 'package:material_ui/material_ui.dart';

import '../../app/feature.dart';
import 'map_page.dart';

final List<FeatureEntry> mapFeatures = [
  FeatureEntry(
    id: 'mapDemo',
    category: FeatureCategory.maps,
    icon: Icons.map,
    title: (l10n) => l10n.mapDemoTitle,
    summary: (l10n) => l10n.mapDemoSummary,
    sources: const [
      'f_apicrud',
      'f_googlemaps',
      'f_googlemaps2',
      'f_googlemaps3.1',
      'f_googlemaps4',
      'f_googlemaps5',
      'f_locationapi',
    ],
    builder: (_) => const MapDemoPage(),
  ),
];
