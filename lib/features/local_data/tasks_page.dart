import 'package:material_ui/material_ui.dart';

import '../../app/l10n_ext.dart';
import 'db_page.dart';
import 'record_widgets.dart';
import 'tasks_store.dart';

class TasksPage extends StatefulWidget {
  const TasksPage({super.key});

  @override
  State<TasksPage> createState() => _TasksPageState();
}

class _TasksPageState extends State<TasksPage>
    with DbPage<TasksPage, List<TaskItem>> {
  final TaskStore _store = taskStore;

  @override
  Future<List<TaskItem>> load() => _store.all();

  /// Adds a task, or edits [task] when one is given.
  Future<void> _showForm([TaskItem? task]) async {
    final l10n = context.l10n;
    final values = await showRecordForm(
      context,
      keyPrefix: 'tasks',
      submitLabel: task == null ? l10n.tasksCreate : l10n.tasksUpdate,
      fields: [
        RecordField(
          name: 'title',
          label: l10n.tasksFieldTitle,
          maxLength: 100,
          initial: task?.title ?? '',
          validator: requiredText(l10n.tasksTitleRequired),
        ),
        RecordField(
          name: 'description',
          label: l10n.tasksFieldDescription,
          maxLength: 500,
          initial: task?.description ?? '',
        ),
      ],
    );
    if (values == null || !mounted) return;
    final title = values['title']!;
    final description = values['description']!;
    await run(
      () => task == null
          ? _store.add(title, description)
          : _store.update(task.id, title, description),
    );
  }

  Future<void> _delete(TaskItem task) async {
    final l10n = context.l10n;
    final confirmed = await confirmDelete(
      context,
      title: l10n.tasksDeleteTitle,
      message: l10n.tasksDeleteMessage,
      confirmLabel: l10n.tasksDeleteYes,
    );
    if (!confirmed || !mounted) return;
    final deleted = await run(() => _store.delete(task.id));
    if (!deleted || !mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(l10n.tasksDeleted)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.tasksTitle)),
      floatingActionButton: data == null
          ? null
          : FloatingActionButton(
              onPressed: _showForm,
              tooltip: l10n.commonAdd,
              child: const Icon(Icons.add),
            ),
      body: dbBody(
        errorMessage: l10n.tasksDbError,
        builder: (tasks) {
          if (tasks.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(l10n.tasksEmpty, textAlign: TextAlign.center),
              ),
            );
          }
          return ListView.builder(
            padding: recordListPadding,
            itemCount: tasks.length,
            itemBuilder: (_, index) {
              final task = tasks[index];
              return RecordTile(
                title: task.title,
                subtitle: task.description,
                onEdit: () => _showForm(task),
                onDelete: () => _delete(task),
              );
            },
          );
        },
      ),
    );
  }
}
