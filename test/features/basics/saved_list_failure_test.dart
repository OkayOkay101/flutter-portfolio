// A failing preferences store has to implement the platform interface, which
// shared_preferences brings in. Only this test imports it.
// ignore_for_file: depend_on_referenced_packages

import 'package:flutter_portfolio/app/registry.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_platform_interface.dart';
import 'package:shared_preferences_platform_interface/types.dart';

import '../../support/pump_feature.dart';
import '../../support/test_overrides.dart';

class _UnreliableStore extends InMemorySharedPreferencesStore {
  _UnreliableStore() : super.empty();

  bool failReads = false;
  bool failWrites = false;

  @override
  Future<Map<String, Object>> getAllWithParameters(
    GetAllParameters parameters,
  ) {
    if (failReads) throw Exception('storage unavailable');
    return super.getAllWithParameters(parameters);
  }

  @override
  Future<bool> setValue(String valueType, String key, Object value) async =>
      !failWrites && await super.setValue(valueType, key, value);
}

void main() {
  late _UnreliableStore store;

  setUp(() {
    // Also forgets the preferences instance an earlier test loaded.
    installTestOverrides();
    SharedPreferencesStorePlatform.instance = store = _UnreliableStore();
  });

  Future<void> openSavedList(WidgetTester tester) async {
    await pumpFeature(
      tester,
      featureRegistry.firstWhere((e) => e.id == 'basicsForms'),
      const Locale('en'),
    );
    await tester.tap(find.widgetWithText(Tab, 'Saved list'));
    await tester.pumpAndSettle();
  }

  testWidgets('a failed read offers retry, and saving waits for it', (
    tester,
  ) async {
    store.failReads = true;
    await openSavedList(tester);
    expect(find.text('Could not read the saved items.'), findsOneWidget);
    final save = find.widgetWithText(FilledButton, 'Save');
    expect(tester.widget<FilledButton>(save).onPressed, isNull);

    store.failReads = false;
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    expect(find.text('No items saved yet!'), findsOneWidget);
    expect(tester.widget<FilledButton>(save).onPressed, isNotNull);
  });

  testWidgets('a failed write is reported', (tester) async {
    await openSavedList(tester);
    store.failWrites = true;
    await tester.enterText(
      find.byKey(const ValueKey('basicsForms-saveInput')),
      'note',
    );
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(
      find.text('Could not save. The new item may be gone after you leave.'),
      findsOneWidget,
    );
    expect(find.text('note'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
