enum SortAlgorithm { insertion, selection, bubble, merge, quick, heap }

/// One frame of the animation. [active] and [swapping] are highlighted bars.
class SortStep {
  const SortStep(this.values, {this.active, this.swapping});
  final List<int> values;
  final int? active;
  final int? swapping;
}

/// Sorts a copy of [input] and returns every frame, in order. The last frame is
/// the sorted list with nothing highlighted.
List<SortStep> sortSteps(SortAlgorithm algorithm, List<int> input) {
  final run = _SortRun([...input]);
  final last = input.length - 1;
  switch (algorithm) {
    case SortAlgorithm.insertion:
      run.insertion();
    case SortAlgorithm.selection:
      run.selection();
    case SortAlgorithm.bubble:
      run.bubble();
    case SortAlgorithm.merge:
      run.merge(0, last);
    case SortAlgorithm.quick:
      run.quick(0, last);
    case SortAlgorithm.heap:
      run.heap();
  }
  return [...run.steps, SortStep(List.unmodifiable(run.values))];
}

class _SortRun {
  _SortRun(this.values);

  final List<int> values;
  final List<SortStep> steps = [];

  // A highlight stays until an algorithm moves it, as in the original.
  int? active;
  int? swapping;

  void frame() => steps.add(
    SortStep(List.unmodifiable(values), active: active, swapping: swapping),
  );

  void swap(int a, int b) {
    final held = values[a];
    values[a] = values[b];
    values[b] = held;
  }

  void insertion() {
    for (var i = 1; i < values.length; i++) {
      final key = values[i];
      var j = i - 1;
      while (j >= 0 && values[j] > key) {
        values[j + 1] = values[j];
        active = j;
        swapping = j + 1;
        frame();
        j--;
      }
      values[j + 1] = key;
      frame();
    }
  }

  void selection() {
    for (var i = 0; i < values.length - 1; i++) {
      var min = i;
      for (var j = i + 1; j < values.length; j++) {
        active = j;
        frame();
        if (values[j] < values[min]) min = j;
      }
      if (min != i) {
        swap(i, min);
        swapping = min;
        frame();
      }
    }
  }

  void bubble() {
    for (var i = 0; i < values.length - 1; i++) {
      for (var j = 0; j < values.length - i - 1; j++) {
        active = j;
        swapping = j + 1;
        frame();
        if (values[j] > values[j + 1]) {
          swap(j, j + 1);
          frame();
        }
      }
    }
  }

  void merge(int left, int right) {
    if (left >= right) return;
    final mid = (left + right) ~/ 2;
    merge(left, mid);
    merge(mid + 1, right);

    final source = [...values];
    var i = left;
    var j = mid + 1;
    var k = left;
    while (i <= mid && j <= right) {
      active = k;
      frame();
      values[k++] = source[i] <= source[j] ? source[i++] : source[j++];
    }
    while (i <= mid) {
      values[k++] = source[i++];
    }
    while (j <= right) {
      values[k++] = source[j++];
    }
    frame();
  }

  void quick(int low, int high) {
    if (low >= high) return;
    final pivot = values[high];
    var i = low - 1;
    for (var j = low; j < high; j++) {
      active = j;
      frame();
      if (values[j] < pivot) swap(++i, j);
    }
    final split = i + 1;
    swap(split, high);
    swapping = split;
    frame();
    quick(low, split - 1);
    quick(split + 1, high);
  }

  void heap() {
    final length = values.length;
    for (var i = length ~/ 2 - 1; i >= 0; i--) {
      heapify(length, i);
    }
    for (var i = length - 1; i > 0; i--) {
      active = 0;
      swapping = i;
      frame();
      swap(0, i);
      heapify(i, 0);
    }
  }

  void heapify(int size, int root) {
    var largest = root;
    final left = 2 * root + 1;
    final right = 2 * root + 2;
    if (left < size && values[left] > values[largest]) largest = left;
    if (right < size && values[right] > values[largest]) largest = right;
    if (largest == root) return;
    active = root;
    swapping = largest;
    frame();
    swap(root, largest);
    heapify(size, largest);
  }
}
