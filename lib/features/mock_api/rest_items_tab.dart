import 'package:material_ui/material_ui.dart';

import '../../app/l10n_ext.dart';
import 'request_widgets.dart';
import 'rest_task_repository.dart';

/// The read-only item list of the second REST program.
class RestItemsTab extends StatefulWidget {
  const RestItemsTab({required this.repository, super.key});

  final RestTaskRepository repository;

  @override
  State<RestItemsTab> createState() => _RestItemsTabState();
}

class _RestItemsTabState extends State<RestItemsTab>
    with RequestState<RestItemsTab, List<String>> {
  @override
  Future<List<String>> request() => widget.repository.items();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      children: [
        RequestControls(network: widget.repository.network, onReload: reload),
        Expanded(
          child: requestBody(
            errorMessage: l10n.restTasksError,
            builder: (items) {
              if (items.isEmpty) {
                return Center(child: Text(l10n.restTasksItemsEmpty));
              }
              return ListView.builder(
                itemCount: items.length,
                itemBuilder: (_, index) => ListTile(title: Text(items[index])),
              );
            },
          ),
        ),
      ],
    );
  }
}
