import 'package:material_ui/material_ui.dart';

import '../../app/l10n_ext.dart';
import 'basics_widgets.dart';
import 'contact_info_tab.dart';
import 'login_tab.dart';
import 'saved_list_tab.dart';
import 'text_input_tab.dart';

class FormsPage extends StatelessWidget {
  const FormsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BasicsTabsPage(
      title: l10n.basicsFormsTitle,
      tabs: [
        (label: l10n.basicsFormsTabText, child: const TextInputTab()),
        (label: l10n.basicsFormsTabSaved, child: const SavedListTab()),
        (label: l10n.basicsFormsTabLogin, child: const LoginTab()),
        (label: l10n.basicsFormsTabInfo, child: const ContactInfoTab()),
      ],
    );
  }
}
