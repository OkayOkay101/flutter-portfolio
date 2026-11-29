import 'package:material_ui/material_ui.dart';
import 'package:flutter_portfolio/app/app.dart';
import 'package:flutter_portfolio/app/settings.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/test_overrides.dart';

void main() {
  setUp(installTestOverrides);

  Future<void> pumpApp(WidgetTester tester, {Locale? device}) async {
    tester.platformDispatcher.localesTestValue = [device ?? const Locale('en')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    final settings = AppSettings();
    await settings.load();
    await tester.pumpWidget(PortfolioApp(settings: settings));
    await tester.pumpAndSettle();
  }

  testWidgets('home shows the title and all seven category headings', (
    tester,
  ) async {
    await pumpApp(tester);
    expect(find.text('Flutter Portfolio'), findsOneWidget);
    for (final heading in [
      'Tools',
      'Games',
      'On-device database',
      'Mock API',
      'Maps',
      'Media',
      'Flutter Basics',
    ]) {
      await tester.scrollUntilVisible(find.text(heading), 200);
      expect(find.text(heading), findsOneWidget);
    }
  });

  testWidgets('an unsupported device language falls back to English', (
    tester,
  ) async {
    await pumpApp(tester, device: const Locale('fr'));
    expect(find.text('Flutter Portfolio'), findsOneWidget);
  });

  testWidgets('a Thai device starts in Thai', (tester) async {
    await pumpApp(tester, device: const Locale('th'));
    expect(find.text('ผลงาน Flutter'), findsOneWidget);
  });

  testWidgets('choosing Thai changes the title and is remembered', (
    tester,
  ) async {
    await pumpApp(tester);
    await tester.tap(find.byIcon(Icons.settings));
    await tester.pumpAndSettle();
    await tester.tap(find.text('ไทย'));
    await tester.pumpAndSettle();
    // tester.pageBack() only knows the old flutter/material.dart back button.
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.text('ผลงาน Flutter'), findsOneWidget);

    final reloaded = AppSettings();
    await reloaded.load();
    expect(reloaded.locale, const Locale('th'));
  });
}
