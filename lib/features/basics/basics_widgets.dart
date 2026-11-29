import 'package:material_ui/material_ui.dart';

/// A page of exercises, one per tab.
class BasicsTabsPage extends StatelessWidget {
  const BasicsTabsPage({
    required this.title,
    required this.tabs,
    this.endDrawer,
    super.key,
  });

  final String title;
  final List<({String label, Widget child})> tabs;

  /// On the right, so that the app bar keeps its back button.
  final Widget? endDrawer;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: tabs.length,
      child: Scaffold(
        appBar: AppBar(
          title: Text(title),
          bottom: TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            tabs: [for (final tab in tabs) Tab(text: tab.label)],
          ),
        ),
        endDrawer: endDrawer,
        body: TabBarView(
          children: [for (final tab in tabs) _KeptAlive(child: tab.child)],
        ),
      ),
    );
  }
}

/// Keeps what was counted or typed in a tab while another tab is shown.
class _KeptAlive extends StatefulWidget {
  const _KeptAlive({required this.child});

  final Widget child;

  @override
  State<_KeptAlive> createState() => _KeptAliveState();
}

class _KeptAliveState extends State<_KeptAlive>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return widget.child;
  }
}

/// The scrolling body of one exercise. It is not a lazy list: every form field
/// must exist so that it is validated.
class ExerciseBody extends StatelessWidget {
  const ExerciseBody({required this.children, super.key});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      ),
    );
  }
}

/// A text field with a length limit that can say what is wrong with its text.
class InputField extends StatelessWidget {
  const InputField({
    required this.controller,
    required this.label,
    this.validator,
    this.maxLength = 100,
    this.hint,
    this.keyboardType,
    this.obscure = false,
    this.suffixIcon,
    this.onChanged,
    super.key,
  });

  final TextEditingController controller;
  final String label;
  final FormFieldValidator<String>? validator;
  final int maxLength;
  final String? hint;
  final TextInputType? keyboardType;
  final bool obscure;
  final Widget? suffixIcon;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        validator: validator,
        maxLength: maxLength,
        keyboardType: keyboardType,
        obscureText: obscure,
        autocorrect: !obscure,
        enableSuggestions: !obscure,
        onChanged: onChanged,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          suffixIcon: suffixIcon,
          counterText: '',
          errorMaxLines: 3,
        ),
      ),
    );
  }
}

/// [missing] for blank text, [invalid] for text [isValid] refuses, else null.
String? checkText(
  String? value, {
  required String missing,
  bool Function(String text)? isValid,
  String? invalid,
}) {
  final text = value ?? '';
  if (text.trim().isEmpty) return missing;
  return isValid == null || isValid(text) ? null : invalid;
}

/// Closes the page that owns [context]. A second tap while it is already
/// leaving must not close the page under it.
void popThisPage<T>(BuildContext context, [T? result]) {
  if (ModalRoute.of(context)?.isCurrent ?? false) {
    Navigator.of(context).pop(result);
  }
}
