import 'package:flutter_portfolio/features/tools/tools_features.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/pump_feature.dart';
import '../../support/test_overrides.dart';

void main() {
  setUp(installTestOverrides);

  Future<void> open(WidgetTester tester, String id, [String code = 'en']) =>
      pumpFeature(
        tester,
        toolFeatures.singleWhere((e) => e.id == id),
        Locale(code),
      );

  Future<void> enter(WidgetTester tester, String key, String text) async {
    final field = find.byKey(ValueKey(key));
    await tester.ensureVisible(field);
    await tester.enterText(field, text);
  }

  Future<void> press(WidgetTester tester, String label) async {
    final button = find.text(label);
    await tester.ensureVisible(button);
    await tester.pumpAndSettle();
    await tester.tap(button);
    await tester.pumpAndSettle();
  }

  void openKeyboard(WidgetTester tester) {
    tester.view.viewInsets = const FakeViewPadding(bottom: 300);
  }

  test('the four tool pages are registered with their sources', () {
    expect(toolFeatures.map((e) => e.id), ['bmr', 'spam', 'sorting', 'queue']);
    expect(toolFeatures.map((e) => e.sources), [
      ['app-main', 'appmain2', 'MYTDEE.dart'],
      ['f_spamdetector'],
      ['f_sortingalgorithms'],
      ['f_bst'],
    ]);
  });

  group('bmr', () {
    Future<void> fill(
      WidgetTester tester,
      String age,
      String weight,
      String height,
    ) async {
      await enter(tester, 'bmr-age', age);
      await enter(tester, 'bmr-weight', weight);
      await enter(tester, 'bmr-height', height);
    }

    testWidgets('shows BMR and TDEE for each gender', (tester) async {
      await open(tester, 'bmr');
      await fill(tester, '25', '70', '175');
      await press(tester, 'Calculate');
      expect(find.text('BMR: 1730.00 cal'), findsOneWidget);
      expect(find.text('TDEE: 2076.00 cal'), findsOneWidget);

      await tester.ensureVisible(find.text('Female'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Female'));
      await fill(tester, '30', '60', '165');
      await press(tester, 'Calculate');
      expect(find.text('BMR: 1387.00 cal'), findsOneWidget);
      expect(find.text('TDEE: 1664.40 cal'), findsOneWidget);
    });

    testWidgets('the chosen activity level changes TDEE', (tester) async {
      await open(tester, 'bmr');
      await fill(tester, '25', '70', '175');
      await press(tester, 'No Exercise');
      await tester.tap(find.text('Athlete (2 times/day)').last);
      await tester.pumpAndSettle();
      await press(tester, 'Calculate');
      expect(find.text('TDEE: 3287.00 cal'), findsOneWidget);
    });

    testWidgets('bad input shows a message instead of a result', (
      tester,
    ) async {
      await open(tester, 'bmr');
      await fill(tester, '25', '70', '175');
      await press(tester, 'Calculate');
      for (final bad in ['', 'abc', '-70', '1e300']) {
        await enter(tester, 'bmr-weight', bad);
        await press(tester, 'Calculate');
        expect(
          find.textContaining('Please fill all fields correctly.'),
          findsOneWidget,
          reason: '"$bad"',
        );
        expect(find.textContaining('BMR:'), findsNothing);
        expect(find.textContaining('TDEE:'), findsNothing);
      }
      await enter(tester, 'bmr-weight', '70');
      await press(tester, 'Calculate');
      expect(find.textContaining('Please fill all fields'), findsNothing);
      expect(find.text('BMR: 1730.00 cal'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('is in Thai and fits with the keyboard open', (tester) async {
      await open(tester, 'bmr', 'th');
      openKeyboard(tester);
      await tester.pumpAndSettle();
      expect(find.text('ชาย'), findsOneWidget);
      expect(find.text('ไม่ออกกำลังกาย'), findsOneWidget);
      await press(tester, 'คำนวณ');
      expect(find.textContaining('กรุณากรอกข้อมูลให้ถูกต้อง'), findsOneWidget);
      await fill(tester, '25', '70', '175');
      await press(tester, 'คำนวณ');
      expect(find.text('BMR: 1730.00 cal'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });

  group('spam', () {
    testWidgets('shows each verdict', (tester) async {
      await open(tester, 'spam');
      for (final MapEntry(key: message, value: verdict) in {
        'See you tomorrow': '✅ Not Spam',
        'Claim your free prize': '🚨 General Spam Detected!',
        'Please reset your password': '🚨 Phishing Spam Detected!',
      }.entries) {
        await enter(tester, 'spam-message', message);
        await press(tester, 'Check Spam');
        expect(find.text(verdict), findsOneWidget, reason: message);
        expect(find.text(message, findRichText: true), findsWidgets);
      }
    });

    testWidgets('highlights spam in red and phishing in blue', (tester) async {
      await open(tester, 'spam');
      await enter(tester, 'spam-message', 'Login now for a bonus');
      await press(tester, 'Check Spam');
      final text = tester.widget<Text>(
        find.byKey(const ValueKey('spam-highlight')),
      );
      final colors = <String, Color?>{};
      text.textSpan!.visitChildren((span) {
        if (span is TextSpan && span.text != null) {
          colors[span.text!] = span.style?.color;
        }
        return true;
      });
      expect(colors, {
        'Login now': Colors.blue,
        ' for a ': null,
        'bonus': Colors.red,
      });
    });

    testWidgets('asks for a message when empty or too long', (tester) async {
      await open(tester, 'spam');
      await enter(tester, 'spam-message', 'free');
      await press(tester, 'Check Spam');
      await enter(tester, 'spam-message', '   ');
      await press(tester, 'Check Spam');
      expect(find.text('Please enter a message.'), findsOneWidget);
      expect(find.textContaining('Detected'), findsNothing);

      await enter(tester, 'spam-message', 'a' * 5001);
      await press(tester, 'Check Spam');
      expect(
        find.text('The message is too long (5000 characters at most).'),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    });

    for (final (code, note, button, clean) in [
      (
        'en',
        'Only English wording is checked. Spam in other languages is not '
            'detected.',
        'Check Spam',
        '✅ Not Spam',
      ),
      (
        'th',
        'ตรวจเฉพาะถ้อยคำภาษาอังกฤษเท่านั้น ตรวจไม่พบสแปมในภาษาอื่น',
        'ตรวจสอบสแปม',
        '✅ ไม่ใช่สแปม',
      ),
    ]) {
      testWidgets('says that only English wording is checked ($code)', (
        tester,
      ) async {
        await open(tester, 'spam', code);
        await tester.pumpAndSettle();
        expect(find.text(note), findsOneWidget);

        // A Thai scam passes, so the note must stay next to the verdict.
        await enter(
          tester,
          'spam-message',
          'คุณได้รับเงินรางวัล กดลิงก์เพื่อยืนยันบัญชีด่วน',
        );
        await press(tester, button);
        expect(find.text(clean), findsOneWidget);
        expect(find.text(note), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('is in Thai and fits a long result with the keyboard open', (
      tester,
    ) async {
      await open(tester, 'spam', 'th');
      openKeyboard(tester);
      await tester.pumpAndSettle();
      await enter(tester, 'spam-message', 'free money ' * 200);
      await press(tester, 'ตรวจสอบสแปม');
      expect(find.text('🚨 พบสแปมทั่วไป!'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });

  group('sorting', () {
    List<int> bars(WidgetTester tester) => [
      for (var i = 0; i < 10; i++)
        int.parse(
          tester
              .widget<Text>(
                find.descendant(
                  of: find.byKey(ValueKey('sort-bar-$i')),
                  matching: find.byType(Text),
                ),
              )
              .data!,
        ),
    ];

    bool enabled(WidgetTester tester, String label) => tester
        .widget<ButtonStyleButton>(
          find.ancestor(
            of: find.text(label),
            matching: find.bySubtype<ButtonStyleButton>(),
          ),
        )
        .enabled;

    Future<void> choose(WidgetTester tester, String name) async {
      await tester.tap(find.byKey(const ValueKey('sort-algorithm')));
      await tester.pumpAndSettle();
      await tester.tap(find.text(name).last);
      await tester.pumpAndSettle();
    }

    for (final name in [
      'Insertion Sort',
      'Selection Sort',
      'Bubble Sort',
      'Merge Sort',
      'Quick Sort',
      'Heap Sort',
    ]) {
      testWidgets('$name animates to a sorted list, controls locked', (
        tester,
      ) async {
        await open(tester, 'sorting');
        await choose(tester, name);
        final before = bars(tester);

        await tester.tap(find.text('Start Sorting'));
        await tester.pump();
        expect(enabled(tester, 'Start Sorting'), isFalse);
        expect(enabled(tester, 'Generate Numbers'), isFalse);
        expect(
          tester
              .widget<DropdownButton<Object?>>(
                find.byWidgetPredicate((w) => w is DropdownButton),
              )
              .onChanged,
          isNull,
        );

        var frames = 0;
        while (!enabled(tester, 'Start Sorting') && frames < 500) {
          await tester.pump(const Duration(milliseconds: 600));
          frames++;
        }
        expect(enabled(tester, 'Generate Numbers'), isTrue);
        expect(bars(tester), [...before]..sort());
      });
    }

    testWidgets('leaving while sorting stops the animation', (tester) async {
      await open(tester, 'sorting');
      await tester.tap(find.text('Start Sorting'));
      await tester.pump(const Duration(milliseconds: 600));
      await tester.pumpWidget(const SizedBox());
      // The test fails by itself if a periodic timer is still pending.
      expect(tester.takeException(), isNull);
    });

    testWidgets('Generate Numbers gives new values from 0 to 99', (
      tester,
    ) async {
      await open(tester, 'sorting');
      final seen = <String>{bars(tester).join(',')};
      for (var i = 0; i < 3; i++) {
        await tester.tap(find.text('Generate Numbers'));
        await tester.pump();
        expect(bars(tester), everyElement(inInclusiveRange(0, 99)));
        seen.add(bars(tester).join(','));
      }
      expect(seen.length, greaterThan(1));
    });

    testWidgets('is in Thai', (tester) async {
      await open(tester, 'sorting', 'th');
      expect(find.text('เริ่มเรียงลำดับ'), findsOneWidget);
      expect(find.text('สุ่มตัวเลข'), findsOneWidget);
      expect(find.textContaining('เรียงแบบแทรก'), findsOneWidget);
    });
  });

  group('queue', () {
    String slot(WidgetTester tester, int index) => tester
        .widget<Text>(
          find.descendant(
            of: find.byKey(ValueKey('queue-slot-$index')),
            matching: find.byType(Text),
          ),
        )
        .data!;

    List<String> slots(WidgetTester tester) => [
      for (var i = 0; i < 5; i++) slot(tester, i),
    ];

    String input(WidgetTester tester) => tester
        .widget<TextField>(find.byKey(const ValueKey('queue-input')))
        .controller!
        .text;

    Future<void> enqueue(WidgetTester tester, String value) async {
      await enter(tester, 'queue-input', value);
      await press(tester, 'Enqueue');
    }

    testWidgets('fills, refuses when full, and wraps around', (tester) async {
      await open(tester, 'queue');
      for (var i = 1; i <= 5; i++) {
        await enqueue(tester, '$i');
      }
      expect(slots(tester), ['1', '2', '3', '4', '5']);
      expect(input(tester), isEmpty);

      await enqueue(tester, '6');
      expect(find.text('Queue is Full!'), findsOneWidget);
      expect(input(tester), '6', reason: 'a refused value is not thrown away');

      await press(tester, 'Dequeue');
      await press(tester, 'Enqueue');
      expect(slots(tester), ['6', '2', '3', '4', '5']);
      await disposeFeature(tester);
    });

    testWidgets('dequeue on an empty queue says so', (tester) async {
      await open(tester, 'queue');
      await press(tester, 'Dequeue');
      expect(find.text('Queue is Empty!'), findsOneWidget);
      await disposeFeature(tester);
    });

    testWidgets('bad input shows a message and adds nothing', (tester) async {
      await open(tester, 'queue');
      for (final MapEntry(key: bad, value: message) in {
        '': 'Please enter a number.',
        'abc': 'Enter a whole number from -999999 to 999999.',
        '1.5': 'Enter a whole number from -999999 to 999999.',
        '99999999999999999999': 'Enter a whole number from -999999 to 999999.',
      }.entries) {
        await enqueue(tester, bad);
        expect(find.text(message), findsOneWidget, reason: '"$bad"');
        expect(slots(tester), ['', '', '', '', '']);
      }
      expect(tester.takeException(), isNull);
      await disposeFeature(tester);
    });

    testWidgets('is in Thai and fits wide values with the keyboard open', (
      tester,
    ) async {
      await open(tester, 'queue', 'th');
      openKeyboard(tester);
      await tester.pumpAndSettle();
      await enter(tester, 'queue-input', '-999999');
      await press(tester, 'เพิ่มเข้าคิว');
      expect(slot(tester, 0), '-999999');
      await press(tester, 'นำออกจากคิว');
      await press(tester, 'นำออกจากคิว');
      expect(find.text('คิวว่าง!'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await disposeFeature(tester);
    });
  });
}
