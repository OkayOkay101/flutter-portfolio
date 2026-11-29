import 'package:material_ui/material_ui.dart';

import '../../app/l10n_ext.dart';
import 'basics_widgets.dart';

/// A text field with Submit and Clear.
class TextInputTab extends StatefulWidget {
  const TextInputTab({super.key});

  @override
  State<TextInputTab> createState() => _TextInputTabState();
}

class _TextInputTabState extends State<TextInputTab> {
  final _form = GlobalKey<FormState>();
  final _text = TextEditingController();
  String _entered = '';

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_form.currentState!.validate()) return;
    setState(() => _entered = _text.text);
  }

  void _clear() {
    // Also removes a validation message.
    _form.currentState!.reset();
    _text.clear();
    setState(() => _entered = '');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ExerciseBody(
      children: [
        Form(
          key: _form,
          child: InputField(
            key: const ValueKey('basicsForms-echo'),
            controller: _text,
            label: l10n.basicsFormsEchoLabel,
            maxLength: 200,
            validator: (value) =>
                checkText(value, missing: l10n.basicsFormsEchoRequired),
          ),
        ),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 10,
          runSpacing: 8,
          children: [
            FilledButton(
              onPressed: _submit,
              child: Text(l10n.basicsFormsSubmit),
            ),
            OutlinedButton(
              onPressed: _clear,
              child: Text(l10n.basicsFormsClear),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Text(
          l10n.basicsFormsEchoResult(_entered),
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 18),
        ),
      ],
    );
  }
}
