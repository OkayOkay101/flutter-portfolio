import 'package:material_ui/material_ui.dart';
import 'package:flutter_portfolio/app/feature.dart';
import 'package:flutter_portfolio/app/l10n_ext.dart';
import 'package:flutter_portfolio/app/theme.dart';
import 'package:flutter_portfolio/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

/// Pumps one feature page on a small phone screen in [locale].
Future<void> pumpFeature(
  WidgetTester tester,
  FeatureEntry entry,
  Locale locale,
) async {
  tester.view.physicalSize = const Size(360, 640);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      theme: buildAppTheme(Brightness.light),
      locale: locale,
      localizationsDelegates: appLocalizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Builder(builder: entry.builder),
    ),
  );
}

/// Removes the page and lets any remaining one-shot timers finish.
Future<void> disposeFeature(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pump(const Duration(seconds: 5));
}
