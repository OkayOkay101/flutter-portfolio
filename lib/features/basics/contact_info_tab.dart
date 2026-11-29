import 'package:material_ui/material_ui.dart';

import '../../app/l10n_ext.dart';
import 'basics_widgets.dart';
import 'forms_logic.dart';

/// Contact details that are shown below the form on request.
class ContactInfoTab extends StatefulWidget {
  const ContactInfoTab({super.key});

  @override
  State<ContactInfoTab> createState() => _ContactInfoTabState();
}

class _ContactInfoTabState extends State<ContactInfoTab> {
  final _form = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _name = TextEditingController();
  final _phone = TextEditingController();
  ({String email, String name, String phone})? _shown;

  @override
  void dispose() {
    _email.dispose();
    _name.dispose();
    _phone.dispose();
    super.dispose();
  }

  void _show() {
    final valid = _form.currentState!.validate();
    setState(
      () => _shown = valid
          ? (
              email: _email.text.trim(),
              name: _name.text.trim(),
              phone: _phone.text.trim(),
            )
          : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final shown = _shown;
    return ExerciseBody(
      children: [
        Text(
          l10n.basicsFormsInfoHeading,
          style: TextStyle(
            fontSize: 20,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        const SizedBox(height: 16),
        Form(
          key: _form,
          child: Column(
            children: [
              InputField(
                key: const ValueKey('basicsForms-infoEmail'),
                controller: _email,
                label: l10n.basicsFormsEmail,
                hint: l10n.basicsFormsEmailHint,
                keyboardType: TextInputType.emailAddress,
                validator: (value) => checkText(
                  value,
                  missing: l10n.basicsFormsEmailRequired,
                  isValid: isEmail,
                  invalid: l10n.basicsFormsEmailInvalid,
                ),
              ),
              InputField(
                key: const ValueKey('basicsForms-infoName'),
                controller: _name,
                label: l10n.basicsFormsName,
                hint: l10n.basicsFormsNameHint,
                validator: (value) =>
                    checkText(value, missing: l10n.basicsFormsNameRequired),
              ),
              InputField(
                key: const ValueKey('basicsForms-infoPhone'),
                controller: _phone,
                label: l10n.basicsFormsPhone,
                hint: l10n.basicsFormsPhoneHint,
                maxLength: 20,
                keyboardType: TextInputType.phone,
                validator: (value) => checkText(
                  value,
                  missing: l10n.basicsFormsPhoneRequired,
                  isValid: isPhone,
                  invalid: l10n.basicsFormsPhoneInvalid,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        FilledButton(
          style: FilledButton.styleFrom(shape: const StadiumBorder()),
          onPressed: _show,
          child: Text(l10n.basicsFormsShowInfo),
        ),
        const SizedBox(height: 20),
        if (shown != null)
          Text(
            l10n.basicsFormsInfoResult(shown.email, shown.name, shown.phone),
            key: const ValueKey('basicsForms-infoResult'),
            style: const TextStyle(fontSize: 18),
          ),
      ],
    );
  }
}
