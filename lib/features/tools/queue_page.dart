import 'package:material_ui/material_ui.dart';

import '../../app/l10n_ext.dart';
import 'circular_queue.dart';

class QueuePage extends StatefulWidget {
  const QueuePage({super.key});

  @override
  State<QueuePage> createState() => _QueuePageState();
}

class _QueuePageState extends State<QueuePage> {
  final _queue = CircularQueue(5);
  final _input = TextEditingController();

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  void _showMessage(String message) {
    // Replace the current message so quick taps do not queue up old ones.
    ScaffoldMessenger.of(context)
      ..removeCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(message), duration: const Duration(seconds: 1)),
      );
  }

  void _enqueue() {
    final l10n = context.l10n;
    if (_input.text.trim().isEmpty) {
      _showMessage(l10n.queueEnterNumber);
      return;
    }
    final value = parseQueueValue(_input.text);
    if (value == null) {
      _showMessage(l10n.queueInvalidNumber(-queueValueLimit, queueValueLimit));
    } else if (_queue.isFull) {
      _showMessage(l10n.queueFull);
    } else {
      setState(() => _queue.enqueue(value));
      _input.clear();
    }
  }

  void _dequeue() {
    if (_queue.isEmpty) {
      _showMessage(context.l10n.queueEmpty);
    } else {
      setState(_queue.dequeue);
    }
  }

  Widget _slot(int index, int? value) {
    final scheme = Theme.of(context).colorScheme;
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: AspectRatio(
          aspectRatio: 1,
          child: Container(
            key: ValueKey('queue-slot-$index'),
            alignment: Alignment.center,
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              border: Border.all(color: scheme.outline),
              color: value == null ? scheme.surface : Colors.blue,
            ),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                value?.toString() ?? '',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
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
      appBar: AppBar(title: Text(l10n.queueTitle)),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 400),
                child: Row(
                  children: [
                    for (final (index, value) in _queue.slots.indexed)
                      _slot(index, value),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              TextField(
                key: const ValueKey('queue-input'),
                controller: _input,
                keyboardType: const TextInputType.numberWithOptions(
                  signed: true,
                ),
                decoration: InputDecoration(labelText: l10n.queueInput),
              ),
              const SizedBox(height: 20),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 20,
                runSpacing: 8,
                children: [
                  FilledButton(
                    onPressed: _enqueue,
                    child: Text(l10n.queueEnqueue),
                  ),
                  FilledButton.tonal(
                    onPressed: _dequeue,
                    child: Text(l10n.queueDequeue),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
