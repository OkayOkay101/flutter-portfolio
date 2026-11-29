import 'package:flutter_portfolio/app/app.dart';
import 'package:flutter_portfolio/app/settings.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'support/test_overrides.dart';

/// Android 15 and later draw the app behind the system navigation bar. These
/// tests give the real app a 48 px bar on a 360x640 screen.
const double _barTop = 640 - 48;

void main() {
  setUp(installTestOverrides);

  Future<void> openFromMenu(WidgetTester tester, String id) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1;
    tester.view.padding = const FakeViewPadding(bottom: 48);
    tester.view.viewPadding = const FakeViewPadding(bottom: 48);
    addTearDown(tester.view.reset);
    final settings = AppSettings();
    await settings.setLocale(const Locale('en'));
    await tester.pumpWidget(PortfolioApp(settings: settings));
    await tester.pumpAndSettle();
    final tile = find.byKey(ValueKey('feature-$id'));
    await tester.scrollUntilVisible(tile, 200);
    await tester.pumpAndSettle();
    await tester.tap(tile);
    await tester.pumpAndSettle();
  }

  /// The scrolling body of the open form sheet.
  Finder sheetBody() => find.descendant(
    of: find.byType(BottomSheet),
    matching: find.byType(SingleChildScrollView),
  );

  for (final (id, open, submit) in [
    ('inventory', 'Add', 'Add Item'),
    ('mapDemo', 'Add place', 'Save'),
  ]) {
    testWidgets('$id: the sheet button is above the navigation bar', (
      tester,
    ) async {
      await openFromMenu(tester, id);
      await tester.tap(find.byTooltip(open));
      await tester.pumpAndSettle();

      final button = find.widgetWithText(FilledButton, submit);
      expect(tester.getRect(button).bottom, lessThanOrEqualTo(_barTop));
      // The sheet ends exactly at the bar: the space is added only once.
      expect(tester.getRect(sheetBody()).bottom, _barTop);
    });
  }

  testWidgets('tap: Restart is above the navigation bar', (tester) async {
    await openFromMenu(tester, 'tap');
    for (var i = 0; i < 30; i++) {
      await tester.pump(const Duration(seconds: 1));
    }
    await tester.pumpAndSettle();

    final restart = find.widgetWithText(FilledButton, 'Restart Game');
    expect(tester.getRect(restart).bottom, lessThanOrEqualTo(_barTop));
    final row = find
        .ancestor(of: restart, matching: find.byType(Padding))
        .evaluate()
        .map((e) => e.widget as Padding)
        .firstWhere((p) => p.padding == const EdgeInsets.all(8));
    // The page's own 8 px are all that is left under the row.
    expect(tester.getRect(find.byWidget(row)).bottom, _barTop);
  });

  testWidgets('a page does not get the bottom inset a second time', (
    tester,
  ) async {
    await openFromMenu(tester, 'bmr');
    final page = find.byType(Scaffold).last;
    expect(tester.getRect(page).bottom, _barTop);
    expect(MediaQuery.paddingOf(tester.element(page)).bottom, 0);
    // The app bar still reaches to the top of the screen.
    expect(tester.getRect(find.byType(AppBar)).top, 0);
  });

  testWidgets('with the keyboard open the sheet sits right on top of it', (
    tester,
  ) async {
    await openFromMenu(tester, 'inventory');
    await tester.tap(find.byTooltip('Add'));
    await tester.pumpAndSettle();

    // While the keyboard covers the bar, Android reports no bottom padding.
    tester.view.padding = FakeViewPadding.zero;
    tester.view.viewInsets = const FakeViewPadding(bottom: 300);
    await tester.pumpAndSettle();

    const keyboardTop = 640.0 - 300;
    expect(tester.getRect(sheetBody()).bottom, keyboardTop);
    final button = find.widgetWithText(FilledButton, 'Add Item');
    await tester.ensureVisible(button);
    await tester.pumpAndSettle();
    expect(tester.getRect(button).bottom, lessThanOrEqualTo(keyboardTop));
    expect(tester.takeException(), isNull);
  });
}
