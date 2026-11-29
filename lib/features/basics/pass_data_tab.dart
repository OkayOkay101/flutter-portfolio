import 'package:material_ui/material_ui.dart';

import '../../app/l10n_ext.dart';
import 'basics_widgets.dart';
import 'forms_logic.dart';
import 'page_two.dart';

/// A form whose data goes to page two, which sends a reply back.
class PassDataTab extends StatefulWidget {
  const PassDataTab({super.key});

  @override
  State<PassDataTab> createState() => _PassDataTabState();
}

class _PassDataTabState extends State<PassDataTab> {
  final _form = GlobalKey<FormState>();
  final _firstName = TextEditingController();
  final _lastName = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();

  PersonData? _sent;

  /// Whether page two has closed since the last send, and what it said.
  bool _returned = false;
  String? _reply;

  @override
  void dispose() {
    for (final controller in [_firstName, _lastName, _email, _phone]) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<void> _send() async {
    if (!_form.currentState!.validate()) return;
    final data = (
      firstName: _firstName.text.trim(),
      lastName: _lastName.text.trim(),
      email: _email.text.trim(),
      phone: _phone.text.trim(),
    );
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() {
      _sent = data;
      _returned = false;
      _reply = null;
    });
    final reply = await Navigator.of(context)
        .push(MaterialPageRoute<String>(builder: (_) => PageTwo(data: data)));
    if (!mounted) return;
    setState(() {
      _returned = true;
      _reply = reply;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final sent = _sent;
    final reply = _reply;
    return ExerciseBody(
      children: [
        Form(
          key: _form,
          child: Column(
            children: [
              InputField(
                key: const ValueKey('basicsNavigation-firstName'),
                controller: _firstName,
                label: l10n.basicsNavigationFirstName,
                maxLength: 50,
                validator: (value) => checkText(
                  value,
                  missing: l10n.basicsNavigationFirstNameRequired,
                ),
              ),
              InputField(
                key: const ValueKey('basicsNavigation-lastName'),
                controller: _lastName,
                label: l10n.basicsNavigationLastName,
                maxLength: 50,
                validator: (value) => checkText(
                  value,
                  missing: l10n.basicsNavigationLastNameRequired,
                ),
              ),
              InputField(
                key: const ValueKey('basicsNavigation-email'),
                controller: _email,
                label: l10n.basicsNavigationEmail,
                keyboardType: TextInputType.emailAddress,
                validator: (value) => checkText(
                  value,
                  missing: l10n.basicsNavigationEmailRequired,
                  isValid: isEmail,
                  invalid: l10n.basicsNavigationEmailInvalid,
                ),
              ),
              InputField(
                key: const ValueKey('basicsNavigation-phone'),
                controller: _phone,
                label: l10n.basicsNavigationPhone,
                maxLength: 20,
                keyboardType: TextInputType.phone,
                validator: (value) => checkText(
                  value,
                  missing: l10n.basicsNavigationPhoneRequired,
                  isValid: isPhone,
                  invalid: l10n.basicsNavigationPhoneInvalid,
                ),
              ),
            ],
          ),
        ),
        FilledButton(onPressed: _send, child: Text(l10n.basicsNavigationSend)),
        const SizedBox(height: 16),
        if (_returned)
          Text(
            reply == null
                ? l10n.basicsNavigationNoReply
                : l10n.basicsNavigationReply(reply),
            style: Theme.of(context).textTheme.titleMedium,
          ),
        if (sent != null) PersonLines(data: sent),
      ],
    );
  }
}
