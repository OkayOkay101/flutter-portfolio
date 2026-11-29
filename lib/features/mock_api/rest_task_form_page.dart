import 'package:material_ui/material_ui.dart';

import '../../app/l10n_ext.dart';
import '../../app/widgets.dart';
import 'request_widgets.dart';
import 'rest_task_repository.dart';

/// Inserts a task, or updates [task]. It stays open, with the typed text, until
/// the server has accepted the request. Pops true when it has.
class RestTaskFormPage extends StatefulWidget {
  const RestTaskFormPage({required this.repository, this.task, super.key});

  final RestTaskRepository repository;
  final RestTask? task;

  @override
  State<RestTaskFormPage> createState() => _RestTaskFormPageState();
}

class _RestTaskFormPageState extends State<RestTaskFormPage> {
  final _form = GlobalKey<FormState>();
  late final _title = TextEditingController(text: widget.task?.title);
  late final _description = TextEditingController(
    text: widget.task?.description,
  );
  late final _firstName = TextEditingController(text: widget.task?.firstName);
  late final _lastName = TextEditingController(text: widget.task?.lastName);
  late final _email = TextEditingController(text: widget.task?.email);
  late final _phone = TextEditingController(text: widget.task?.phone);
  late final _group = TextEditingController(text: widget.task?.group);
  bool _saving = false;

  @override
  void dispose() {
    for (final controller in [
      _title,
      _description,
      _firstName,
      _lastName,
      _email,
      _phone,
      _group,
    ]) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<void> _submit() async {
    if (_saving || !_form.currentState!.validate()) return;
    final draft = (
      title: _title.text.trim(),
      description: _description.text.trim(),
      firstName: _firstName.text.trim(),
      lastName: _lastName.text.trim(),
      email: _email.text.trim(),
      phone: _phone.text.trim(),
      group: _group.text.trim(),
    );
    setState(() => _saving = true);
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    var saved = false;
    try {
      final task = widget.task;
      if (task == null) {
        await widget.repository.insert(draft);
      } else {
        await widget.repository.update(task.id, draft);
      }
      saved = true;
    } on Exception catch (error) {
      debugPrint('Save failed: $error');
    }
    // Popping a page that is already leaving would close the one under it.
    if (!mounted || !(ModalRoute.of(context)?.isCurrent ?? false)) return;
    if (saved) {
      Navigator.of(context).pop(true);
      return;
    }
    setState(() => _saving = false);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(context.l10n.restTasksSaveFailed)));
  }

  Widget _field(
    String name,
    TextEditingController controller,
    String label,
    int maxLength, {
    TextInputType? keyboardType,
    int maxLines = 1,
    FormFieldValidator<String>? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: TextFormField(
        key: ValueKey('restTasks-field-$name'),
        controller: controller,
        maxLength: maxLength,
        minLines: 1,
        maxLines: maxLines,
        keyboardType: keyboardType,
        textInputAction: maxLines == 1 ? TextInputAction.next : null,
        validator: validator,
        decoration: InputDecoration(labelText: label, errorMaxLines: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isNew = widget.task == null;
    return Scaffold(
      appBar: AppBar(
        title: Text(isNew ? l10n.restTasksNewTitle : l10n.restTasksEditTitle),
      ),
      body: Column(
        children: [
          const MockDataBanner(),
          if (_saving) const LinearProgressIndicator(),
          Expanded(
            // Not a lazy list: every field must exist so that it is validated.
            child: SingleChildScrollView(
              // The space below lets the button scroll above the message that
              // a failed request shows.
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
              child: Form(
                key: _form,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _field(
                      'title',
                      _title,
                      l10n.restTasksFieldTitle,
                      100,
                      validator: (value) => (value ?? '').trim().isEmpty
                          ? l10n.restTasksTitleRequired
                          : null,
                    ),
                    _field(
                      'description',
                      _description,
                      l10n.restTasksFieldDescription,
                      500,
                      keyboardType: TextInputType.multiline,
                      maxLines: 5,
                    ),
                    _field(
                      'firstName',
                      _firstName,
                      l10n.restTasksFieldFirstName,
                      50,
                    ),
                    _field(
                      'lastName',
                      _lastName,
                      l10n.restTasksFieldLastName,
                      50,
                    ),
                    _field(
                      'email',
                      _email,
                      l10n.restTasksFieldEmail,
                      100,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    _field(
                      'phone',
                      _phone,
                      l10n.restTasksFieldPhone,
                      20,
                      keyboardType: TextInputType.phone,
                    ),
                    _field('group', _group, l10n.restTasksFieldGroup, 50),
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: FailureChip(network: widget.repository.network),
                    ),
                    const SizedBox(height: 8),
                    FilledButton(
                      key: const ValueKey('restTasks-submit'),
                      onPressed: _saving ? null : _submit,
                      child: Text(
                        isNew ? l10n.restTasksCreate : l10n.restTasksUpdate,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
