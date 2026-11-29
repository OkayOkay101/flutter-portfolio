import 'package:material_ui/material_ui.dart';

import '../../app/l10n_ext.dart';
import '../../l10n/app_localizations.dart';
import 'spam_logic.dart';

enum _InputProblem { empty, tooLong }

class SpamPage extends StatefulWidget {
  const SpamPage({super.key});

  @override
  State<SpamPage> createState() => _SpamPageState();
}

class _SpamPageState extends State<SpamPage> {
  final _message = TextEditingController();

  SpamAnalysis? _analysis;
  _InputProblem? _problem;

  @override
  void dispose() {
    _message.dispose();
    super.dispose();
  }

  void _check() {
    FocusScope.of(context).unfocus();
    final message = _message.text;
    setState(() {
      _problem = message.trim().isEmpty
          ? _InputProblem.empty
          : message.length > spamMessageLimit
          ? _InputProblem.tooLong
          : null;
      _analysis = _problem == null ? analyzeMessage(message) : null;
    });
  }

  String _verdictText(AppLocalizations l10n, SpamVerdict verdict) =>
      switch (verdict) {
        SpamVerdict.notSpam => l10n.spamVerdictClean,
        SpamVerdict.spam => l10n.spamVerdictSpam,
        SpamVerdict.phishing => l10n.spamVerdictPhishing,
      };

  TextStyle? _highlight(SegmentKind kind) => switch (kind) {
    SegmentKind.normal => null,
    SegmentKind.spam => const TextStyle(
      color: Colors.red,
      fontWeight: FontWeight.bold,
    ),
    SegmentKind.phishing => const TextStyle(
      color: Colors.blue,
      fontWeight: FontWeight.bold,
    ),
  };

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final analysis = _analysis;
    final problem = _problem;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.spamTitle)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              key: const ValueKey('spam-message'),
              controller: _message,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: l10n.spamMessage,
                // Stays on screen: without it, spam in another language reads
                // as a safe message.
                helperText: l10n.spamEnglishOnly,
                helperMaxLines: 3,
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: FilledButton(
                onPressed: _check,
                child: Text(l10n.spamCheck),
              ),
            ),
            const SizedBox(height: 20),
            if (problem != null)
              Text(switch (problem) {
                _InputProblem.empty => l10n.spamEmpty,
                _InputProblem.tooLong => l10n.spamTooLong(spamMessageLimit),
              }, style: TextStyle(color: theme.colorScheme.error)),
            if (analysis != null) ...[
              Text(
                _verdictText(l10n, analysis.verdict),
                textAlign: TextAlign.center,
                style: theme.textTheme.titleLarge,
              ),
              const SizedBox(height: 20),
              Text.rich(
                TextSpan(
                  children: [
                    for (final segment in analysis.segments)
                      TextSpan(
                        text: segment.text,
                        style: _highlight(segment.kind),
                      ),
                  ],
                ),
                key: const ValueKey('spam-highlight'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
