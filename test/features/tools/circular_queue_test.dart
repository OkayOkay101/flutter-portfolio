import 'package:flutter_portfolio/features/tools/circular_queue.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  CircularQueue filled() {
    final queue = CircularQueue(5);
    for (var i = 1; i <= 5; i++) {
      queue.enqueue(i);
    }
    return queue;
  }

  test('starts empty', () {
    final queue = CircularQueue(5);
    expect(queue.isEmpty, isTrue);
    expect(queue.isFull, isFalse);
    expect(queue.slots, [null, null, null, null, null]);
  });

  test('dequeue on an empty queue returns null', () {
    final queue = CircularQueue(5);
    expect(queue.dequeue(), isNull);
    expect(queue.isEmpty, isTrue);
  });

  test('is full after capacity values and refuses more', () {
    final queue = filled();
    expect(queue.isFull, isTrue);
    expect(queue.enqueue(6), isFalse);
    expect(queue.slots, [1, 2, 3, 4, 5]);
  });

  test('removes values first in, first out', () {
    final queue = filled();
    expect(queue.dequeue(), 1);
    expect(queue.dequeue(), 2);
    expect(queue.slots, [null, null, 3, 4, 5]);
  });

  test('the rear wraps around to the freed slots', () {
    final queue = filled()
      ..dequeue()
      ..dequeue();
    expect(queue.enqueue(6), isTrue);
    expect(queue.enqueue(7), isTrue);
    expect(queue.slots, [6, 7, 3, 4, 5]);
    expect(queue.isFull, isTrue);
    expect(queue.enqueue(8), isFalse);
    expect([for (var i = 0; i < 5; i++) queue.dequeue()], [3, 4, 5, 6, 7]);
    expect(queue.isEmpty, isTrue);
  });

  test('emptying the queue starts again at the first slot', () {
    final queue = CircularQueue(5)
      ..enqueue(1)
      ..enqueue(2)
      ..dequeue()
      ..dequeue()
      ..enqueue(3);
    expect(queue.slots, [3, null, null, null, null]);
  });

  test('slots cannot be changed from outside', () {
    expect(() => CircularQueue(5).slots[0] = 1, throwsUnsupportedError);
  });

  group('parseQueueValue', () {
    test('accepts integers, including negative ones', () {
      expect(parseQueueValue(' 42 '), 42);
      expect(parseQueueValue('-7'), -7);
      expect(parseQueueValue('999999'), 999999);
      expect(parseQueueValue('-999999'), -999999);
    });

    test('rejects empty, non-integer and huge input', () {
      for (final bad in [
        '',
        '  ',
        'abc',
        '1.5',
        '-',
        '1000000',
        '-1000000',
        '99999999999999999999',
        '0x10',
      ]) {
        expect(parseQueueValue(bad), isNull, reason: '"$bad"');
      }
    });
  });
}
