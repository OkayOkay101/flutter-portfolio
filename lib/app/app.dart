import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import 'home_page.dart';
import 'l10n_ext.dart';
import 'settings.dart';
import 'theme.dart';

/// Android 15 and later draw the app behind the system navigation bar. This
/// keeps every page, sheet and dialog clear of it, in one place, and removes
/// the inset from [MediaQuery] so that nothing below adds it again. The top is
/// left to each [AppBar].
Widget _clearOfSystemBars(BuildContext context, Widget? child) => ColoredBox(
  color: Theme.of(context).colorScheme.surface,
  child: SafeArea(top: false, child: child!),
);

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({required this.settings, super.key});

  final AppSettings settings;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: settings,
      builder: (context, _) => MaterialApp(
        onGenerateTitle: (context) => context.l10n.appTitle,
        theme: buildAppTheme(Brightness.light),
        darkTheme: buildAppTheme(Brightness.dark),
        locale: settings.locale,
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        // Thai devices get Thai; every other device language gets English.
        localeListResolutionCallback: (device, _) =>
            device?.firstOrNull?.languageCode == 'th'
            ? const Locale('th')
            : const Locale('en'),
        builder: _clearOfSystemBars,
        home: HomePage(settings: settings),
      ),
    );
  }
}
