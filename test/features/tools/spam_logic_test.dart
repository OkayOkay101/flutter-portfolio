import 'package:flutter_portfolio/features/tools/spam_logic.dart';
import 'package:flutter_test/flutter_test.dart';

List<String> textsOf(SpamAnalysis analysis, SegmentKind kind) => [
  for (final segment in analysis.segments)
    if (segment.kind == kind) segment.text,
];

String rebuild(SpamAnalysis analysis) =>
    analysis.segments.map((s) => s.text).join();

void main() {
  test('an ordinary message is not spam', () {
    final analysis = analyzeMessage('See you at lunch tomorrow');
    expect(analysis.verdict, SpamVerdict.notSpam);
    expect(textsOf(analysis, SegmentKind.spam), isEmpty);
    expect(textsOf(analysis, SegmentKind.phishing), isEmpty);
  });

  test('a single spam word is flagged', () {
    final analysis = analyzeMessage('You can WIN today');
    expect(analysis.verdict, SpamVerdict.spam);
    expect(textsOf(analysis, SegmentKind.spam), ['WIN']);
  });

  test('a phishing phrase outranks spam words', () {
    final analysis = analyzeMessage(
      'Please Verify Your Account to get a bonus',
    );
    expect(analysis.verdict, SpamVerdict.phishing);
    expect(textsOf(analysis, SegmentKind.phishing), ['Verify Your Account']);
    expect(textsOf(analysis, SegmentKind.spam), ['bonus']);
  });

  test('spam words inside a phishing phrase are not counted twice', () {
    final analysis = analyzeMessage('bank account verification');
    expect(analysis.verdict, SpamVerdict.phishing);
    expect(textsOf(analysis, SegmentKind.spam), isEmpty);
  });

  test('punctuation next to a keyword does not hide it', () {
    final analysis = analyzeMessage('Free! (bonus)');
    expect(textsOf(analysis, SegmentKind.spam), ['Free', 'bonus']);
  });

  test('keywords of several words are found, longest first', () {
    final analysis = analyzeMessage('A limited time offer\nclick  here');
    expect(textsOf(analysis, SegmentKind.spam), [
      'limited time offer',
      'click  here',
    ]);
  });

  test('keywords written with capitals in the list are found', () {
    final analysis = analyzeMessage('join our vip access');
    expect(textsOf(analysis, SegmentKind.spam), contains('vip access'));
  });

  test('a curly apostrophe matches a straight one', () {
    final analysis = analyzeMessage('Don’t miss out');
    expect(textsOf(analysis, SegmentKind.spam), ['Don’t miss out']);
  });

  test('a keyword inside a longer word does not match', () {
    for (final message in ['window', 'carefree', 'sugar-free', 'winter']) {
      expect(
        analyzeMessage(message).verdict,
        SpamVerdict.notSpam,
        reason: message,
      );
    }
  });

  test('a phishing phrase may have a suffix but not a prefix', () {
    expect(
      analyzeMessage('verify your accounts').verdict,
      SpamVerdict.phishing,
    );
    expect(
      analyzeMessage('transaction required').verdict,
      isNot(SpamVerdict.phishing),
    );
  });

  test('segments rebuild the message in its original order and case', () {
    const message = 'Hi Bob,  FREE gift!\nPlease Login Now. ขอบคุณ';
    expect(rebuild(analyzeMessage(message)), message);
  });

  test('every occurrence is highlighted', () {
    final analysis = analyzeMessage('cash and cash');
    expect(textsOf(analysis, SegmentKind.spam), ['cash', 'cash']);
  });

  test('an empty message has no segments', () {
    final analysis = analyzeMessage('');
    expect(analysis.verdict, SpamVerdict.notSpam);
    expect(analysis.segments, isEmpty);
  });
}
