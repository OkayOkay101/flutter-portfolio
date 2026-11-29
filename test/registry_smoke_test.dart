import 'package:material_ui/material_ui.dart';
import 'package:flutter_portfolio/app/registry.dart';
import 'package:flutter_portfolio/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/pump_feature.dart';
import 'support/test_overrides.dart';

void main() {
  setUp(installTestOverrides);

  test('feature ids are unique', () {
    final ids = featureRegistry.map((e) => e.id).toList();
    expect(ids.toSet().length, ids.length);
  });

  test(
    'every feature has a title, summary and source in both languages',
    () async {
      for (final locale in AppLocalizations.supportedLocales) {
        final l10n = await AppLocalizations.delegate.load(locale);
        for (final entry in featureRegistry) {
          expect(entry.title(l10n).trim(), isNotEmpty, reason: entry.id);
          expect(entry.summary(l10n).trim(), isNotEmpty, reason: entry.id);
          expect(entry.sources, isNotEmpty, reason: entry.id);
        }
      }
    },
  );

  for (final entry in featureRegistry) {
    for (final code in ['en', 'th']) {
      testWidgets('${entry.id} opens on a small screen ($code)', (
        tester,
      ) async {
        await pumpFeature(tester, entry, Locale(code));
        for (var i = 0; i < 5; i++) {
          await tester.pump(const Duration(milliseconds: 500));
        }
        expect(tester.takeException(), isNull);
        expect(find.byType(Scaffold), findsWidgets);
        await disposeFeature(tester);
        expect(tester.takeException(), isNull);
      });
    }
  }
}
