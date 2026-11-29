import 'package:material_ui/material_ui.dart';

import '../../app/l10n_ext.dart';
import 'contacts_store.dart';
import 'record_widgets.dart';

class ContactList extends StatelessWidget {
  const ContactList({
    required this.contacts,
    required this.groups,
    required this.onAdd,
    required this.onEdit,
    required this.onDelete,
    super.key,
  });

  final List<Contact> contacts;
  final List<ContactGroup> groups;
  final VoidCallback onAdd;
  final ValueChanged<Contact> onEdit;
  final ValueChanged<Contact> onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final groupNames = {for (final group in groups) group.id: group.name};
    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 8),
      children: [
        Center(
          child: FilledButton.icon(
            onPressed: onAdd,
            icon: const Icon(Icons.person_add),
            label: Text(l10n.contactsAddContact),
          ),
        ),
        if (contacts.isEmpty)
          Padding(
            padding: const EdgeInsets.all(24),
            child: Text(l10n.contactsEmpty, textAlign: TextAlign.center),
          ),
        for (final contact in contacts)
          RecordTile(
            title: '${contact.firstName} ${contact.lastName}'.trim(),
            subtitle: [
              groupNames[contact.groupId] ?? l10n.contactsNoGroup,
              if (contact.phone.isNotEmpty) contact.phone,
              if (contact.email.isNotEmpty) contact.email,
            ].join('\n'),
            onEdit: () => onEdit(contact),
            onDelete: () => onDelete(contact),
          ),
      ],
    );
  }
}

/// The group form from the original program, above the list of groups.
class GroupList extends StatelessWidget {
  const GroupList({
    required this.groups,
    required this.scrollController,
    required this.nameController,
    required this.editing,
    required this.nameMissing,
    required this.onSubmit,
    required this.onClear,
    required this.onEdit,
    required this.onDelete,
    super.key,
  });

  final List<ContactGroup> groups;
  final ScrollController scrollController;
  final TextEditingController nameController;

  /// Whether the form is renaming a group rather than adding one.
  final bool editing;
  final bool nameMissing;
  final VoidCallback onSubmit;
  final VoidCallback onClear;
  final ValueChanged<ContactGroup> onEdit;
  final ValueChanged<ContactGroup> onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ListView(
      controller: scrollController,
      padding: const EdgeInsets.symmetric(vertical: 8),
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: TextField(
            key: const ValueKey('contacts-group-name'),
            controller: nameController,
            maxLength: 60,
            onSubmitted: (_) => onSubmit(),
            decoration: InputDecoration(
              labelText: l10n.contactsGroupName,
              errorText: nameMissing ? l10n.contactsGroupNameRequired : null,
              errorMaxLines: 3,
              border: const OutlineInputBorder(),
            ),
          ),
        ),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 10,
          runSpacing: 4,
          children: [
            FilledButton(
              onPressed: onSubmit,
              child: Text(
                editing ? l10n.contactsUpdateGroup : l10n.contactsAddGroup,
              ),
            ),
            OutlinedButton(onPressed: onClear, child: Text(l10n.contactsClear)),
          ],
        ),
        if (groups.isEmpty)
          Padding(
            padding: const EdgeInsets.all(24),
            child: Text(l10n.contactsNoGroups, textAlign: TextAlign.center),
          ),
        for (final group in groups)
          RecordTile(
            leading: CircleAvatar(child: FittedBox(child: Text('${group.id}'))),
            title: group.name,
            onEdit: () => onEdit(group),
            onDelete: () => onDelete(group),
          ),
      ],
    );
  }
}
