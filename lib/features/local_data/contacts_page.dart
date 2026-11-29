import 'package:material_ui/material_ui.dart';

import '../../app/l10n_ext.dart';
import 'contact_form.dart';
import 'contact_tabs.dart';
import 'contacts_store.dart';
import 'db_page.dart';
import 'record_widgets.dart';

typedef _AddressBook = ({List<ContactGroup> groups, List<Contact> contacts});

class ContactsPage extends StatefulWidget {
  const ContactsPage({super.key});

  @override
  State<ContactsPage> createState() => _ContactsPageState();
}

class _ContactsPageState extends State<ContactsPage>
    with DbPage<ContactsPage, _AddressBook> {
  final ContactStore _store = contactStore;
  final _groupName = TextEditingController();
  final _groupScroll = ScrollController();

  /// The group being renamed, or null when the form adds a new one.
  int? _editingGroup;
  bool _groupNameMissing = false;

  @override
  Future<_AddressBook> load() async =>
      (groups: await _store.groups(), contacts: await _store.contacts());

  @override
  void dispose() {
    _groupName.dispose();
    _groupScroll.dispose();
    super.dispose();
  }

  void _clearGroupForm() {
    _groupName.clear();
    setState(() {
      _editingGroup = null;
      _groupNameMissing = false;
    });
  }

  void _submitGroup() {
    final name = _groupName.text.trim();
    if (name.isEmpty) {
      setState(() => _groupNameMissing = true);
      return;
    }
    final id = _editingGroup;
    // The write keeps the name, so Retry still has it if saving fails.
    _clearGroupForm();
    run(
      () => id == null ? _store.addGroup(name) : _store.renameGroup(id, name),
    );
  }

  void _editGroup(ContactGroup group) {
    _groupName.text = group.name;
    setState(() {
      _editingGroup = group.id;
      _groupNameMissing = false;
    });
    _groupScroll.jumpTo(0);
  }

  Future<void> _deleteGroup(ContactGroup group) async {
    final l10n = context.l10n;
    final confirmed = await confirmDelete(
      context,
      title: l10n.contactsDeleteTitle,
      message: l10n.contactsDeleteGroupMessage,
    );
    if (!confirmed || !mounted) return;
    if (_editingGroup == group.id) _clearGroupForm();
    await run(() => _store.deleteGroup(group.id));
  }

  Future<void> _showContact(
    List<ContactGroup> groups, [
    Contact? contact,
  ]) async {
    final draft = await showContactForm(
      context,
      groups: groups,
      contact: contact,
    );
    if (draft == null || !mounted) return;
    await run(
      () => contact == null
          ? _store.addContact(draft)
          : _store.updateContact(contact.id, draft),
    );
  }

  Future<void> _deleteContact(Contact contact) async {
    final l10n = context.l10n;
    final confirmed = await confirmDelete(
      context,
      title: l10n.contactsDeleteTitle,
      message: l10n.contactsDeleteContactMessage,
    );
    if (!confirmed || !mounted) return;
    await run(() => _store.deleteContact(contact.id));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.contactsTitle),
          bottom: TabBar(
            tabs: [
              Tab(text: l10n.contactsTabContacts),
              Tab(text: l10n.contactsTabGroups),
            ],
          ),
        ),
        body: dbBody(
          errorMessage: l10n.contactsDbError,
          builder: (book) => TabBarView(
            children: [
              ContactList(
                contacts: book.contacts,
                groups: book.groups,
                onAdd: () => _showContact(book.groups),
                onEdit: (contact) => _showContact(book.groups, contact),
                onDelete: _deleteContact,
              ),
              GroupList(
                groups: book.groups,
                scrollController: _groupScroll,
                nameController: _groupName,
                editing: _editingGroup != null,
                nameMissing: _groupNameMissing,
                onSubmit: _submitGroup,
                onClear: _clearGroupForm,
                onEdit: _editGroup,
                onDelete: _deleteGroup,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
