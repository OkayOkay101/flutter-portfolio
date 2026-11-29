import 'package:material_ui/material_ui.dart';

import '../../app/l10n_ext.dart';

/// Space under the last row so a floating button never covers its buttons.
const EdgeInsets recordListPadding = EdgeInsets.only(bottom: 88);

/// One text field of a [showRecordForm] sheet.
class RecordField {
  const RecordField({
    required this.name,
    required this.label,
    required this.maxLength,
    this.initial = '',
    this.keyboardType,
    this.validator,
  });

  /// Key of the field's value in the result, and part of its widget key.
  final String name;
  final String label;
  final int maxLength;
  final String initial;
  final TextInputType? keyboardType;
  final FormFieldValidator<String>? validator;
}

/// A validator that rejects blank text with [message].
FormFieldValidator<String> requiredText(String message) =>
    (value) => (value ?? '').trim().isEmpty ? message : null;

/// Shows a bottom sheet form. Returns the trimmed values by field name, or null
/// if the sheet was closed without saving.
Future<Map<String, String>?> showRecordForm(
  BuildContext context, {
  required String keyPrefix,
  required List<RecordField> fields,
  required String submitLabel,
  String? heading,
  Widget? footer,
}) {
  return showModalBottomSheet<Map<String, String>>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => _RecordForm(
      keyPrefix: keyPrefix,
      fields: fields,
      submitLabel: submitLabel,
      heading: heading,
      footer: footer,
    ),
  );
}

class _RecordForm extends StatefulWidget {
  const _RecordForm({
    required this.keyPrefix,
    required this.fields,
    required this.submitLabel,
    this.heading,
    this.footer,
  });

  final String keyPrefix;
  final List<RecordField> fields;
  final String submitLabel;
  final String? heading;
  final Widget? footer;

  @override
  State<_RecordForm> createState() => _RecordFormState();
}

class _RecordFormState extends State<_RecordForm> {
  final _form = GlobalKey<FormState>();
  late final _controllers = {
    for (final field in widget.fields)
      field.name: TextEditingController(text: field.initial),
  };

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  void _submit() {
    if (!_form.currentState!.validate()) return;
    Navigator.of(context).pop({
      for (final entry in _controllers.entries)
        entry.key: entry.value.text.trim(),
    });
  }

  @override
  Widget build(BuildContext context) {
    final heading = widget.heading;
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      // Not a lazy list: every field must exist so that it is validated.
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _form,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (heading != null)
                Text(heading, style: Theme.of(context).textTheme.titleLarge),
              for (final field in widget.fields)
                TextFormField(
                  key: ValueKey('${widget.keyPrefix}-field-${field.name}'),
                  controller: _controllers[field.name],
                  maxLength: field.maxLength,
                  keyboardType: field.keyboardType,
                  textInputAction: TextInputAction.next,
                  validator: field.validator,
                  decoration: InputDecoration(
                    labelText: field.label,
                    errorMaxLines: 3,
                  ),
                ),
              ?widget.footer,
              const SizedBox(height: 16),
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: FilledButton(
                  onPressed: _submit,
                  child: Text(widget.submitLabel),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Asks before deleting. Returns true only if the delete button was pressed.
Future<bool> confirmDelete(
  BuildContext context, {
  required String title,
  required String message,
  String? confirmLabel,
}) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      scrollable: true,
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(false),
          child: Text(dialogContext.l10n.commonCancel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(dialogContext).pop(true),
          child: Text(confirmLabel ?? dialogContext.l10n.commonDelete),
        ),
      ],
    ),
  );
  return confirmed ?? false;
}

/// A list row with edit and delete buttons.
class RecordTile extends StatelessWidget {
  const RecordTile({
    required this.title,
    required this.onEdit,
    required this.onDelete,
    this.subtitle = '',
    this.leading,
    super.key,
  });

  final String title;
  final String subtitle;
  final Widget? leading;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        contentPadding: const EdgeInsetsDirectional.only(start: 16, end: 4),
        leading: leading,
        title: Text(title),
        subtitle: subtitle.isEmpty ? null : Text(subtitle),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.edit),
              tooltip: context.l10n.commonEdit,
              onPressed: onEdit,
            ),
            IconButton(
              icon: const Icon(Icons.delete),
              tooltip: context.l10n.commonDelete,
              onPressed: onDelete,
            ),
          ],
        ),
      ),
    );
  }
}
