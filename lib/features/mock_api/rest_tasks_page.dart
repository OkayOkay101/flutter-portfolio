import 'package:material_ui/material_ui.dart';

import '../../app/l10n_ext.dart';
import '../../app/widgets.dart';
import 'request_widgets.dart';
import 'rest_items_tab.dart';
import 'rest_task_detail_page.dart';
import 'rest_task_form_page.dart';
import 'rest_task_repository.dart';

class RestTasksPage extends StatefulWidget {
  const RestTasksPage({super.key});

  @override
  State<RestTasksPage> createState() => _RestTasksPageState();
}

class _RestTasksPageState extends State<RestTasksPage>
    with
        RequestState<RestTasksPage, List<RestTask>>,
        SingleTickerProviderStateMixin {
  final RestTaskRepository _repository = restTaskRepository;
  late final TabController _tabs = TabController(length: 2, vsync: this)
    ..addListener(() => setState(() {}));

  @override
  Future<List<RestTask>> request() => _repository.list();

  @override
  void dispose() {
    _tabs.dispose();
    super.dispose();
  }

  Future<void> _open(RestTask task) async {
    final deleted = await Navigator.of(context).push(
      MaterialPageRoute<bool>(
        builder: (_) =>
            RestTaskDetailPage(repository: _repository, id: task.id),
      ),
    );
    if (!mounted) return;
    if (deleted ?? false) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(context.l10n.restTasksDeleted)));
    }
    // The server may have changed, so ask for the list again.
    await reload();
  }

  Future<void> _add() async {
    await Navigator.of(context).push(
      MaterialPageRoute<bool>(
        builder: (_) => RestTaskFormPage(repository: _repository),
      ),
    );
    if (mounted) await reload();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.restTasksTitle),
        bottom: TabBar(
          controller: _tabs,
          tabs: [
            Tab(text: l10n.restTasksTabTasks),
            Tab(text: l10n.restTasksTabItems),
          ],
        ),
      ),
      floatingActionButton: _tabs.index == 0 && data != null
          ? FloatingActionButton(
              onPressed: _add,
              tooltip: l10n.commonAdd,
              child: const Icon(Icons.add),
            )
          : null,
      body: Column(
        children: [
          const MockDataBanner(),
          Expanded(
            child: TabBarView(
              controller: _tabs,
              children: [
                _taskList(context),
                RestItemsTab(repository: _repository),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _taskList(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      children: [
        RequestControls(network: _repository.network, onReload: reload),
        Expanded(
          child: requestBody(
            errorMessage: l10n.restTasksError,
            builder: (tasks) {
              if (tasks.isEmpty) {
                return Center(child: Text(l10n.restTasksEmpty));
              }
              return ListView.builder(
                padding: const EdgeInsets.only(bottom: 88),
                itemCount: tasks.length,
                itemBuilder: (_, index) {
                  final task = tasks[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    child: ListTile(
                      leading: const Icon(Icons.task),
                      trailing: const Icon(Icons.view_list),
                      title: Text(task.title),
                      onTap: () => _open(task),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
