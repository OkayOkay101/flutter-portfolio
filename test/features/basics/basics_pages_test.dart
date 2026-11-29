import 'package:flutter_portfolio/app/feature.dart';
import 'package:flutter_portfolio/app/registry.dart';
import 'package:flutter_portfolio/features/basics/clock_page.dart';
import 'package:flutter_portfolio/features/basics/forms_logic.dart';
import 'package:flutter_portfolio/features/basics/saved_inputs.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../support/pump_feature.dart';
import '../../support/test_overrides.dart';

FeatureEntry _entry(String id) => featureRegistry.firstWhere((e) => e.id == id);

Future<void> _open(WidgetTester tester, String id, {String code = 'en'}) async {
  await pumpFeature(tester, _entry(id), Locale(code));
  await tester.pumpAndSettle();
}

/// Uses a screen of [size] instead of the small phone [pumpFeature] sets up.
Future<void> _resize(WidgetTester tester, Size size) async {
  tester.view.physicalSize = size;
  await tester.pumpAndSettle();
}

Future<void> _tap(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

Future<void> _tapText(WidgetTester tester, String text) =>
    _tap(tester, find.text(text));

Future<void> _tapKey(WidgetTester tester, String key) =>
    _tap(tester, find.byKey(ValueKey(key)));

Future<void> _tapButton(WidgetTester tester, String label) => _tap(
  tester,
  find.ancestor(
    of: find.text(label),
    matching: find.byWidgetPredicate((w) => w is ButtonStyleButton),
  ),
);

Future<void> _openTab(WidgetTester tester, String label) =>
    _tap(tester, find.widgetWithText(Tab, label));

Future<void> _type(WidgetTester tester, String key, String text) async {
  final field = find.byKey(ValueKey(key));
  await tester.ensureVisible(field);
  await tester.pumpAndSettle();
  await tester.enterText(field, text);
  await tester.pump();
}

String _textOf(WidgetTester tester, String key) =>
    tester.widget<Text>(find.byKey(ValueKey(key))).data!;

String _fieldText(WidgetTester tester, String key) => tester
    .widget<EditableText>(
      find.descendant(
        of: find.byKey(ValueKey(key)),
        matching: find.byType(EditableText),
      ),
    )
    .controller
    .text;

Rect _rect(WidgetTester tester, String key) =>
    tester.getRect(find.byKey(ValueKey(key)));

void main() {
  setUp(installTestOverrides);

  group('basicsState', () {
    testWidgets('the counter adds, subtracts, jumps to ten and resets', (
      tester,
    ) async {
      await _open(tester, 'basicsState');
      String count() => _textOf(tester, 'basicsState-count');
      expect(count(), '0');
      await _tapKey(tester, 'basicsState-add1');
      expect(count(), '1');
      await _tapKey(tester, 'basicsState-add2');
      expect(count(), '3');
      await _tapKey(tester, 'basicsState-sub1');
      expect(count(), '2');
      await _tapKey(tester, 'basicsState-ten');
      expect(count(), '10');
      await _tapKey(tester, 'basicsState-reset');
      expect(count(), '0');
      await _tapKey(tester, 'basicsState-sub1');
      expect(count(), '0', reason: 'it never goes below zero');
    });

    testWidgets('two counters keep separate counts', (tester) async {
      await _open(tester, 'basicsState');
      await _openTab(tester, 'Two counters');
      await _tapKey(tester, 'basicsState-counterAdd-1');
      await _tapKey(tester, 'basicsState-counterAdd-1');
      await _tapKey(tester, 'basicsState-counterAdd-2');
      expect(find.text('Counter 1: 2'), findsOneWidget);
      expect(find.text('Counter 2: 1'), findsOneWidget);
    });

    testWidgets('each new screen has fresh counters; going back keeps old '
        'ones', (tester) async {
      await _open(tester, 'basicsState');
      await _openTab(tester, 'Two counters');
      await _tapKey(tester, 'basicsState-counterAdd-1');

      await _tapButton(tester, 'Open another screen');
      expect(find.text('WOWZERS'), findsOneWidget);
      expect(find.text('Screen 2'), findsOneWidget);
      expect(find.text('Counter 1: 0'), findsOneWidget);
      await _tapKey(tester, 'basicsState-counterAdd-2');

      await _tapButton(tester, 'Go to screen 3');
      expect(find.text('Screen 3'), findsOneWidget);
      expect(find.text('Counter 2: 0'), findsOneWidget);
      expect(find.text('Go to screen 3'), findsNothing);

      await _tapButton(tester, 'Go back');
      expect(find.text('Screen 2'), findsOneWidget);
      expect(find.text('Counter 2: 1'), findsOneWidget);

      await _tapButton(tester, 'Go back');
      expect(find.text('Counter 1: 1'), findsOneWidget);
    });

    testWidgets('counts survive switching tabs', (tester) async {
      await _open(tester, 'basicsState');
      await _tapKey(tester, 'basicsState-add2');
      await _openTab(tester, 'Two counters');
      await _openTab(tester, 'Counter');
      expect(_textOf(tester, 'basicsState-count'), '2');
    });
  });

  group('basicsLayout', () {
    testWidgets('MediaQuery shows the size and a box 80% as wide', (
      tester,
    ) async {
      await _open(tester, 'basicsLayout');
      expect(
        find.text('Width: 360.00\nHeight: 640.00\nOrientation: portrait'),
        findsOneWidget,
      );
      expect(_rect(tester, 'basicsLayout-wideBox').width, 288);

      await _resize(tester, const Size(640, 360));
      expect(
        find.text('Width: 640.00\nHeight: 360.00\nOrientation: landscape'),
        findsOneWidget,
      );
      expect(_rect(tester, 'basicsLayout-wideBox').width, 512);
      expect(tester.takeException(), isNull);
    });

    testWidgets('OrientationBuilder changes the arrangement', (tester) async {
      await _open(tester, 'basicsLayout');
      await _openTab(tester, 'Orientation');
      expect(find.text('Portrait Layout'), findsOneWidget);
      expect(find.byIcon(Icons.phone_android), findsOneWidget);
      var one = _rect(tester, 'basicsLayout-turnBox-1');
      var two = _rect(tester, 'basicsLayout-turnBox-2');
      expect(one.size, const Size(300, 150));
      expect(two.top, greaterThan(one.bottom));

      await _resize(tester, const Size(640, 360));
      expect(find.text('Landscape Layout'), findsOneWidget);
      expect(find.byIcon(Icons.tablet_android), findsOneWidget);
      one = _rect(tester, 'basicsLayout-turnBox-1');
      two = _rect(tester, 'basicsLayout-turnBox-2');
      expect(one.size, const Size(150, 300));
      expect(two.left, greaterThan(one.right));
      expect(tester.takeException(), isNull);
    });

    testWidgets('LayoutBuilder uses 2, 3 or 5 columns without overflow', (
      tester,
    ) async {
      await _open(tester, 'basicsLayout');
      await _openTab(tester, 'Breakpoints');
      bool sameRow(int a, int b) =>
          _rect(tester, 'basicsLayout-gridBox-$a').top ==
          _rect(tester, 'basicsLayout-gridBox-$b').top;

      expect(find.text('Available width 360: 2 columns'), findsOneWidget);
      expect(sameRow(1, 2), isTrue);
      expect(sameRow(2, 3), isFalse);
      expect(find.text('Six'), findsOneWidget);
      expect(find.text('Seven'), findsNothing);

      await _resize(tester, const Size(600, 640));
      expect(find.text('Available width 600: 3 columns'), findsOneWidget);
      expect(sameRow(1, 3), isTrue);
      expect(sameRow(3, 4), isFalse);

      // The original overflowed between 700 and 740 wide.
      await _resize(tester, const Size(700, 640));
      expect(find.text('Available width 700: 5 columns'), findsOneWidget);
      expect(sameRow(1, 5), isTrue);
      expect(sameRow(5, 6), isFalse);
      expect(find.text('Ten'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('OverflowBar stacks its icons only when they do not fit', (
      tester,
    ) async {
      await _open(tester, 'basicsLayout');
      await _openTab(tester, 'OverflowBar');
      Offset centre(IconData icon) => tester.getCenter(find.byIcon(icon));
      expect(centre(Icons.favorite).dy, greaterThan(centre(Icons.star).dy));
      expect(find.byIcon(Icons.home), findsOneWidget);
      // Five 150 px icons are taller than the screen; the original overflowed.
      expect(tester.takeException(), isNull);

      await _resize(tester, const Size(900, 640));
      expect(centre(Icons.home).dy, centre(Icons.star).dy);
      expect(centre(Icons.home).dx, greaterThan(centre(Icons.star).dx));
    });
  });

  group('basicsNavigation', () {
    testWidgets('pushes the second screen and pops back', (tester) async {
      await _open(tester, 'basicsNavigation');
      await _tapButton(tester, 'Go to second screen');
      expect(find.text('Second Screen'), findsOneWidget);
      await _tapButton(tester, 'Go back to first screen');
      expect(find.text('Second Screen'), findsNothing);
      expect(find.text('Go to second screen'), findsOneWidget);
    });

    testWidgets('the drawer closes and reports the chosen item', (
      tester,
    ) async {
      await _open(tester, 'basicsNavigation');
      await _tap(tester, find.byType(EndDrawerButton));
      expect(find.text('Drawer Header'), findsOneWidget);
      await _tapText(tester, 'Item 2');
      expect(find.text('Drawer Header'), findsNothing);
      expect(find.text('Last menu choice: Item 2'), findsOneWidget);
    });

    Future<void> fillPerson(WidgetTester tester) async {
      await _openTab(tester, 'Pass data');
      await _type(tester, 'basicsNavigation-firstName', 'Sample');
      await _type(tester, 'basicsNavigation-lastName', 'Surname');
      await _type(tester, 'basicsNavigation-email', 'sample@example.com');
      await _type(tester, 'basicsNavigation-phone', '000-000-0000');
      await _tapButton(tester, 'Send data');
    }

    testWidgets('an empty or malformed form is not sent', (tester) async {
      await _open(tester, 'basicsNavigation');
      await _openTab(tester, 'Pass data');
      await _tapButton(tester, 'Send data');
      for (final message in [
        'Please enter a first name',
        'Please enter a last name',
        'Please enter an email address',
        'Please enter a phone number',
      ]) {
        expect(find.text(message), findsOneWidget);
      }
      expect(find.text('Page two'), findsNothing);

      await _type(tester, 'basicsNavigation-email', 'sample');
      await _type(tester, 'basicsNavigation-phone', 'abc');
      await _tapButton(tester, 'Send data');
      expect(find.text('Enter a valid email address'), findsOneWidget);
      expect(
        find.text('Enter a phone number with 6 to 15 digits'),
        findsOneWidget,
      );
      expect(find.text('Page two'), findsNothing);
    });

    testWidgets('the typed data reaches page two and its reply comes back', (
      tester,
    ) async {
      await _open(tester, 'basicsNavigation');
      await fillPerson(tester);
      expect(find.text('Page two'), findsOneWidget);
      for (final line in [
        'First name: Sample',
        'Last name: Surname',
        'Email: sample@example.com',
        'Phone: 000-000-0000',
      ]) {
        expect(find.text(line), findsOneWidget);
      }

      await _tapButton(tester, 'Send back');
      expect(find.text('Please type a reply'), findsOneWidget);
      expect(find.text('Page two'), findsOneWidget);

      await _type(tester, 'basicsNavigation-reply', ' Received ');
      await _tapButton(tester, 'Send back');
      expect(find.text('Page two'), findsNothing);
      expect(find.text('Reply from page two: Received'), findsOneWidget);
      expect(find.text('First name: Sample'), findsOneWidget);
    });

    testWidgets('leaving page two with Back returns no reply', (tester) async {
      await _open(tester, 'basicsNavigation');
      await fillPerson(tester);
      await _tap(tester, find.byType(BackButton));
      expect(find.text('Page two closed without a reply'), findsOneWidget);
    });
  });

  group('basicsForms', () {
    testWidgets('submitted text is shown and Clear removes it', (tester) async {
      await _open(tester, 'basicsForms');
      await _tapButton(tester, 'Submit');
      expect(find.text('Please enter some text'), findsOneWidget);

      await _type(tester, 'basicsForms-echo', 'hello');
      await _tapButton(tester, 'Submit');
      expect(find.text('Please enter some text'), findsNothing);
      expect(find.text('You entered: hello'), findsOneWidget);

      await _tapButton(tester, 'Clear');
      expect(find.text('You entered: '), findsOneWidget);
      expect(_fieldText(tester, 'basicsForms-echo'), isEmpty);
    });

    testWidgets('saved input is listed and persists', (tester) async {
      await _open(tester, 'basicsForms');
      await _openTab(tester, 'Saved list');
      expect(find.text('No items saved yet!'), findsOneWidget);
      await _type(tester, 'basicsForms-saveInput', '   ');
      await _tapButton(tester, 'Save');
      expect(find.text('Please enter something to save'), findsOneWidget);
      expect(find.text('No items saved yet!'), findsOneWidget);

      await _type(tester, 'basicsForms-saveInput', '  first note ');
      await _tapButton(tester, 'Save');
      await _type(tester, 'basicsForms-saveInput', 'second note');
      await _tapButton(tester, 'Save');
      expect(find.text('first note'), findsOneWidget);
      expect(find.text('second note'), findsOneWidget);
      expect(_fieldText(tester, 'basicsForms-saveInput'), isEmpty);
      expect(await loadSavedInputs(), ['first note', 'second note']);

      await disposeFeature(tester);
      await _open(tester, 'basicsForms');
      await _openTab(tester, 'Saved list');
      expect(find.text('first note'), findsOneWidget);
      expect(find.text('second note'), findsOneWidget);
      expect(find.text('No items saved yet!'), findsNothing);
    });

    testWidgets('the clear icon empties the field', (tester) async {
      await _open(tester, 'basicsForms');
      await _openTab(tester, 'Saved list');
      await _type(tester, 'basicsForms-saveInput', 'draft');
      await _tap(tester, find.byIcon(Icons.clear));
      expect(_fieldText(tester, 'basicsForms-saveInput'), isEmpty);
    });

    testWidgets('damaged saved data opens as an empty list', (tester) async {
      SharedPreferences.setMockInitialValues({savedInputsKey: 'not json'});
      await _open(tester, 'basicsForms');
      await _openTab(tester, 'Saved list');
      expect(find.text('No items saved yet!'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    Future<void> logIn(WidgetTester tester, String name, String secret) async {
      await _type(tester, 'basicsForms-username', name);
      await _type(tester, 'basicsForms-password', secret);
      await _tapButton(tester, 'Login');
    }

    testWidgets('the demo account is shown and empty fields are reported', (
      tester,
    ) async {
      await _open(tester, 'basicsForms');
      await _openTab(tester, 'Login');
      expect(
        find.text(
          'Demo account. Username: $demoUsername  Password: $demoPassword',
        ),
        findsOneWidget,
      );
      await _tapButton(tester, 'Login');
      expect(find.text('Please enter a username'), findsOneWidget);
      expect(find.text('Please enter a password'), findsOneWidget);
    });

    testWidgets('a wrong password does not log in', (tester) async {
      await _open(tester, 'basicsForms');
      await _openTab(tester, 'Login');
      await logIn(tester, demoUsername, 'wrong');
      expect(find.text('Invalid username or password!'), findsOneWidget);
      expect(find.text('Welcome, $demoUsername'), findsNothing);
    });

    testWidgets('the demo account logs in, and logout clears the form', (
      tester,
    ) async {
      await _open(tester, 'basicsForms');
      await _openTab(tester, 'Login');
      final obscured = tester.widget<EditableText>(
        find.descendant(
          of: find.byKey(const ValueKey('basicsForms-password')),
          matching: find.byType(EditableText),
        ),
      );
      expect(obscured.obscureText, isTrue);

      await logIn(tester, demoUsername, demoPassword);
      expect(find.text('Welcome, $demoUsername'), findsOneWidget);
      expect(find.text('You are logged in as $demoUsername'), findsOneWidget);

      await _tapButton(tester, 'Logout');
      expect(find.text('Welcome, $demoUsername'), findsNothing);
      expect(_fieldText(tester, 'basicsForms-username'), isEmpty);
      expect(_fieldText(tester, 'basicsForms-password'), isEmpty);
    });

    testWidgets('contact info is validated and then shown', (tester) async {
      await _open(tester, 'basicsForms');
      await _openTab(tester, 'Contact info');
      await _tapButton(tester, 'Show info');
      expect(find.text('Please enter an email address'), findsOneWidget);
      expect(find.text('Please enter a name'), findsOneWidget);
      expect(find.text('Please enter a phone number'), findsOneWidget);
      expect(
        find.byKey(const ValueKey('basicsForms-infoResult')),
        findsNothing,
      );

      await _type(tester, 'basicsForms-infoEmail', 'sample@example.com');
      await _type(tester, 'basicsForms-infoName', 'Sample Name');
      await _type(tester, 'basicsForms-infoPhone', '000-000-0000');
      await _tapButton(tester, 'Show info');
      expect(
        _textOf(tester, 'basicsForms-infoResult'),
        'Email: sample@example.com\nName: Sample Name\nPhone: 000-000-0000',
      );
    });
  });

  group('basicsClock', () {
    var time = DateTime(2026, 1, 2, 3, 4, 5);

    Future<void> openClock(WidgetTester tester) async {
      time = DateTime(2026, 1, 2, 3, 4, 5);
      final entry = _entry('basicsClock');
      await pumpFeature(
        tester,
        FeatureEntry(
          id: entry.id,
          category: entry.category,
          icon: entry.icon,
          title: entry.title,
          summary: entry.summary,
          sources: entry.sources,
          builder: (_) => ClockPage(now: () => time),
        ),
        const Locale('en'),
      );
      await tester.pumpAndSettle();
    }

    testWidgets('the clock ticks every second and stops with the page', (
      tester,
    ) async {
      await openClock(tester);
      expect(find.text('2026-01-02 03:04:05'), findsOneWidget);
      time = DateTime(2026, 1, 2, 3, 4, 6);
      await tester.pump(const Duration(seconds: 1));
      expect(find.text('2026-01-02 03:04:06'), findsOneWidget);
      // The test framework fails if a timer is still running afterwards.
      await tester.pumpWidget(const SizedBox());
      expect(tester.takeException(), isNull);
    });

    testWidgets('Press Me counts, also after switching tabs', (tester) async {
      await openClock(tester);
      await _openTab(tester, 'Button');
      expect(find.text('Counter: 0'), findsOneWidget);
      await _tapButton(tester, 'Press Me');
      await _tapButton(tester, 'Press Me');
      expect(find.text('Counter: 2'), findsOneWidget);
      await _openTab(tester, 'Clock');
      await _openTab(tester, 'Button');
      expect(find.text('Counter: 2'), findsOneWidget);
      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('typed text joins live and whole numbers are added', (
      tester,
    ) async {
      await openClock(tester);
      await _openTab(tester, 'Type and add');
      await _type(tester, 'basicsClock-input1', '10');
      await _type(tester, 'basicsClock-input2', '20');
      await _type(tester, 'basicsClock-input3', '3');
      expect(_textOf(tester, 'basicsClock-joined'), '10203');
      await _tapButton(tester, 'Press me!');
      expect(_textOf(tester, 'basicsClock-sum'), 'Sum: 33');
      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('anything but a whole number in range is reported', (
      tester,
    ) async {
      await openClock(tester);
      await _openTab(tester, 'Type and add');
      const message = 'Enter a whole number from 0 to 1,000,000,000';
      await _tapButton(tester, 'Press me!');
      expect(find.text(message), findsNWidgets(3));

      for (final bad in ['abc', '-1', '99999999999999999999']) {
        await _type(tester, 'basicsClock-input1', '1');
        await _type(tester, 'basicsClock-input2', '2');
        await _type(tester, 'basicsClock-input3', '3');
        await _tapButton(tester, 'Press me!');
        expect(_textOf(tester, 'basicsClock-sum'), 'Sum: 6');
        await _type(tester, 'basicsClock-input2', bad);
        await _tapButton(tester, 'Press me!');
        expect(find.text(message), findsOneWidget, reason: bad);
        expect(_textOf(tester, 'basicsClock-sum'), 'Sum: -', reason: bad);
      }
      await tester.pumpWidget(const SizedBox());
    });
  });

  group('basicsHtml', () {
    String html(WidgetTester tester) =>
        tester.widget<FakeHtmlView>(find.byType(FakeHtmlView)).html;

    testWidgets('starts with the greeting in each language', (tester) async {
      await _open(tester, 'basicsHtml');
      expect(html(tester), contains('<p id="text">Hello, World!</p>'));
      await disposeFeature(tester);
      await _open(tester, 'basicsHtml', code: 'th');
      expect(html(tester), contains('<p id="text">สวัสดีชาวโลก!</p>'));
    });

    testWidgets('typed text is escaped before it is rendered', (tester) async {
      await _open(tester, 'basicsHtml');
      await _type(tester, 'basicsHtml-input', "<img src=x> & 'quote'");
      await _tapButton(tester, 'Change Text');
      expect(
        html(tester),
        contains('<p id="text">&lt;img src=x&gt; &amp; &#39;quote&#39;</p>'),
      );
      expect(html(tester), isNot(contains('<img')));
    });

    testWidgets('empty text is reported and the page is left alone', (
      tester,
    ) async {
      await _open(tester, 'basicsHtml');
      await _type(tester, 'basicsHtml-input', '   ');
      await _tapButton(tester, 'Change Text');
      expect(find.text('Please enter some text'), findsOneWidget);
      expect(html(tester), contains('<p id="text">Hello, World!</p>'));
    });

    testWidgets('very long text is cut to 200 characters', (tester) async {
      await _open(tester, 'basicsHtml');
      await _type(tester, 'basicsHtml-input', 'a' * 5000);
      await _tapButton(tester, 'Change Text');
      expect(html(tester), contains('<p id="text">${'a' * 200}</p>'));
    });
  });

  group('every tab on a small screen', () {
    const pages = {
      'basicsState': 2,
      'basicsLayout': 4,
      'basicsNavigation': 2,
      'basicsForms': 4,
      'basicsClock': 3,
      'basicsHtml': 0,
    };

    for (final MapEntry(key: id, value: count) in pages.entries) {
      for (final code in ['en', 'th']) {
        testWidgets('$id has no overflow, with or without keyboard ($code)', (
          tester,
        ) async {
          await _open(tester, id, code: code);
          expect(find.byType(Tab), findsNWidgets(count));
          for (var i = 0; i < (count == 0 ? 1 : count); i++) {
            if (count > 0) await _tap(tester, find.byType(Tab).at(i));
            expect(tester.takeException(), isNull, reason: 'tab $i');
            tester.view.viewInsets = const FakeViewPadding(bottom: 300);
            await tester.pumpAndSettle();
            expect(tester.takeException(), isNull, reason: 'keyboard, tab $i');
            tester.view.resetViewInsets();
            await tester.pumpAndSettle();
          }
          await disposeFeature(tester);
          expect(tester.takeException(), isNull);
        });
      }
    }
  });
}
