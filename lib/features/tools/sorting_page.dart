import 'dart:async';
import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../../app/l10n_ext.dart';
import '../../l10n/app_localizations.dart';
import 'sorting_logic.dart';

const _frameTime = Duration(milliseconds: 600);
const _barCount = 10;
const _barLimit = 100; // Values are below this.
const _barBaseHeight = 20.0;

String _algorithmName(AppLocalizations l10n, SortAlgorithm algorithm) =>
    switch (algorithm) {
      SortAlgorithm.insertion => l10n.sortingInsertion,
      SortAlgorithm.selection => l10n.sortingSelection,
      SortAlgorithm.bubble => l10n.sortingBubble,
      SortAlgorithm.merge => l10n.sortingMerge,
      SortAlgorithm.quick => l10n.sortingQuick,
      SortAlgorithm.heap => l10n.sortingHeap,
    };

class SortingPage extends StatefulWidget {
  const SortingPage({super.key});

  @override
  State<SortingPage> createState() => _SortingPageState();
}

class _SortingPageState extends State<SortingPage> {
  final _random = Random();

  SortAlgorithm _algorithm = SortAlgorithm.insertion;
  late SortStep _step = _randomNumbers();

  /// Non-null while an animation is running.
  Timer? _timer;

  bool get _sorting => _timer != null;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  SortStep _randomNumbers() =>
      SortStep(List.generate(_barCount, (_) => _random.nextInt(_barLimit)));

  void _start() {
    final steps = sortSteps(_algorithm, _step.values);
    var next = 0;
    setState(() {
      _step = steps[next++];
      if (next == steps.length) return;
      _timer = Timer.periodic(_frameTime, (timer) {
        setState(() {
          _step = steps[next++];
          if (next == steps.length) {
            timer.cancel();
            _timer = null;
          }
        });
      });
    });
  }

  Widget _bar(int index) {
    final color = index == _step.active
        ? Colors.red
        : index == _step.swapping
        ? Colors.green
        : Colors.blue;
    final value = _step.values[index];
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 2),
        child: AnimatedContainer(
          key: ValueKey('sort-bar-$index'),
          duration: _frameTime,
          height: _barBaseHeight + value,
          color: color,
          alignment: Alignment.bottomCenter,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              '$value',
              style: const TextStyle(color: Colors.white, fontSize: 16),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.sortingTitle)),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              DropdownButton<SortAlgorithm>(
                key: const ValueKey('sort-algorithm'),
                value: _algorithm,
                isExpanded: true,
                onChanged: _sorting
                    ? null
                    : (value) => setState(() => _algorithm = value!),
                items: [
                  for (final algorithm in SortAlgorithm.values)
                    DropdownMenuItem(
                      value: algorithm,
                      child: Text(
                        _algorithmName(l10n, algorithm),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: _barBaseHeight + _barLimit,
                child: Row(
                  children: [for (var i = 0; i < _barCount; i++) _bar(i)],
                ),
              ),
              const SizedBox(height: 16),
              FilledButton.tonal(
                onPressed: _sorting
                    ? null
                    : () => setState(() => _step = _randomNumbers()),
                child: Text(l10n.sortingGenerate),
              ),
              const SizedBox(height: 8),
              FilledButton(
                onPressed: _sorting ? null : _start,
                child: Text(l10n.sortingStart),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
