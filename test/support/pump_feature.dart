import 'package:material_ui/material_ui.dart';
import 'package:flutter_portfolio/app/feature.dart';
import 'package:flutter_portfolio/app/l10n_ext.dart';
import 'package:flutter_portfolio/app/theme.dart';
import 'package:flutter_portfolio/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

/// Pumps one feature page in [locale], on a small phone screen by default.
Future<void> pumpFeature(
  WidgetTester tester,
  FeatureEntry entry,
  Locale locale, {
  Size size = const Size(360, 640),
  Brightness brightness = Brightness.light,
  double textScale = 1,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      theme: buildAppTheme(brightness),
      locale: locale,
      localizationsDelegates: appLocalizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context)
            .copyWith(textScaler: TextScaler.linear(textScale)),
        child: child!,
      ),
      home: Builder(builder: entry.builder),
    ),
  );
}

/// Removes the page and lets any remaining one-shot timers finish.
Future<void> disposeFeature(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pump(const Duration(seconds: 5));
}
