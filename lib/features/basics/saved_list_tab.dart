import 'package:material_ui/material_ui.dart';

import '../../app/l10n_ext.dart';
import '../../app/widgets.dart';
import 'basics_widgets.dart';
import 'saved_inputs.dart';

/// A list of typed texts that is still there next time.
class SavedListTab extends StatefulWidget {
  const SavedListTab({super.key});

  @override
  State<SavedListTab> createState() => _SavedListTabState();
}

class _SavedListTabState extends State<SavedListTab> {
  final _form = GlobalKey<FormState>();
  final _text = TextEditingController();

  /// Null until loaded. Nothing can be saved before that, so that a save never
  /// replaces rows that have not been read yet.
  List<String>? _items;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    if (_failed) setState(() => _failed = false);
    try {
      final items = await loadSavedInputs();
      if (mounted) setState(() => _items = items);
    } on Exception catch (error) {
      debugPrint('Loading saved texts failed: $error');
      if (mounted) setState(() => _failed = true);
    }
  }

  Future<void> _save() async {
    final items = _items;
    if (items == null || !_form.currentState!.validate()) return;
    final updated = [...items, _text.text.trim()];
    _text.clear();
    setState(() => _items = updated);
    try {
      await storeSavedInputs(updated);
    } on Exception catch (error) {
      debugPrint('Saving texts failed: $error');
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.basicsFormsSaveFailed)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final items = _items;
    return ExerciseBody(
      children: [
        Form(
          key: _form,
          child: InputField(
            key: const ValueKey('basicsForms-saveInput'),
            controller: _text,
            label: l10n.basicsFormsSaveLabel,
            maxLength: 200,
            suffixIcon: IconButton(
              icon: const Icon(Icons.clear),
              tooltip: l10n.basicsFormsClearField,
              onPressed: _text.clear,
            ),
            validator: (value) =>
                checkText(value, missing: l10n.basicsFormsSaveRequired),
          ),
        ),
        FilledButton(
          onPressed: items == null ? null : _save,
          child: Text(l10n.commonSave),
        ),
        const SizedBox(height: 16),
        if (_failed)
          ErrorRetry(message: l10n.basicsFormsLoadFailed, onRetry: _load)
        else if (items == null)
          const LinearProgressIndicator()
        else if (items.isEmpty)
          Text(l10n.basicsFormsNoSaved, textAlign: TextAlign.center)
        else
          for (final (index, item) in items.indexed)
            ListTile(
              leading: CircleAvatar(child: Text('${index + 1}')),
              title: Text(item),
            ),
      ],
    );
  }
}
