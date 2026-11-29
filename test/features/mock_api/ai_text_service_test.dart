import 'package:flutter_portfolio/features/mock_api/ai_text_service.dart';
import 'package:flutter_portfolio/features/mock_api/mock_network.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('keywords pick a topic in English and Thai', () {
    expect(pickReply('Hello there'), AiReplyTopic.greeting);
    expect(pickReply('สวัสดีครับ'), AiReplyTopic.greeting);
    expect(pickReply('What is FLUTTER?'), AiReplyTopic.flutter);
    expect(pickReply('weather today'), AiReplyTopic.weather);
    expect(pickReply('อากาศวันนี้'), AiReplyTopic.weather);
    expect(pickReply('any food ideas'), AiReplyTopic.food);
    expect(pickReply('แนะนำอาหาร'), AiReplyTopic.food);
    expect(pickReply('help me study'), AiReplyTopic.study);
    expect(pickReply('อ่านหนังสือสอบ'), AiReplyTopic.study);
  });

  test('English keywords only match whole words', () {
    // "this" and "think" contain "hi".
    expect(pickReply('think about this'), isNot(AiReplyTopic.greeting));
  });

  test('other prompts always get the same general reply', () {
    const general = [
      AiReplyTopic.generalA,
      AiReplyTopic.generalB,
      AiReplyTopic.generalC,
    ];
    final first = pickReply('purple elephants');
    expect(general, contains(first));
    expect(pickReply('purple elephants'), first);
    expect(pickReply('  Purple Elephants  '), first);
    expect({for (var i = 0; i < 30; i++) pickReply('q$i')}, general.toSet());
  });

  test('a huge prompt is answered without throwing', () {
    expect(() => pickReply('x' * 100000), returnsNormally);
  });

  test('generate fails once when asked, then answers on retry', () async {
    final service = CannedAiTextService(
      network: MockNetwork(delay: Duration.zero),
    )..network.failNext.value = true;

    await expectLater(
      service.generate('hello'),
      throwsA(isA<MockRequestException>()),
    );
    expect(await service.generate('hello'), AiReplyTopic.greeting);
  });
}
