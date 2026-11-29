import 'package:flutter_portfolio/app/registry.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'support/pump_feature.dart';
import 'support/test_overrides.dart';

typedef _Mode = ({
  String name,
  Size size,
  Brightness brightness,
  double textScale,
});

const List<_Mode> _modes = [
  (
    name: 'dark mode',
    size: Size(360, 640),
    brightness: Brightness.dark,
    textScale: 1,
  ),
  (
    name: 'landscape',
    size: Size(640, 360),
    brightness: Brightness.light,
    textScale: 1,
  ),
  (
    name: 'large font',
    size: Size(360, 640),
    brightness: Brightness.light,
    textScale: 2,
  ),
];

void main() {
  setUp(installTestOverrides);

  for (final mode in _modes) {
    for (final entry in featureRegistry) {
      for (final code in ['en', 'th']) {
        testWidgets('${entry.id} opens in ${mode.name} ($code)', (
          tester,
        ) async {
          await pumpFeature(
            tester,
            entry,
            Locale(code),
            size: mode.size,
            brightness: mode.brightness,
            textScale: mode.textScale,
          );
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
}
