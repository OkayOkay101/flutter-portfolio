import 'package:material_ui/material_ui.dart';

import '../../app/l10n_ext.dart';
import 'basics_widgets.dart';
import 'html_document.dart';
import 'html_view.dart';

/// Changes the text of an HTML page that the app builds itself.
class HtmlPage extends StatefulWidget {
  const HtmlPage({super.key});

  @override
  State<HtmlPage> createState() => _HtmlPageState();
}

class _HtmlPageState extends State<HtmlPage> {
  final _form = GlobalKey<FormState>();
  final _input = TextEditingController();

  /// Null until the user changes it: the greeting then follows the language.
  String? _text;

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  void _change() {
    if (!_form.currentState!.validate()) return;
    setState(() => _text = _input.text);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.basicsHtmlTitle)),
      body: ExerciseBody(
        children: [
          DecoratedBox(
            position: DecorationPosition.foreground,
            decoration: BoxDecoration(
              border: Border.all(color: Theme.of(context).colorScheme.outline),
            ),
            child: SizedBox(
              height: 200,
              child: buildHtmlView(
                buildTextDocument(_text ?? l10n.basicsHtmlInitial),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Form(
            key: _form,
            child: InputField(
              key: const ValueKey('basicsHtml-input'),
              controller: _input,
              label: l10n.basicsHtmlInput,
              maxLength: 200,
              validator: (value) =>
                  checkText(value, missing: l10n.basicsHtmlRequired),
            ),
          ),
          FilledButton(onPressed: _change, child: Text(l10n.basicsHtmlChange)),
          const SizedBox(height: 12),
          Text(l10n.basicsHtmlNote, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
