import 'package:flutter_portfolio/features/mock_api/mock_network.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('a request returns the handler result after the delay', () async {
    final network = MockNetwork(delay: const Duration(milliseconds: 30));
    final watch = Stopwatch()..start();
    expect(await network.send(() => 7), 7);
    // Timers may fire a little early on some hosts.
    expect(watch.elapsedMilliseconds, greaterThanOrEqualTo(20));
  });

  test('an armed failure fails exactly one request', () async {
    final network = MockNetwork(delay: Duration.zero);
    var handled = 0;
    network.failNext.value = true;

    await expectLater(
      network.send(() => ++handled),
      throwsA(isA<MockRequestException>()),
    );
    expect(handled, 0, reason: 'a failed request must not reach the server');
    expect(network.failNext.value, isFalse);
    expect(await network.send(() => ++handled), 1);
  });

  // Pages send their first request while the widget tree is being built, when
  // a listener must not be told to rebuild.
  test('starting a request tells listeners only afterwards', () async {
    final network = MockNetwork(delay: Duration.zero);
    network.failNext.value = true;
    final seen = <bool>[];
    network.failNext.addListener(() => seen.add(network.failNext.value));

    final request = network.send(() => 1);

    expect(seen, isEmpty);
    expect(network.failNext.value, isFalse, reason: 'already used up');
    await expectLater(request, throwsA(isA<MockRequestException>()));
    expect(seen, [false]);
  });

  test('the failure goes to the request that starts next', () async {
    final network = MockNetwork(delay: const Duration(milliseconds: 5));
    final inFlight = network.send(() => 'first');
    network.failNext.value = true;
    final next = network.send(() => 'second');

    expect(await inFlight, 'first');
    await expectLater(next, throwsA(isA<MockRequestException>()));
  });
}
