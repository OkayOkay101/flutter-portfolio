import 'package:material_ui/material_ui.dart';

import '../../app/l10n_ext.dart';
import '../../app/widgets.dart';
import 'request_widgets.dart';
import 'rest_task_form_page.dart';
import 'rest_task_repository.dart';

/// One task. Pops true after deleting it.
class RestTaskDetailPage extends StatefulWidget {
  const RestTaskDetailPage({
    required this.repository,
    required this.id,
    super.key,
  });

  final RestTaskRepository repository;
  final int id;

  @override
  State<RestTaskDetailPage> createState() => _RestTaskDetailPageState();
}

class _RestTaskDetailPageState extends State<RestTaskDetailPage>
    with RequestState<RestTaskDetailPage, RestTask> {
  bool _deleting = false;

  @override
  Future<RestTask> request() => widget.repository.detail(widget.id);

  Future<void> _edit(RestTask task) async {
    await Navigator.of(context).push(
      MaterialPageRoute<bool>(
        builder: (_) =>
            RestTaskFormPage(repository: widget.repository, task: task),
      ),
    );
    if (mounted) await reload();
  }

  Future<bool> _confirmDelete() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        final l10n = dialogContext.l10n;
        return AlertDialog(
          scrollable: true,
          title: Text(l10n.restTasksDeleteTitle),
          content: Text(l10n.restTasksDeleteMessage),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(l10n.commonCancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(l10n.restTasksDeleteYes),
            ),
          ],
        );
      },
    );
    return confirmed ?? false;
  }

  Future<void> _delete() async {
    if (!await _confirmDelete() || !mounted) return;
    setState(() => _deleting = true);
    var deleted = false;
    try {
      await widget.repository.delete(widget.id);
      deleted = true;
    } on Exception catch (error) {
      debugPrint('Delete failed: $error');
    }
    // Nothing to do if the user has already left, or is leaving.
    if (!mounted || !(ModalRoute.of(context)?.isCurrent ?? false)) return;
    if (deleted) {
      Navigator.of(context).pop(true);
      return;
    }
    setState(() => _deleting = false);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(context.l10n.restTasksDeleteFailed)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final task = data;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.restTasksDetailTitle),
        actions: [
          if (task != null)
            IconButton(
              icon: const Icon(Icons.delete),
              tooltip: l10n.commonDelete,
              onPressed: _deleting ? null : _delete,
            ),
        ],
      ),
      floatingActionButton: task == null || _deleting
          ? null
          : FloatingActionButton(
              onPressed: () => _edit(task),
              tooltip: l10n.commonEdit,
              child: const Icon(Icons.edit),
            ),
      body: Column(
        children: [
          const MockDataBanner(),
          if (_deleting) const LinearProgressIndicator(),
          RequestControls(network: widget.repository.network, onReload: reload),
          Expanded(
            child: requestBody(
              errorMessage: l10n.restTasksError,
              builder: (task) => SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 88),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (final (label, value) in [
                      (l10n.restTasksFieldTitle, task.title),
                      (l10n.restTasksFieldDescription, task.description),
                      (l10n.restTasksFieldFirstName, task.firstName),
                      (l10n.restTasksFieldLastName, task.lastName),
                      (l10n.restTasksFieldEmail, task.email),
                      (l10n.restTasksFieldPhone, task.phone),
                      (l10n.restTasksFieldGroup, task.group),
                    ])
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Text(l10n.restTasksDetailLine(label, value)),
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
