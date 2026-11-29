import 'mock_network.dart';

/// Which prewritten reply to show. The texts are in the ARB files, so a reply
/// follows the app language.
enum AiReplyTopic {
  greeting,
  flutter,
  weather,
  food,
  study,
  generalA,
  generalB,
  generalC,
}

// English words are matched whole; Thai has no spaces between words.
final Map<AiReplyTopic, RegExp> _keywords = {
  AiReplyTopic.greeting: RegExp(r'\b(hello|hi|hey)\b|สวัสดี|หวัดดี'),
  AiReplyTopic.flutter: RegExp(r'\b(flutter|dart|widgets?)\b|ฟลัตเตอร์'),
  AiReplyTopic.weather: RegExp(r'\b(weather|rain|sunny)\b|อากาศ|ฝน'),
  AiReplyTopic.food: RegExp(r'\b(food|eat|cook|recipe)\b|อาหาร|กิน'),
  AiReplyTopic.study: RegExp(r'\b(study|exam|homework)\b|เรียน|สอบ'),
};

const List<AiReplyTopic> _general = [
  AiReplyTopic.generalA,
  AiReplyTopic.generalB,
  AiReplyTopic.generalC,
];

/// Chooses a reply from the words in [prompt]. No model is involved, and the
/// same prompt always gets the same reply.
AiReplyTopic pickReply(String prompt) {
  final text = prompt.trim().toLowerCase();
  for (final entry in _keywords.entries) {
    if (entry.value.hasMatch(text)) return entry.key;
  }
  final sum = text.codeUnits.fold(0, (total, unit) => total + unit);
  return _general[sum % _general.length];
}

abstract interface class AiTextService {
  MockNetwork get network;
  Future<AiReplyTopic> generate(String prompt);
}

class CannedAiTextService implements AiTextService {
  CannedAiTextService({MockNetwork? network})
    : network = network ?? MockNetwork();

  @override
  final MockNetwork network;

  @override
  Future<AiReplyTopic> generate(String prompt) =>
      network.send(() => pickReply(prompt));
}

/// The service the page uses. Widget tests replace it.
AiTextService aiTextService = CannedAiTextService();
