import 'package:flutter_portfolio/features/basics/forms_logic.dart';
import 'package:flutter_portfolio/features/basics/html_document.dart';
import 'package:flutter_portfolio/features/basics/layout_logic.dart';
import 'package:flutter_portfolio/features/basics/saved_inputs.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('layout breakpoints', () {
    test('up to 500 wide shows two columns', () {
      expect(columnsForWidth(0), 2);
      expect(columnsForWidth(360), 2);
      expect(columnsForWidth(500), 2);
    });

    test('above 500 and below 700 shows three columns', () {
      expect(columnsForWidth(500.5), 3);
      expect(columnsForWidth(699.9), 3);
    });

    test('700 and wider shows five columns', () {
      expect(columnsForWidth(700), 5);
      expect(columnsForWidth(1200), 5);
    });

    test('the grid holds six boxes, or ten in five columns', () {
      expect(gridRows(2), [
        [1, 2],
        [3, 4],
        [5, 6],
      ]);
      expect(gridRows(3), [
        [1, 2, 3],
        [4, 5, 6],
      ]);
      expect(gridRows(5), [
        [1, 2, 3, 4, 5],
        [6, 7, 8, 9, 10],
      ]);
    });
  });

  group('whole numbers to add', () {
    test('accepts zero up to one billion, ignoring outer spaces', () {
      expect(parseAddend('0'), 0);
      expect(parseAddend(' 42 '), 42);
      expect(parseAddend('1000000000'), 1000000000);
    });

    test('rejects empty, non-numeric, negative and huge text', () {
      for (final text in [
        '',
        '   ',
        'abc',
        '1.5',
        '0x10',
        '+3',
        '-1',
        '1000000001',
        '99999999999999999999999999',
      ]) {
        expect(parseAddend(text), isNull, reason: '"$text"');
      }
    });
  });

  group('contact checks', () {
    test('an email needs one @ and a dot in the domain', () {
      expect(isEmail('sample@example.com'), isTrue);
      expect(isEmail(' sample@example.com '), isTrue);
      for (final text in [
        '',
        'sample',
        'sample@',
        'a@b',
        'a b@c.com',
        '@c.d',
      ]) {
        expect(isEmail(text), isFalse, reason: '"$text"');
      }
    });

    test('a phone number has 6 to 15 digits', () {
      expect(isPhone('000-000-0000'), isTrue);
      expect(isPhone('+00 000 000 000'), isTrue);
      for (final text in ['', '12345', '0000000000000000', 'phone', '------']) {
        expect(isPhone(text), isFalse, reason: '"$text"');
      }
    });
  });

  group('demo login', () {
    test('accepts exactly the demo account', () {
      expect(isDemoLogin(demoUsername, demoPassword), isTrue);
    });

    test('rejects anything else', () {
      expect(isDemoLogin(demoUsername, 'wrong'), isFalse);
      expect(isDemoLogin('wrong', demoPassword), isFalse);
      expect(isDemoLogin(demoUsername.toUpperCase(), demoPassword), isFalse);
      expect(isDemoLogin('', ''), isFalse);
    });
  });

  group('saved inputs', () {
    test('are empty when nothing was saved', () async {
      SharedPreferences.setMockInitialValues({});
      expect(await loadSavedInputs(), isEmpty);
    });

    test('come back in order after being stored', () async {
      SharedPreferences.setMockInitialValues({});
      await storeSavedInputs(['first', 'สอง "quoted" \\ back']);
      expect(await loadSavedInputs(), ['first', 'สอง "quoted" \\ back']);
    });

    test('unreadable stored data counts as empty', () async {
      for (final Object stored in ['not json', '{"a":1}', '[1,2]', 5]) {
        SharedPreferences.setMockInitialValues({savedInputsKey: stored});
        expect(await loadSavedInputs(), isEmpty, reason: '$stored');
      }
    });
  });

  group('local HTML document', () {
    String paragraph(String html) =>
        RegExp(r'<p id="text">(.*?)</p>', dotAll: true).firstMatch(html)![1]!;

    test('puts the text in the paragraph', () {
      expect(paragraph(buildTextDocument('Hello, World!')), 'Hello, World!');
    });

    test('escapes markup, so typed tags are only text', () {
      final html = buildTextDocument('<script>alert("x")</script> & \'q\'');
      expect(html, isNot(contains('<script')));
      expect(
        paragraph(html),
        '&lt;script&gt;alert(&quot;x&quot;)&lt;&#47;script&gt; '
        '&amp; &#39;q&#39;',
      );
    });

    test('text cannot close the paragraph and start a tag', () {
      final html = buildTextDocument('</p><img src=x onerror=alert(1)>');
      expect(html, isNot(contains('<img')));
      expect('</p>'.allMatches(html).length, 1);
    });

    test('keeps Thai text and declares UTF-8', () {
      final html = buildTextDocument('สวัสดี');
      expect(paragraph(html), 'สวัสดี');
      expect(html, contains('<meta charset="utf-8">'));
    });

    test('forbids scripts and every outside resource', () {
      final html = buildTextDocument('x');
      expect(html, contains("default-src 'none'; style-src 'unsafe-inline'"));
      expect(html, isNot(contains('<script')));
      expect(html, isNot(contains('http:')));
      expect(html, isNot(contains('https:')));
    });
  });
}
