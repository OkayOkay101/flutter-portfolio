import 'package:material_ui/material_ui.dart';

import '../../app/l10n_ext.dart';
import 'contacts_store.dart';
import 'record_widgets.dart';

/// Group ids start at 1, so 0 can stand for "no group" in the menu.
const _noGroup = 0;

/// Asks for a new contact's fields, or edits [contact] when one is given.
Future<ContactDraft?> showContactForm(
  BuildContext context, {
  required List<ContactGroup> groups,
  Contact? contact,
}) async {
  final l10n = context.l10n;
  var groupId = contact?.groupId ?? _noGroup;
  if (!groups.any((group) => group.id == groupId)) groupId = _noGroup;

  final values = await showRecordForm(
    context,
    keyPrefix: 'contacts',
    heading: contact == null
        ? l10n.contactsAddContact
        : l10n.contactsEditContact,
    submitLabel: l10n.commonSave,
    fields: [
      RecordField(
        name: 'firstName',
        label: l10n.contactsFirstName,
        maxLength: 60,
        initial: contact?.firstName ?? '',
        validator: requiredText(l10n.contactsFirstNameRequired),
      ),
      RecordField(
        name: 'lastName',
        label: l10n.contactsLastName,
        maxLength: 60,
        initial: contact?.lastName ?? '',
      ),
      RecordField(
        name: 'email',
        label: l10n.contactsEmail,
        maxLength: 100,
        initial: contact?.email ?? '',
        keyboardType: TextInputType.emailAddress,
      ),
      RecordField(
        name: 'phone',
        label: l10n.contactsPhone,
        maxLength: 30,
        initial: contact?.phone ?? '',
        keyboardType: TextInputType.phone,
      ),
    ],
    footer: DropdownButtonFormField<int>(
      key: const ValueKey('contacts-field-group'),
      initialValue: groupId,
      isExpanded: true,
      decoration: InputDecoration(labelText: l10n.contactsGroup),
      items: [
        DropdownMenuItem(value: _noGroup, child: Text(l10n.contactsNoGroup)),
        for (final group in groups)
          DropdownMenuItem(
            value: group.id,
            child: Text(group.name, overflow: TextOverflow.ellipsis),
          ),
      ],
      onChanged: (value) => groupId = value!,
    ),
  );
  if (values == null) return null;
  return (
    firstName: values['firstName']!,
    lastName: values['lastName']!,
    email: values['email']!,
    phone: values['phone']!,
    groupId: groupId == _noGroup ? null : groupId,
  );
}
