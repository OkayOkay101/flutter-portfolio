import 'spam_keywords.dart';

/// The longest message the page accepts.
const int spamMessageLimit = 5000;

enum SpamVerdict { notSpam, spam, phishing }

enum SegmentKind { normal, spam, phishing }

/// A piece of the checked message, in its original order and spelling.
class MessageSegment {
  const MessageSegment(this.text, this.kind);
  final String text;
  final SegmentKind kind;
}

class SpamAnalysis {
  const SpamAnalysis(this.verdict, this.segments);
  final SpamVerdict verdict;
  final List<MessageSegment> segments;
}

// Phishing phrases match from the start of a word, so "verify your accounts"
// still counts. Spam keywords must match whole words.
final List<RegExp> _phishingPatterns = _patterns(
  phishingKeywords,
  wholeWord: false,
);
final List<RegExp> _spamPatterns = _patterns(spamKeywords, wholeWord: true);

/// Longest first, so "limited time offer" wins over "offer".
List<RegExp> _patterns(List<String> keywords, {required bool wholeWord}) {
  const wordCharacter = '[A-Za-z0-9-]';
  final sorted = [...keywords]..sort((a, b) => b.length.compareTo(a.length));
  return [
    for (final keyword in sorted)
      RegExp(
        '(?<!$wordCharacter)'
        '${keyword.split(' ').map(RegExp.escape).join(r'\s+')}'
        '${wholeWord ? '(?!$wordCharacter)' : ''}',
        caseSensitive: false,
      ),
  ];
}

typedef _Range = ({int start, int end, SegmentKind kind});

SpamAnalysis analyzeMessage(String message) {
  // Same length as the message, so match positions still line up.
  final text = message.replaceAll('’', "'");
  final found = <_Range>[];

  void claim(List<RegExp> patterns, SegmentKind kind) {
    for (final pattern in patterns) {
      for (final match in pattern.allMatches(text)) {
        final overlaps = found.any(
          (r) => match.start < r.end && r.start < match.end,
        );
        if (!overlaps) {
          found.add((start: match.start, end: match.end, kind: kind));
        }
      }
    }
  }

  // Phishing goes first: spam words inside a phishing phrase do not count.
  claim(_phishingPatterns, SegmentKind.phishing);
  claim(_spamPatterns, SegmentKind.spam);
  found.sort((a, b) => a.start.compareTo(b.start));

  final segments = <MessageSegment>[];
  var position = 0;
  void add(int end, SegmentKind kind) {
    if (end > position) {
      segments.add(MessageSegment(message.substring(position, end), kind));
      position = end;
    }
  }

  for (final range in found) {
    add(range.start, SegmentKind.normal);
    add(range.end, range.kind);
  }
  add(message.length, SegmentKind.normal);

  bool has(SegmentKind kind) => found.any((r) => r.kind == kind);
  final verdict = has(SegmentKind.phishing)
      ? SpamVerdict.phishing
      : has(SegmentKind.spam)
      ? SpamVerdict.spam
      : SpamVerdict.notSpam;
  return SpamAnalysis(verdict, segments);
}
