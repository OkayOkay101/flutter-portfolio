import 'package:material_ui/material_ui.dart';

import 'l10n_ext.dart';
import 'registry.dart';
import 'settings.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({required this.settings, super.key});

  final AppSettings settings;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(l10n.settingsLanguage, style: textTheme.titleMedium),
          const SizedBox(height: 8),
          ListenableBuilder(
            listenable: settings,
            builder: (context, _) => SegmentedButton<String>(
              segments: [
                ButtonSegment(
                  value: '',
                  label: Text(l10n.settingsSystemLanguage),
                ),
                // Language names are shown in their own language on purpose.
                const ButtonSegment(value: 'en', label: Text('English')),
                const ButtonSegment(value: 'th', label: Text('ไทย')),
              ],
              selected: {settings.locale?.languageCode ?? ''},
              onSelectionChanged: (selection) {
                final code = selection.single;
                settings.setLocale(code.isEmpty ? null : Locale(code));
              },
            ),
          ),
          const SizedBox(height: 24),
          Text(l10n.aboutBody),
          const SizedBox(height: 24),
          Text(l10n.aboutSources, style: textTheme.titleMedium),
          for (final entry in featureRegistry)
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(entry.title(l10n)),
              subtitle: Text(entry.sources.join(', ')),
            ),
        ],
      ),
    );
  }
}
