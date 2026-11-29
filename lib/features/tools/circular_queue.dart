/// A fixed-size first-in, first-out queue that reuses freed slots.
class CircularQueue {
  CircularQueue(this.capacity) : _slots = List.filled(capacity, null);

  final int capacity;
  final List<int?> _slots;

  // Both are -1 while the queue is empty.
  int _front = -1;
  int _rear = -1;

  /// The storage positions; null marks a free slot.
  List<int?> get slots => List.unmodifiable(_slots);

  bool get isEmpty => _front == -1;
  bool get isFull => !isEmpty && (_rear + 1) % capacity == _front;

  /// Returns false, without changing anything, when the queue is full.
  bool enqueue(int value) {
    if (isFull) return false;
    if (isEmpty) _front = 0;
    _rear = (_rear + 1) % capacity;
    _slots[_rear] = value;
    return true;
  }

  /// Returns null when the queue is empty.
  int? dequeue() {
    if (isEmpty) return null;
    final value = _slots[_front];
    _slots[_front] = null;
    if (_front == _rear) {
      _front = _rear = -1;
    } else {
      _front = (_front + 1) % capacity;
    }
    return value;
  }
}

/// Largest value, either side of zero, that still reads well in a slot.
const int queueValueLimit = 999999;

/// A whole decimal number within [queueValueLimit], or null.
int? parseQueueValue(String text) {
  final trimmed = text.trim();
  if (!RegExp(r'^[+-]?\d+$').hasMatch(trimmed)) return null;
  final value = int.tryParse(trimmed);
  return value != null && value.abs() <= queueValueLimit ? value : null;
}
