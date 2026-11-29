import 'dart:async';

import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/l10n_ext.dart';
import 'basics_widgets.dart';
import 'sum_tab.dart';

class ClockPage extends StatelessWidget {
  const ClockPage({this.now = DateTime.now, super.key});

  /// Where the clock reads the time. Widget tests replace it.
  final DateTime Function() now;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BasicsTabsPage(
      title: l10n.basicsClockTitle,
      tabs: [
        (label: l10n.basicsClockTabClock, child: _ClockTab(now: now)),
        (label: l10n.basicsClockTabButton, child: const _ButtonTab()),
        (label: l10n.basicsClockTabAdd, child: const SumTab()),
      ],
    );
  }
}

class _ClockTab extends StatelessWidget {
  const _ClockTab({required this.now});

  final DateTime Function() now;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ExerciseBody(
      children: [
        for (final line in [
          l10n.basicsClockHello,
          l10n.basicsClockSecondText,
          l10n.basicsClockThirdText,
        ])
          Text(line, textAlign: TextAlign.center),
        const SizedBox(height: 12),
        _LiveClock(now: now),
      ],
    );
  }
}

/// The date and time, read again every second.
class _LiveClock extends StatefulWidget {
  const _LiveClock({required this.now});

  final DateTime Function() now;

  @override
  State<_LiveClock> createState() => _LiveClockState();
}

class _LiveClockState extends State<_LiveClock> {
  late DateTime _time = widget.now();
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (_) => setState(() => _time = widget.now()),
    );
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      DateFormat('yyyy-MM-dd HH:mm:ss').format(_time),
      textAlign: TextAlign.center,
      style: const TextStyle(fontSize: 24),
    );
  }
}

class _ButtonTab extends StatefulWidget {
  const _ButtonTab();

  @override
  State<_ButtonTab> createState() => _ButtonTabState();
}

class _ButtonTabState extends State<_ButtonTab> {
  int _counter = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ExerciseBody(
      children: [
        Text(l10n.basicsClockWelcome, textAlign: TextAlign.center),
        const SizedBox(height: 20),
        Text(l10n.basicsClockBuild, textAlign: TextAlign.center),
        const SizedBox(height: 20),
        Center(
          child: FilledButton(
            onPressed: () => setState(() => _counter++),
            child: Text(l10n.basicsClockPressMe),
          ),
        ),
        const SizedBox(height: 20),
        Text(l10n.basicsClockCounter('$_counter'), textAlign: TextAlign.center),
      ],
    );
  }
}
