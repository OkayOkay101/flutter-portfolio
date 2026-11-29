import 'dart:async';

import 'package:flutter_portfolio/features/local_data/contacts_store.dart';
import 'package:flutter_portfolio/features/local_data/inventory_store.dart';
import 'package:flutter_portfolio/features/local_data/local_data_features.dart';
import 'package:flutter_portfolio/features/local_data/tasks_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/fake_local_stores.dart';
import '../../support/pump_feature.dart';
import '../../support/test_overrides.dart';

/// Writes succeed, but reading the list back can be made to fail.
class _UnreadableTaskStore extends FakeTaskStore {
  bool readsBroken = false;

  @override
  Future<List<TaskItem>> all() =>
      readsBroken ? Future.error(Exception('read failed')) : super.all();
}

void main() {
  setUp(installTestOverrides);

  FakeTaskStore tasks() => taskStore as FakeTaskStore;
  FakeContactStore contacts() => contactStore as FakeContactStore;
  FakeInventoryStore inventory() => inventoryStore as FakeInventoryStore;

  Future<void> open(
    WidgetTester tester,
    String id, [
    String code = 'en',
  ]) async {
    await pumpFeature(
      tester,
      localDataFeatures.singleWhere((e) => e.id == id),
      Locale(code),
    );
    await tester.pumpAndSettle();
  }

  Future<void> enter(WidgetTester tester, String key, String text) async {
    final field = find.byKey(ValueKey(key));
    await tester.ensureVisible(field);
    await tester.enterText(field, text);
    // Lets the field finish scrolling its caret into view.
    await tester.pumpAndSettle();
  }

  Future<void> tapOn(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Future<void> press(WidgetTester tester, String label) =>
      tapOn(tester, find.text(label));

  /// The edit or delete button of the row whose title is [title].
  Finder rowButton(String title, String tooltip) => find.descendant(
    of: find.ancestor(of: find.text(title), matching: find.byType(ListTile)),
    matching: find.byTooltip(tooltip),
  );

  String fieldText(WidgetTester tester, String key) => tester
      .widget<EditableText>(
        find.descendant(
          of: find.byKey(ValueKey(key)),
          matching: find.byType(EditableText),
        ),
      )
      .controller
      .text;

  void openKeyboard(WidgetTester tester) {
    tester.view.viewInsets = const FakeViewPadding(bottom: 300);
  }

  test('the three database pages are registered with their sources', () {
    expect(localDataFeatures.map((e) => e.id), [
      'tasks',
      'contacts',
      'inventory',
    ]);
    expect(localDataFeatures.map((e) => e.sources), [
      ['f_sqflite'],
      ['group_menage.dart', 'database_helper.dart', 'flutter_application_4'],
      ['f_sqlflite', 'f_sqlf_test', 'f_sqlftest_2', 'sqlite_practice'],
    ]);
  });

  group('tasks', () {
    Future<void> create(
      WidgetTester tester,
      String title, [
      String description = '',
    ]) async {
      await tapOn(tester, find.byType(FloatingActionButton));
      await enter(tester, 'tasks-field-title', title);
      await enter(tester, 'tasks-field-description', description);
      await press(tester, 'Create New');
    }

    testWidgets('creates tasks, newest first, and keeps them on reopen', (
      tester,
    ) async {
      await open(tester, 'tasks');
      expect(find.text('No tasks yet. Tap + to add one.'), findsOneWidget);

      await create(tester, '  Buy milk ', 'two bottles');
      await create(tester, 'Read');

      expect(find.text('Buy milk'), findsOneWidget);
      expect(find.text('two bottles'), findsOneWidget);
      expect(
        tester.getTopLeft(find.text('Read')).dy,
        lessThan(tester.getTopLeft(find.text('Buy milk')).dy),
      );

      await disposeFeature(tester);
      await open(tester, 'tasks');
      expect(find.text('Buy milk'), findsOneWidget);
      expect(find.text('Read'), findsOneWidget);
    });

    testWidgets('an empty title shows a message and saves nothing', (
      tester,
    ) async {
      await open(tester, 'tasks');
      await create(tester, '   ', 'no title');

      expect(find.text('Please enter a title'), findsOneWidget);
      expect(find.byKey(const ValueKey('tasks-field-title')), findsOneWidget);
      expect(await tasks().all(), isEmpty);
    });

    testWidgets('edits a task starting from its current text', (tester) async {
      await tasks().add('Old title', 'Old text');
      await open(tester, 'tasks');

      await tapOn(tester, rowButton('Old title', 'Edit'));
      expect(fieldText(tester, 'tasks-field-title'), 'Old title');
      expect(fieldText(tester, 'tasks-field-description'), 'Old text');
      await enter(tester, 'tasks-field-title', 'New title');
      await press(tester, 'Update');

      expect(find.text('New title'), findsOneWidget);
      expect(find.text('Old title'), findsNothing);
      expect(await tasks().all(), hasLength(1));
    });

    testWidgets('deletes only after confirming, then says so', (tester) async {
      await tasks().add('Keep or not', '');
      await open(tester, 'tasks');

      await tapOn(tester, rowButton('Keep or not', 'Delete'));
      expect(find.text('Do you want to delete this task?'), findsOneWidget);
      await press(tester, 'Cancel');
      expect(find.text('Keep or not'), findsOneWidget);

      await tapOn(tester, rowButton('Keep or not', 'Delete'));
      await press(tester, 'Yes');
      expect(find.text('Keep or not'), findsNothing);
      expect(find.text('Successfully deleted a task!'), findsOneWidget);
      expect(await tasks().all(), isEmpty);
    });

    testWidgets('a load error offers a retry that really retries', (
      tester,
    ) async {
      await tasks().add('Survivor', '');
      tasks().broken = true;
      await open(tester, 'tasks');

      expect(find.text('Could not use the task database.'), findsOneWidget);
      expect(find.byType(FloatingActionButton), findsNothing);
      await press(tester, 'Try again');
      expect(find.text('Could not use the task database.'), findsOneWidget);

      tasks().broken = false;
      await press(tester, 'Try again');
      expect(find.text('Survivor'), findsOneWidget);
      expect(find.text('Could not use the task database.'), findsNothing);
    });

    testWidgets('retry saves what a failed write was saving, once', (
      tester,
    ) async {
      await open(tester, 'tasks');
      tasks().broken = true;
      await create(tester, 'Do not lose me');
      expect(find.text('Could not use the task database.'), findsOneWidget);

      tasks().broken = false;
      await press(tester, 'Try again');

      expect(find.text('Do not lose me'), findsOneWidget);
      expect(await tasks().all(), hasLength(1));
    });

    testWidgets('retry after a failed reload does not save twice', (
      tester,
    ) async {
      final store = _UnreadableTaskStore();
      taskStore = store;
      await open(tester, 'tasks');
      store.readsBroken = true;
      await create(tester, 'Only once');
      expect(find.text('Could not use the task database.'), findsOneWidget);

      store.readsBroken = false;
      await press(tester, 'Try again');

      expect(find.text('Only once'), findsOneWidget);
      expect(await store.all(), hasLength(1));
    });

    testWidgets('a failed delete does not claim success', (tester) async {
      await tasks().add('Stubborn', '');
      await open(tester, 'tasks');
      tasks().broken = true;

      await tapOn(tester, rowButton('Stubborn', 'Delete'));
      await press(tester, 'Yes');

      expect(find.text('Successfully deleted a task!'), findsNothing);
      expect(find.text('Could not use the task database.'), findsOneWidget);
    });

    testWidgets('leaving while the database is busy is safe', (tester) async {
      final gate = Completer<void>();
      tasks().gate = gate;
      await pumpFeature(tester, localDataFeatures.first, const Locale('en'));
      await tester.pump();
      expect(find.byType(CircularProgressIndicator), findsOneWidget);

      await tester.pumpWidget(const SizedBox());
      gate.complete();
      await tester.pump();

      expect(tester.takeException(), isNull);
    });

    testWidgets('a write that finishes after leaving is still saved', (
      tester,
    ) async {
      await open(tester, 'tasks');
      final gate = Completer<void>();
      tasks().gate = gate;
      await create(tester, 'Late');

      await tester.pumpWidget(const SizedBox());
      gate.complete();
      await tester.pump();

      expect(tester.takeException(), isNull);
      expect(await tasks().all(), hasLength(1));
    });
  });

  group('contacts', () {
    Future<void> addGroup(WidgetTester tester, String name) async {
      await enter(tester, 'contacts-group-name', name);
      await press(tester, 'Add Group');
    }

    testWidgets('adds, renames and clears groups', (tester) async {
      await open(tester, 'contacts');
      await press(tester, 'Groups');
      expect(find.text('No groups yet.'), findsOneWidget);

      await addGroup(tester, ' Family ');
      expect(find.text('Family'), findsOneWidget);
      expect(fieldText(tester, 'contacts-group-name'), '');

      await tapOn(tester, rowButton('Family', 'Edit'));
      expect(fieldText(tester, 'contacts-group-name'), 'Family');
      await press(tester, 'Clear');
      expect(fieldText(tester, 'contacts-group-name'), '');
      expect(find.text('Add Group'), findsOneWidget);

      await tapOn(tester, rowButton('Family', 'Edit'));
      await enter(tester, 'contacts-group-name', 'Home');
      await press(tester, 'Update Group');

      expect(find.text('Home'), findsOneWidget);
      expect(find.text('Family'), findsNothing);
      expect(find.text('Add Group'), findsOneWidget);
      expect((await contacts().groups()).single.name, 'Home');
    });

    testWidgets('an empty group name shows a message', (tester) async {
      await open(tester, 'contacts');
      await press(tester, 'Groups');

      await addGroup(tester, '  ');
      expect(find.text('Please enter a group name'), findsOneWidget);
      expect(await contacts().groups(), isEmpty);

      await addGroup(tester, 'Work');
      expect(find.text('Please enter a group name'), findsNothing);
    });

    testWidgets('deleting a group keeps its contacts and resets the form', (
      tester,
    ) async {
      final family = await contacts().addGroup('Family');
      await contacts().addContact((
        firstName: 'Ann',
        lastName: '',
        email: '',
        phone: '',
        groupId: family,
      ));
      await open(tester, 'contacts');
      expect(find.text('Family'), findsOneWidget);

      await press(tester, 'Groups');
      await tapOn(tester, rowButton('Family', 'Edit'));
      await tapOn(tester, rowButton('Family', 'Delete'));
      await press(tester, 'Cancel');
      expect(await contacts().groups(), hasLength(1));

      await tapOn(tester, rowButton('Family', 'Delete'));
      await tapOn(tester, find.widgetWithText(FilledButton, 'Delete'));

      expect(find.text('No groups yet.'), findsOneWidget);
      expect(find.text('Add Group'), findsOneWidget);
      expect(fieldText(tester, 'contacts-group-name'), '');

      await press(tester, 'Contacts');
      expect(find.text('Ann'), findsOneWidget);
      expect(find.text('No group'), findsOneWidget);
    });

    testWidgets('adds a contact in a group, edits it and deletes it', (
      tester,
    ) async {
      final family = await contacts().addGroup('Family');
      await open(tester, 'contacts');
      expect(find.text('No contacts yet.'), findsOneWidget);

      await press(tester, 'Add contact');
      await enter(tester, 'contacts-field-firstName', 'Ann');
      await enter(tester, 'contacts-field-lastName', 'Lee');
      await enter(tester, 'contacts-field-email', 'ann@example.com');
      await enter(tester, 'contacts-field-phone', '000 111');
      await tapOn(tester, find.byKey(const ValueKey('contacts-field-group')));
      await tester.tap(find.text('Family').last);
      await tester.pumpAndSettle();
      await press(tester, 'Save');

      expect(find.text('Ann Lee'), findsOneWidget);
      expect(find.text('Family\n000 111\nann@example.com'), findsOneWidget);
      expect((await contacts().contacts()).single.groupId, family);

      await tapOn(tester, rowButton('Ann Lee', 'Edit'));
      expect(fieldText(tester, 'contacts-field-email'), 'ann@example.com');
      await enter(tester, 'contacts-field-lastName', '');
      await tapOn(tester, find.byKey(const ValueKey('contacts-field-group')));
      await tester.tap(find.text('No group').last);
      await tester.pumpAndSettle();
      await press(tester, 'Save');

      expect(find.text('Ann'), findsOneWidget);
      expect((await contacts().contacts()).single.groupId, isNull);

      await tapOn(tester, rowButton('Ann', 'Delete'));
      await tapOn(tester, find.widgetWithText(FilledButton, 'Delete'));
      expect(find.text('No contacts yet.'), findsOneWidget);
      expect(await contacts().contacts(), isEmpty);
    });

    testWidgets('a contact needs a first name', (tester) async {
      await open(tester, 'contacts');
      await press(tester, 'Add contact');
      await enter(tester, 'contacts-field-lastName', 'Lee');
      await press(tester, 'Save');

      expect(find.text('Please enter a first name'), findsOneWidget);
      expect(await contacts().contacts(), isEmpty);
    });

    testWidgets('a database error can be retried', (tester) async {
      await contacts().addGroup('Family');
      contacts().broken = true;
      await open(tester, 'contacts');
      expect(find.text('Could not use the contact database.'), findsOneWidget);

      contacts().broken = false;
      await press(tester, 'Try again');
      await press(tester, 'Groups');
      expect(find.text('Family'), findsOneWidget);
    });

    testWidgets('retry keeps a group name whose save failed', (tester) async {
      await open(tester, 'contacts');
      await press(tester, 'Groups');
      contacts().broken = true;
      await addGroup(tester, 'Club');

      contacts().broken = false;
      await press(tester, 'Try again');

      expect(find.text('Club'), findsOneWidget);
      expect(await contacts().groups(), hasLength(1));
    });
  });

  group('inventory', () {
    testWidgets('shows the sample items once, also after reopening', (
      tester,
    ) async {
      await open(tester, 'inventory');
      expect(find.text('Item 1'), findsOneWidget);
      expect(find.text('Quantity: 2'), findsOneWidget);

      await disposeFeature(tester);
      await open(tester, 'inventory');
      expect(find.text('Item 1'), findsOneWidget);
      expect(find.text('Item 2'), findsOneWidget);
    });

    testWidgets('the add form is pre-filled like the one-tap original', (
      tester,
    ) async {
      await open(tester, 'inventory');
      await tapOn(tester, find.byType(FloatingActionButton));

      expect(fieldText(tester, 'inventory-field-name'), 'New Item');
      expect(fieldText(tester, 'inventory-field-quantity'), '3');
      await press(tester, 'Add Item');

      expect(find.text('New Item'), findsOneWidget);
      expect(find.text('Quantity: 3'), findsOneWidget);
    });

    testWidgets('bad input shows messages and saves nothing', (tester) async {
      await open(tester, 'inventory');
      await tapOn(tester, find.byType(FloatingActionButton));
      await enter(tester, 'inventory-field-name', ' ');
      for (final bad in ['', 'abc', '-5', '1.5', '99999999999999999999']) {
        await enter(tester, 'inventory-field-quantity', bad);
        await press(tester, 'Add Item');
        expect(find.text('Please enter a name'), findsOneWidget);
        expect(
          find.text('Enter a whole number from 0 to 1000000'),
          findsOneWidget,
          reason: '"$bad"',
        );
      }
      expect(await inventory().all(), hasLength(2));
      expect(tester.takeException(), isNull);
    });

    testWidgets('edits and deletes an item', (tester) async {
      await open(tester, 'inventory');

      await tapOn(tester, rowButton('Item 1', 'Edit'));
      await enter(tester, 'inventory-field-name', 'Bolt');
      await enter(tester, 'inventory-field-quantity', '40');
      await enter(tester, 'inventory-field-description', 'M4');
      await press(tester, 'Update Item');
      expect(find.text('Bolt'), findsOneWidget);
      expect(find.text('Quantity: 40\nM4'), findsOneWidget);

      await tapOn(tester, rowButton('Bolt', 'Delete'));
      await press(tester, 'Cancel');
      expect(find.text('Bolt'), findsOneWidget);
      await tapOn(tester, rowButton('Bolt', 'Delete'));
      await tapOn(tester, find.widgetWithText(FilledButton, 'Delete'));
      expect(find.text('Bolt'), findsNothing);
      expect(await inventory().all(), hasLength(1));
    });

    testWidgets('a database error can be retried', (tester) async {
      inventory().broken = true;
      await open(tester, 'inventory');
      expect(
        find.text('Could not use the inventory database.'),
        findsOneWidget,
      );

      inventory().broken = false;
      await press(tester, 'Try again');
      expect(find.text('Item 1'), findsOneWidget);
    });
  });

  group('Thai, long text and an open keyboard on a 360x640 screen', () {
    final long = 'ยาวมาก' * 200;

    testWidgets('tasks', (tester) async {
      await tasks().add(long.substring(0, 100), long.substring(0, 500));
      await open(tester, 'tasks', 'th');
      expect(find.text('งาน'), findsOneWidget);
      expect(tester.takeException(), isNull);

      await tapOn(tester, find.byType(FloatingActionButton));
      openKeyboard(tester);
      await tester.pumpAndSettle();
      await enter(tester, 'tasks-field-title', long);
      await enter(tester, 'tasks-field-description', long);
      expect(fieldText(tester, 'tasks-field-title').length, 100);
      expect(fieldText(tester, 'tasks-field-description').length, 500);
      await press(tester, 'สร้างใหม่');

      expect(await tasks().all(), hasLength(2));
      expect(find.text('Create New'), findsNothing);
      expect(tester.takeException(), isNull);
    });

    testWidgets('contacts', (tester) async {
      final group = await contacts().addGroup(long.substring(0, 60));
      await contacts().addContact((
        firstName: long.substring(0, 60),
        lastName: long.substring(0, 60),
        email: long.substring(0, 100),
        phone: '0' * 30,
        groupId: group,
      ));
      await open(tester, 'contacts', 'th');
      expect(find.text('Add contact'), findsNothing);
      expect(tester.takeException(), isNull);

      await press(tester, 'เพิ่มรายชื่อ');
      openKeyboard(tester);
      await tester.pumpAndSettle();
      await tapOn(tester, find.byKey(const ValueKey('contacts-field-group')));
      expect(tester.takeException(), isNull);
      await tester.tap(find.text(long.substring(0, 60)).last);
      await tester.pumpAndSettle();
      await enter(tester, 'contacts-field-firstName', long);
      await press(tester, 'บันทึก');
      expect(await contacts().contacts(), hasLength(2));

      await press(tester, 'กลุ่ม');
      await enter(tester, 'contacts-group-name', long);
      await press(tester, 'เพิ่มกลุ่ม');
      expect(await contacts().groups(), hasLength(2));
      expect(tester.takeException(), isNull);

      await tapOn(tester, find.byTooltip('ลบ').first);
      expect(tester.takeException(), isNull);
    });

    testWidgets('inventory', (tester) async {
      await inventory().add(long.substring(0, 100), 1000000, long);
      await open(tester, 'inventory', 'th');
      expect(find.textContaining('Quantity'), findsNothing);
      expect(tester.takeException(), isNull);

      await tapOn(tester, find.byType(FloatingActionButton));
      openKeyboard(tester);
      await tester.pumpAndSettle();
      expect(find.text('New Item'), findsNothing);
      await enter(tester, 'inventory-field-quantity', 'x');
      await press(tester, 'เพิ่มสิ่งของ');
      expect(find.textContaining('1000000'), findsWidgets);
      expect(tester.takeException(), isNull);
    });
  });
}
