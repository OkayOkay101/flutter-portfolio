import 'package:material_ui/material_ui.dart';

import '../../app/l10n_ext.dart';
import '../../l10n/app_localizations.dart';
import 'bmr_logic.dart';

String _activityLabel(AppLocalizations l10n, ActivityLevel level) =>
    switch (level) {
      ActivityLevel.none => l10n.bmrActivityNone,
      ActivityLevel.light => l10n.bmrActivityLight,
      ActivityLevel.moderate => l10n.bmrActivityModerate,
      ActivityLevel.heavy => l10n.bmrActivityHeavy,
      ActivityLevel.athlete => l10n.bmrActivityAthlete,
    };

class BmrPage extends StatefulWidget {
  const BmrPage({super.key});

  @override
  State<BmrPage> createState() => _BmrPageState();
}

class _BmrPageState extends State<BmrPage> {
  final _age = TextEditingController();
  final _weight = TextEditingController();
  final _height = TextEditingController();

  bool _male = true;
  ActivityLevel _activity = ActivityLevel.none;
  BmrResult? _result;
  bool _invalid = false;

  @override
  void dispose() {
    _age.dispose();
    _weight.dispose();
    _height.dispose();
    super.dispose();
  }

  void _calculate() {
    FocusScope.of(context).unfocus();
    setState(() {
      _result = calculateBmr(
        male: _male,
        age: _age.text,
        weight: _weight.text,
        height: _height.text,
        activity: _activity,
      );
      _invalid = _result == null;
    });
  }

  Widget _numberField(
    String id,
    TextEditingController controller,
    String label,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        key: ValueKey(id),
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        decoration: InputDecoration(labelText: label),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final result = _result;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.bmrTitle)),
      // A scroll view, not a lazy list: the result must exist below the fold.
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Center(
              child: CircleAvatar(
                radius: 32,
                child: Icon(Icons.monitor_weight, size: 36),
              ),
            ),
            const SizedBox(height: 16),
            Text(l10n.bmrGender, style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            SegmentedButton<bool>(
              segments: [
                ButtonSegment(value: true, label: Text(l10n.bmrMale)),
                ButtonSegment(value: false, label: Text(l10n.bmrFemale)),
              ],
              selected: {_male},
              onSelectionChanged: (selection) =>
                  setState(() => _male = selection.single),
            ),
            const SizedBox(height: 16),
            _numberField('bmr-age', _age, l10n.bmrAge),
            _numberField('bmr-weight', _weight, l10n.bmrWeight),
            _numberField('bmr-height', _height, l10n.bmrHeight),
            DropdownButtonFormField<ActivityLevel>(
              initialValue: _activity,
              isExpanded: true,
              decoration: InputDecoration(labelText: l10n.bmrActivity),
              items: [
                for (final level in ActivityLevel.values)
                  DropdownMenuItem(
                    value: level,
                    child: Text(
                      _activityLabel(l10n, level),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
              ],
              onChanged: (level) => setState(() => _activity = level!),
            ),
            const SizedBox(height: 20),
            Center(
              child: FilledButton(
                onPressed: _calculate,
                child: Text(l10n.bmrCalculate),
              ),
            ),
            const SizedBox(height: 20),
            if (_invalid)
              Text(
                l10n.bmrInvalid,
                style: TextStyle(color: theme.colorScheme.error),
              ),
            if (result != null) ...[
              Text(
                l10n.bmrResultBmr(result.bmr.toStringAsFixed(2)),
                style: theme.textTheme.titleLarge,
              ),
              Text(
                l10n.bmrResultTdee(result.tdee.toStringAsFixed(2)),
                style: theme.textTheme.titleLarge,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
