import 'package:flutter_portfolio/app/widgets.dart';
import 'package:flutter_portfolio/features/mock_api/mock_api_features.dart';
import 'package:flutter_portfolio/features/mock_api/rest_task_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/pump_feature.dart';
import '../../support/test_overrides.dart';

void main() {
  setUp(installTestOverrides);

  Future<void> open(
    WidgetTester tester,
    String id, [
    String code = 'en',
  ]) async {
    await pumpFeature(
      tester,
      mockApiFeatures.singleWhere((e) => e.id == id),
      Locale(code),
    );
    await tester.pumpAndSettle();
  }

  Future<void> tapOn(WidgetTester tester, Finder finder) async {
    // Only scroll when needed: ensureVisible also scrolls a TabBarView
    // sideways, which would start loading the next tab.
    if (finder.hitTestable().evaluate().isEmpty) {
      await tester.ensureVisible(finder);
      await tester.pumpAndSettle();
    }
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Future<void> press(WidgetTester tester, String text) =>
      tapOn(tester, find.text(text));

  Future<void> enter(WidgetTester tester, String key, String text) async {
    final field = find.byKey(ValueKey(key));
    await tester.ensureVisible(field);
    await tester.enterText(field, text);
    await tester.pumpAndSettle();
  }

  Future<void> back(WidgetTester tester) =>
      tapOn(tester, find.byType(BackButton));

  /// The list of a task server, read without the mock delay getting in the way.
  Future<List<RestTask>> serverTasks(WidgetTester tester) async {
    final future = restTaskRepository.list();
    await tester.pump(testRequestDelay);
    return future;
  }

  group('restTasks', () {
    testWidgets('shows a spinner, then the list and the mock banner', (
      tester,
    ) async {
      await pumpFeature(
        tester,
        mockApiFeatures.singleWhere((e) => e.id == 'restTasks'),
        const Locale('en'),
      );
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      await tester.pumpAndSettle();
      expect(find.text('Prepare presentation'), findsOneWidget);
      expect(find.byType(MockDataBanner), findsOneWidget);
    });

    testWidgets('a row opens the detail with every field', (tester) async {
      await open(tester, 'restTasks');
      await press(tester, 'Prepare presentation');

      expect(find.text('Task Detail'), findsOneWidget);
      expect(find.byType(MockDataBanner), findsOneWidget);
      for (final line in [
        'Title: Prepare presentation',
        'Description: Slides for the mobile programming class.',
        'First Name: Alex',
        'Last Name: Example',
        'Email: alex@example.com',
        'Phone: 000-000-0001',
        'Group: Group A',
      ]) {
        expect(find.text(line), findsOneWidget);
      }
    });

    testWidgets('insert checks the title, then adds the task', (tester) async {
      await open(tester, 'restTasks');
      await tapOn(tester, find.byType(FloatingActionButton));
      expect(find.byType(MockDataBanner), findsOneWidget);

      await enter(tester, 'restTasks-field-title', '   ');
      await press(tester, 'Create new');
      expect(find.text('Please enter a title'), findsOneWidget);

      await enter(tester, 'restTasks-field-title', '  Buy paper ');
      await enter(tester, 'restTasks-field-group', 'Group C');
      await press(tester, 'Create new');

      expect(find.text('Buy paper'), findsOneWidget);
      final added = (await serverTasks(tester)).last;
      expect(added.title, 'Buy paper');
      expect(added.group, 'Group C');
    });

    testWidgets('update saves the change and shows it', (tester) async {
      await open(tester, 'restTasks');
      await press(tester, 'Prepare presentation');
      await tapOn(tester, find.byType(FloatingActionButton));

      await enter(tester, 'restTasks-field-title', 'Rehearse talk');
      await press(tester, 'Update');

      expect(find.text('Title: Rehearse talk'), findsOneWidget);
      expect(find.text('First Name: Alex'), findsOneWidget);
      await back(tester);
      expect(find.text('Rehearse talk'), findsOneWidget);
      expect(find.text('Prepare presentation'), findsNothing);
    });

    testWidgets('delete asks first, then removes the task', (tester) async {
      await open(tester, 'restTasks');
      await press(tester, 'Prepare presentation');

      await tapOn(tester, find.byTooltip('Delete'));
      await press(tester, 'Cancel');
      expect(find.text('Task Detail'), findsOneWidget);

      await tapOn(tester, find.byTooltip('Delete'));
      await press(tester, 'Yes');

      expect(find.text('Task Detail'), findsNothing);
      expect(find.text('Prepare presentation'), findsNothing);
      expect(find.text('Task deleted.'), findsOneWidget);
    });

    testWidgets('a simulated failure shows an error that Retry clears', (
      tester,
    ) async {
      await open(tester, 'restTasks');
      await press(tester, 'Fail next request');
      await tapOn(tester, find.byTooltip('Reload'));

      expect(find.text('The request failed.'), findsOneWidget);
      expect(
        tester.widget<FilterChip>(find.byType(FilterChip)).selected,
        isFalse,
      );

      await press(tester, 'Try again');
      expect(find.text('Prepare presentation'), findsOneWidget);
    });

    testWidgets('a failed insert keeps the text and adds the task once', (
      tester,
    ) async {
      await open(tester, 'restTasks');
      await press(tester, 'Fail next request');
      await tapOn(tester, find.byType(FloatingActionButton));
      await enter(tester, 'restTasks-field-title', 'Buy paper');
      await press(tester, 'Create new');

      expect(find.textContaining('Could not save the task.'), findsOneWidget);
      expect(find.text('Buy paper'), findsOneWidget);

      await press(tester, 'Create new');
      final titles = (await serverTasks(tester)).map((t) => t.title);
      expect(titles.where((t) => t == 'Buy paper'), hasLength(1));
    });

    testWidgets('a second tap while saving does not insert twice', (
      tester,
    ) async {
      await open(tester, 'restTasks');
      await tapOn(tester, find.byType(FloatingActionButton));
      await enter(tester, 'restTasks-field-title', 'Buy paper');
      final button = find.byKey(const ValueKey('restTasks-submit'));
      await tester.ensureVisible(button);
      await tester.pumpAndSettle();
      await tester.tap(button);
      await tester.pump();
      await tester.tap(button, warnIfMissed: false);
      await tester.pumpAndSettle();

      final titles = (await serverTasks(tester)).map((t) => t.title);
      expect(titles.where((t) => t == 'Buy paper'), hasLength(1));
    });

    testWidgets('a failed detail request can be retried', (tester) async {
      await open(tester, 'restTasks');
      await press(tester, 'Fail next request');
      await press(tester, 'Prepare presentation');

      expect(find.text('The request failed.'), findsOneWidget);
      expect(find.byTooltip('Delete'), findsNothing);
      await press(tester, 'Try again');
      expect(find.text('First Name: Alex'), findsOneWidget);
    });

    testWidgets('a failed delete keeps the task', (tester) async {
      await open(tester, 'restTasks');
      await press(tester, 'Prepare presentation');
      restTaskRepository.network.failNext.value = true;
      await tapOn(tester, find.byTooltip('Delete'));
      await press(tester, 'Yes');

      expect(find.text('Could not delete the task.'), findsOneWidget);
      expect(find.text('First Name: Alex'), findsOneWidget);
      expect((await serverTasks(tester)).first.title, 'Prepare presentation');
    });

    testWidgets('the items tab lists the second API and can fail too', (
      tester,
    ) async {
      await open(tester, 'restTasks');
      await press(tester, 'Items');
      expect(find.text('Notebook'), findsOneWidget);
      expect(find.byType(FloatingActionButton), findsNothing);

      await press(tester, 'Fail next request');
      await tapOn(tester, find.byTooltip('Reload'));
      expect(find.text('The request failed.'), findsOneWidget);
      await press(tester, 'Try again');
      expect(find.text('Notebook'), findsOneWidget);
    });

    testWidgets('leaving during any request is safe', (tester) async {
      await pumpFeature(
        tester,
        mockApiFeatures.singleWhere((e) => e.id == 'restTasks'),
        const Locale('en'),
      );
      await disposeFeature(tester);
      expect(tester.takeException(), isNull);

      await open(tester, 'restTasks');
      await tapOn(tester, find.byType(FloatingActionButton));
      await enter(tester, 'restTasks-field-title', 'Buy paper');
      await tester.ensureVisible(find.text('Create new'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Create new'));
      await tester.pump();
      await tester.tap(find.byType(BackButton));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      // Only the form was closed, and the list shows what the server saved.
      expect(find.text('REST Tasks'), findsOneWidget);
      expect(find.text('Buy paper'), findsOneWidget);
    });

    for (final code in ['en', 'th']) {
      testWidgets('the form fits above an open keyboard ($code)', (
        tester,
      ) async {
        await open(tester, 'restTasks', code);
        await tapOn(tester, find.byType(FloatingActionButton));
        tester.view.viewInsets = const FakeViewPadding(bottom: 300);
        await tester.pumpAndSettle();
        await enter(tester, 'restTasks-field-group', 'x' * 500);
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('the whole flow is translated', (tester) async {
      await open(tester, 'restTasks', 'th');
      expect(find.text('จำลองคำขอล้มเหลว'), findsOneWidget);
      await press(tester, 'Prepare presentation');
      expect(find.text('รายละเอียดงาน'), findsOneWidget);
      expect(find.text('ชื่อ: Alex'), findsOneWidget);
    });
  });

  group('albums', () {
    testWidgets('lists albums with covers drawn on the device', (tester) async {
      await open(tester, 'albums');
      expect(find.text('Morning Light'), findsOneWidget);
      expect(find.byType(MockDataBanner), findsOneWidget);
      expect(find.byKey(const ValueKey('albums-cover-1')), findsOneWidget);
      expect(find.byType(Image), findsNothing);
      await tester.scrollUntilVisible(find.text('City Lamps'), 200);
      expect(tester.takeException(), isNull);
    });

    testWidgets('a failed load can be retried', (tester) async {
      await open(tester, 'albums');
      await press(tester, 'Fail next request');
      await tapOn(tester, find.byTooltip('Reload'));
      expect(find.text('Failed to load albums.'), findsOneWidget);
      await press(tester, 'Try again');
      expect(find.text('Morning Light'), findsOneWidget);
    });

    testWidgets('leaving while loading is safe', (tester) async {
      await pumpFeature(
        tester,
        mockApiFeatures.singleWhere((e) => e.id == 'albums'),
        const Locale('en'),
      );
      await disposeFeature(tester);
      expect(tester.takeException(), isNull);
    });
  });

  group('aiText', () {
    Future<void> ask(
      WidgetTester tester,
      String prompt, [
      String button = 'Generate',
    ]) async {
      await enter(tester, 'aiText-prompt', prompt);
      await press(tester, button);
    }

    testWidgets('says the replies are samples', (tester) async {
      await open(tester, 'aiText');
      expect(find.textContaining('No AI model is used.'), findsOneWidget);
      expect(find.byType(MockDataBanner), findsOneWidget);
    });

    testWidgets('an empty prompt sends nothing', (tester) async {
      await open(tester, 'aiText');
      await ask(tester, '   ');
      expect(find.text('Please enter a prompt.'), findsOneWidget);
      expect(find.text('Sample reply'), findsNothing);
    });

    testWidgets('a prompt gets the same sample reply each time', (
      tester,
    ) async {
      await open(tester, 'aiText');
      await ask(tester, 'hello');
      final reply = find.textContaining('Hello! This is a sample reply');
      expect(reply, findsOneWidget);
      await ask(tester, 'hello');
      expect(reply, findsOneWidget);
    });

    testWidgets('the keyboard action also sends, with a spinner', (
      tester,
    ) async {
      await open(tester, 'aiText');
      await enter(tester, 'aiText-prompt', 'hello');
      await tester.testTextInput.receiveAction(TextInputAction.send);
      await tester.pump();
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(
        tester
            .widget<FilledButton>(find.byKey(const ValueKey('aiText-generate')))
            .onPressed,
        isNull,
      );
      await tester.pumpAndSettle();
      expect(find.text('Sample reply'), findsOneWidget);
    });

    testWidgets('a failure shows an error and Retry sends the same prompt', (
      tester,
    ) async {
      await open(tester, 'aiText');
      await press(tester, 'Fail next request');
      await ask(tester, 'hello');
      expect(find.text('Failed to generate text.'), findsOneWidget);
      await press(tester, 'Try again');
      expect(
        find.textContaining('Hello! This is a sample reply'),
        findsOneWidget,
      );
    });

    testWidgets('replies are in Thai in a Thai app', (tester) async {
      await open(tester, 'aiText', 'th');
      await ask(tester, 'สวัสดี', 'สร้างข้อความ');
      expect(find.textContaining('นี่คือคำตอบตัวอย่าง'), findsOneWidget);
    });

    for (final code in ['en', 'th']) {
      testWidgets('long input fits above an open keyboard ($code)', (
        tester,
      ) async {
        await open(tester, 'aiText', code);
        tester.view.viewInsets = const FakeViewPadding(bottom: 300);
        await tester.pumpAndSettle();
        await enter(tester, 'aiText-prompt', 'word ' * 400);
        await tapOn(tester, find.byKey(const ValueKey('aiText-generate')));
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('leaving while generating is safe', (tester) async {
      await open(tester, 'aiText');
      await enter(tester, 'aiText-prompt', 'hello');
      await tester.tap(find.byKey(const ValueKey('aiText-generate')));
      await tester.pump();
      await disposeFeature(tester);
      expect(tester.takeException(), isNull);
    });
  });
}
