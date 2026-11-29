import 'package:material_ui/material_ui.dart';

import '../../app/feature.dart';
import 'clock_page.dart';
import 'forms_page.dart';
import 'html_page.dart';
import 'layout_page.dart';
import 'navigation_page.dart';
import 'state_page.dart';

final List<FeatureEntry> basicsFeatures = [
  FeatureEntry(
    id: 'basicsState',
    category: FeatureCategory.basics,
    icon: Icons.exposure_plus_1,
    title: (l10n) => l10n.basicsStateTitle,
    summary: (l10n) => l10n.basicsStateSummary,
    sources: const [
      'f_stfwidget',
      'f_statefulwidgetmy',
      'flutter_statelesswidgetpractice',
      'flutter_application_2',
    ],
    builder: (_) => const StatePage(),
  ),
  FeatureEntry(
    id: 'basicsLayout',
    category: FeatureCategory.basics,
    icon: Icons.dashboard,
    title: (l10n) => l10n.basicsLayoutTitle,
    summary: (l10n) => l10n.basicsLayoutSummary,
    sources: const [
      'flutter_mediaquery',
      'flutter_orientationbuilder',
      'flutter_layoutbuilder',
      'f_overflowbar',
      'flutter_application_3',
    ],
    builder: (_) => const LayoutPage(),
  ),
  FeatureEntry(
    id: 'basicsNavigation',
    category: FeatureCategory.basics,
    icon: Icons.swap_horiz,
    title: (l10n) => l10n.basicsNavigationTitle,
    summary: (l10n) => l10n.basicsNavigationSummary,
    sources: const ['f_pushpo1', 'appfolder - Copy (2)'],
    builder: (_) => const NavigationPage(),
  ),
  FeatureEntry(
    id: 'basicsForms',
    category: FeatureCategory.basics,
    icon: Icons.edit_note,
    title: (l10n) => l10n.basicsFormsTitle,
    summary: (l10n) => l10n.basicsFormsSummary,
    sources: const [
      'flutter_tempconverter',
      'flutter_statefulwidgetpractice',
      'f_login',
      'showinfo.dart',
    ],
    builder: (_) => const FormsPage(),
  ),
  FeatureEntry(
    id: 'basicsClock',
    category: FeatureCategory.basics,
    icon: Icons.schedule,
    title: (l10n) => l10n.basicsClockTitle,
    summary: (l10n) => l10n.basicsClockSummary,
    sources: const ['f_clock', 'flutter_test_1', 'flutter_practice_1'],
    builder: (_) => const ClockPage(),
  ),
  FeatureEntry(
    id: 'basicsHtml',
    category: FeatureCategory.basics,
    icon: Icons.html,
    title: (l10n) => l10n.basicsHtmlTitle,
    summary: (l10n) => l10n.basicsHtmlSummary,
    sources: const ['f_changetext'],
    builder: (_) => const HtmlPage(),
  ),
];
