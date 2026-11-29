import 'package:material_ui/material_ui.dart';

import '../../app/l10n_ext.dart';
import 'basics_widgets.dart';
import 'forms_logic.dart';

/// Three fields: their texts are joined as you type, and added as numbers when
/// the button is pressed.
class SumTab extends StatefulWidget {
  const SumTab({super.key});

  @override
  State<SumTab> createState() => _SumTabState();
}

class _SumTabState extends State<SumTab> {
  final _form = GlobalKey<FormState>();
  final _inputs = List.generate(3, (_) => TextEditingController());
  int? _sum;

  @override
  void dispose() {
    for (final input in _inputs) {
      input.dispose();
    }
    super.dispose();
  }

  void _add() {
    // A sum is only shown for input that is valid now, never an old one.
    final valid = _form.currentState!.validate();
    setState(
      () => _sum = valid
          ? _inputs.fold<int>(0, (sum, i) => sum + parseAddend(i.text)!)
          : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ExerciseBody(
      children: [
        Text(l10n.basicsClockHi, textAlign: TextAlign.center),
        const SizedBox(height: 12),
        const Center(
          child: ColoredBox(
            color: Colors.blue,
            child: SizedBox.square(dimension: 200),
          ),
        ),
        const SizedBox(height: 16),
        Form(
          key: _form,
          child: Column(
            children: [
              for (final (index, input) in _inputs.indexed)
                InputField(
                  key: ValueKey('basicsClock-input${index + 1}'),
                  controller: input,
                  label: l10n.basicsClockTypeHint,
                  maxLength: 20,
                  onChanged: (_) => setState(() {}),
                  validator: (value) => parseAddend(value ?? '') == null
                      ? l10n.basicsClockNumberError
                      : null,
                ),
            ],
          ),
        ),
        FilledButton(onPressed: _add, child: Text(l10n.basicsClockAdd)),
        const SizedBox(height: 12),
        Text(
          _inputs.map((input) => input.text).join(),
          key: const ValueKey('basicsClock-joined'),
          textAlign: TextAlign.center,
        ),
        Text(
          l10n.basicsClockSum('${_sum ?? '-'}'),
          key: const ValueKey('basicsClock-sum'),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
