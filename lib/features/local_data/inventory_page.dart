import 'package:material_ui/material_ui.dart';

import '../../app/l10n_ext.dart';
import 'db_page.dart';
import 'inventory_logic.dart';
import 'inventory_store.dart';
import 'record_widgets.dart';

class InventoryPage extends StatefulWidget {
  const InventoryPage({super.key});

  @override
  State<InventoryPage> createState() => _InventoryPageState();
}

class _InventoryPageState extends State<InventoryPage>
    with DbPage<InventoryPage, List<InventoryItem>> {
  final InventoryStore _store = inventoryStore;

  @override
  Future<List<InventoryItem>> load() => _store.all();

  /// Adds an item, or edits [item] when one is given. A new item starts as
  /// "New Item" with the next count, as the original's one-tap button made it.
  Future<void> _showForm({InventoryItem? item}) async {
    final l10n = context.l10n;
    final nextCount = (data?.length ?? 0) + 1;
    final values = await showRecordForm(
      context,
      keyPrefix: 'inventory',
      submitLabel: item == null
          ? l10n.inventoryAddItem
          : l10n.inventoryUpdateItem,
      fields: [
        RecordField(
          name: 'name',
          label: l10n.inventoryName,
          maxLength: 100,
          initial: item?.name ?? l10n.inventoryNewItem,
          validator: requiredText(l10n.inventoryNameRequired),
        ),
        RecordField(
          name: 'quantity',
          label: l10n.inventoryQuantity,
          maxLength: 20,
          initial: '${item?.quantity ?? nextCount}',
          keyboardType: TextInputType.number,
          validator: (text) => parseQuantity(text ?? '') == null
              ? l10n.inventoryQuantityInvalid(quantityLimit)
              : null,
        ),
        RecordField(
          name: 'description',
          label: l10n.inventoryDescription,
          maxLength: 500,
          initial: item?.description ?? '',
        ),
      ],
    );
    if (values == null || !mounted) return;
    final name = values['name']!;
    final quantity = parseQuantity(values['quantity']!)!;
    final description = values['description']!;
    await run(
      () => item == null
          ? _store.add(name, quantity, description)
          : _store.update(item.id, name, quantity, description),
    );
  }

  Future<void> _delete(InventoryItem item) async {
    final l10n = context.l10n;
    final confirmed = await confirmDelete(
      context,
      title: l10n.inventoryDeleteTitle,
      message: l10n.inventoryDeleteMessage,
    );
    if (!confirmed || !mounted) return;
    await run(() => _store.delete(item.id));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.inventoryTitle)),
      floatingActionButton: data == null
          ? null
          : FloatingActionButton(
              onPressed: _showForm,
              tooltip: l10n.commonAdd,
              child: const Icon(Icons.add),
            ),
      body: dbBody(
        errorMessage: l10n.inventoryDbError,
        builder: (items) {
          if (items.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(l10n.inventoryEmpty, textAlign: TextAlign.center),
              ),
            );
          }
          return ListView.builder(
            padding: recordListPadding,
            itemCount: items.length,
            itemBuilder: (_, index) {
              final item = items[index];
              return RecordTile(
                title: item.name,
                subtitle: [
                  l10n.inventoryQuantityLine(item.quantity),
                  if (item.description.isNotEmpty) item.description,
                ].join('\n'),
                onEdit: () => _showForm(item: item),
                onDelete: () => _delete(item),
              );
            },
          );
        },
      ),
    );
  }
}
