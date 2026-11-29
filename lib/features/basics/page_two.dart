import 'package:material_ui/material_ui.dart';

import '../../app/l10n_ext.dart';
import 'basics_widgets.dart';

typedef PersonData = ({
  String firstName,
  String lastName,
  String email,
  String phone,
});

class PersonLines extends StatelessWidget {
  const PersonLines({required this.data, super.key});

  final PersonData data;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.basicsNavigationShowFirstName(data.firstName)),
        Text(l10n.basicsNavigationShowLastName(data.lastName)),
        Text(l10n.basicsNavigationShowEmail(data.email)),
        Text(l10n.basicsNavigationShowPhone(data.phone)),
      ],
    );
  }
}

/// Shows the data it was given. It pops the typed reply, or null when it is
/// left with Back.
class PageTwo extends StatefulWidget {
  const PageTwo({required this.data, super.key});

  final PersonData data;

  @override
  State<PageTwo> createState() => _PageTwoState();
}

class _PageTwoState extends State<PageTwo> {
  final _form = GlobalKey<FormState>();
  final _reply = TextEditingController();

  @override
  void dispose() {
    _reply.dispose();
    super.dispose();
  }

  void _sendBack() {
    if (!_form.currentState!.validate()) return;
    popThisPage(context, _reply.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.basicsNavigationPageTwo)),
      body: ExerciseBody(
        children: [
          PersonLines(data: widget.data),
          const SizedBox(height: 24),
          Form(
            key: _form,
            child: InputField(
              key: const ValueKey('basicsNavigation-reply'),
              controller: _reply,
              label: l10n.basicsNavigationReplyLabel,
              validator: (value) =>
                  checkText(value, missing: l10n.basicsNavigationReplyRequired),
            ),
          ),
          FilledButton(
            onPressed: _sendBack,
            child: Text(l10n.basicsNavigationSendBack),
          ),
        ],
      ),
    );
  }
}
