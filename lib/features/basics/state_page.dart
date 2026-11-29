import 'package:material_ui/material_ui.dart';

import '../../app/l10n_ext.dart';
import 'basics_widgets.dart';

class StatePage extends StatelessWidget {
  const StatePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BasicsTabsPage(
      title: l10n.basicsStateTitle,
      tabs: [
        (label: l10n.basicsStateTabCounter, child: const _CounterTab()),
        (
          label: l10n.basicsStateTabTwo,
          child: const ExerciseBody(children: [_TwoCounters(screen: 1)]),
        ),
      ],
    );
  }
}

class _CounterTab extends StatefulWidget {
  const _CounterTab();

  @override
  State<_CounterTab> createState() => _CounterTabState();
}

class _CounterTabState extends State<_CounterTab> {
  int _counter = 0;

  /// The counter never goes below zero.
  void _set(int value) => setState(() => _counter = value < 0 ? 0 : value);

  Widget _button(String name, String label, int Function() next) =>
      FilledButton.tonal(
        key: ValueKey('basicsState-$name'),
        onPressed: () => _set(next()),
        child: Text(label),
      );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    return ExerciseBody(
      children: [
        Text(
          l10n.basicsStateWelcome,
          textAlign: TextAlign.center,
          style: textTheme.titleLarge?.copyWith(
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        const SizedBox(height: 20),
        Text(l10n.basicsStatePressed, textAlign: TextAlign.center),
        Text(
          '$_counter',
          key: const ValueKey('basicsState-count'),
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 8,
          runSpacing: 8,
          children: [
            _button('add1', l10n.basicsStateAddOne, () => _counter + 1),
            _button('add2', l10n.basicsStateAddTwo, () => _counter + 2),
            _button('sub1', l10n.basicsStateSubtract, () => _counter - 1),
            _button('ten', l10n.basicsStateSetTen, () => 10),
            _button('reset', l10n.basicsStateReset, () => 0),
          ],
        ),
      ],
    );
  }
}

/// Two independent counters and the way to the next screen, which gets fresh
/// ones. There are three screens; the first is the tab.
class _TwoCounters extends StatelessWidget {
  const _TwoCounters({required this.screen});

  final int screen;

  void _open(BuildContext context, int next) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => _CounterScreen(screen: next)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      children: [
        if (screen > 1) Text(l10n.basicsStateScreenNumber('$screen')),
        const _CounterRow(number: 1),
        const SizedBox(height: 20),
        const _CounterRow(number: 2),
        const SizedBox(height: 20),
        if (screen == 1)
          FilledButton(
            onPressed: () => _open(context, 2),
            child: Text(l10n.basicsStateOpenScreen),
          ),
        if (screen == 2) ...[
          FilledButton(
            onPressed: () => _open(context, 3),
            child: Text(l10n.basicsStateThirdScreen),
          ),
          const SizedBox(height: 8),
        ],
        if (screen > 1)
          OutlinedButton(
            onPressed: () => popThisPage<void>(context),
            child: Text(l10n.basicsStateBack),
          ),
      ],
    );
  }
}

class _CounterScreen extends StatelessWidget {
  const _CounterScreen({required this.screen});

  final int screen;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.basicsStateScreenTitle)),
      body: ExerciseBody(children: [_TwoCounters(screen: screen)]),
    );
  }
}

class _CounterRow extends StatefulWidget {
  const _CounterRow({required this.number});

  final int number;

  @override
  State<_CounterRow> createState() => _CounterRowState();
}

class _CounterRowState extends State<_CounterRow> {
  int _counter = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      children: [
        Text(
          l10n.basicsStateCounterValue('${widget.number}', '$_counter'),
          style: const TextStyle(fontSize: 24),
        ),
        const SizedBox(height: 10),
        IconButton.filled(
          key: ValueKey('basicsState-counterAdd-${widget.number}'),
          icon: const Icon(Icons.add),
          tooltip: l10n.basicsStateCounterAdd('${widget.number}'),
          onPressed: () => setState(() => _counter++),
        ),
      ],
    );
  }
}
