import 'package:material_ui/material_ui.dart';

import '../../app/l10n_ext.dart';
import 'basics_widgets.dart';
import 'pass_data_tab.dart';

class NavigationPage extends StatefulWidget {
  const NavigationPage({super.key});

  @override
  State<NavigationPage> createState() => _NavigationPageState();
}

class _NavigationPageState extends State<NavigationPage> {
  /// The drawer item chosen last.
  int? _choice;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BasicsTabsPage(
      title: l10n.basicsNavigationTitle,
      endDrawer: _ExerciseDrawer(
        onChosen: (number) => setState(() => _choice = number),
      ),
      tabs: [
        (label: l10n.basicsNavigationTabPush, child: _PushTab(choice: _choice)),
        (label: l10n.basicsNavigationTabData, child: const PassDataTab()),
      ],
    );
  }
}

class _ExerciseDrawer extends StatelessWidget {
  const _ExerciseDrawer({required this.onChosen});

  final ValueChanged<int> onChosen;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
            ),
            child: Text(l10n.basicsNavigationDrawerHeader),
          ),
          for (final number in [1, 2])
            ListTile(
              title: Text(l10n.basicsNavigationItem('$number')),
              onTap: () {
                // This context is below the Scaffold that owns the drawer.
                Scaffold.of(context).closeEndDrawer();
                onChosen(number);
              },
            ),
        ],
      ),
    );
  }
}

class _PushTab extends StatelessWidget {
  const _PushTab({required this.choice});

  final int? choice;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final choice = this.choice;
    return ExerciseBody(
      children: [
        FilledButton(
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => const _SecondScreen()),
          ),
          child: Text(l10n.basicsNavigationGoSecond),
        ),
        const SizedBox(height: 24),
        Text(l10n.basicsNavigationMenuHint, textAlign: TextAlign.center),
        if (choice != null) ...[
          const SizedBox(height: 12),
          Text(
            l10n.basicsNavigationLastChoice(
              l10n.basicsNavigationItem('$choice'),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ],
    );
  }
}

class _SecondScreen extends StatelessWidget {
  const _SecondScreen();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.basicsNavigationSecondTitle)),
      body: ExerciseBody(
        children: [
          FilledButton(
            onPressed: () => popThisPage<void>(context),
            child: Text(l10n.basicsNavigationGoBackFirst),
          ),
        ],
      ),
    );
  }
}
