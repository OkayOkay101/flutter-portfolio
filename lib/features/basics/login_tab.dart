import 'package:material_ui/material_ui.dart';

import '../../app/l10n_ext.dart';
import 'basics_widgets.dart';
import 'forms_logic.dart';

/// A login form that accepts only the demo account it shows.
class LoginTab extends StatefulWidget {
  const LoginTab({super.key});

  @override
  State<LoginTab> createState() => _LoginTabState();
}

class _LoginTabState extends State<LoginTab> {
  final _form = GlobalKey<FormState>();
  final _username = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _username.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _logIn() async {
    if (!_form.currentState!.validate()) return;
    final messenger = ScaffoldMessenger.of(context)..hideCurrentSnackBar();
    final username = _username.text;
    if (!isDemoLogin(username, _password.text)) {
      messenger.showSnackBar(
        SnackBar(content: Text(context.l10n.basicsFormsLoginFailed)),
      );
      return;
    }
    FocusManager.instance.primaryFocus?.unfocus();
    await Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => _WelcomePage(username: username)),
    );
    if (!mounted) return;
    // Logged out: the next login starts from an empty form.
    _form.currentState!.reset();
    _username.clear();
    _password.clear();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ExerciseBody(
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              l10n.basicsFormsDemoAccount(demoUsername, demoPassword),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Form(
          key: _form,
          child: Column(
            children: [
              InputField(
                key: const ValueKey('basicsForms-username'),
                controller: _username,
                label: l10n.basicsFormsUsername,
                maxLength: 50,
                validator: (value) =>
                    checkText(value, missing: l10n.basicsFormsUsernameRequired),
              ),
              InputField(
                key: const ValueKey('basicsForms-password'),
                controller: _password,
                label: l10n.basicsFormsPassword,
                maxLength: 50,
                obscure: true,
                validator: (value) =>
                    checkText(value, missing: l10n.basicsFormsPasswordRequired),
              ),
            ],
          ),
        ),
        FilledButton(onPressed: _logIn, child: Text(l10n.basicsFormsLogin)),
      ],
    );
  }
}

class _WelcomePage extends StatelessWidget {
  const _WelcomePage({required this.username});

  final String username;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.basicsFormsWelcome(username))),
      body: ExerciseBody(
        children: [
          Text(
            l10n.basicsFormsLoggedIn(username),
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 18),
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: () => popThisPage<void>(context),
            child: Text(l10n.basicsFormsLogout),
          ),
        ],
      ),
    );
  }
}
