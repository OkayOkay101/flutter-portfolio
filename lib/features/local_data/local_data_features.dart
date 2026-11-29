import 'package:material_ui/material_ui.dart';

import '../../app/feature.dart';
import 'contacts_page.dart';
import 'inventory_page.dart';
import 'tasks_page.dart';

final List<FeatureEntry> localDataFeatures = [
  FeatureEntry(
    id: 'tasks',
    category: FeatureCategory.localData,
    icon: Icons.task_alt,
    title: (l10n) => l10n.tasksTitle,
    summary: (l10n) => l10n.tasksSummary,
    sources: const ['f_sqflite'],
    builder: (_) => const TasksPage(),
  ),
  FeatureEntry(
    id: 'contacts',
    category: FeatureCategory.localData,
    icon: Icons.contacts,
    title: (l10n) => l10n.contactsTitle,
    summary: (l10n) => l10n.contactsSummary,
    sources: const [
      'group_menage.dart',
      'database_helper.dart',
      'flutter_application_4',
    ],
    builder: (_) => const ContactsPage(),
  ),
  FeatureEntry(
    id: 'inventory',
    category: FeatureCategory.localData,
    icon: Icons.inventory_2,
    title: (l10n) => l10n.inventoryTitle,
    summary: (l10n) => l10n.inventorySummary,
    sources: const [
      'f_sqlflite',
      'f_sqlf_test',
      'f_sqlftest_2',
      'sqlite_practice',
    ],
    builder: (_) => const InventoryPage(),
  ),
];
