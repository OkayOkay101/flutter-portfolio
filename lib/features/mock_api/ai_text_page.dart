import 'package:material_ui/material_ui.dart';

import '../../app/l10n_ext.dart';
import '../../app/widgets.dart';
import '../../l10n/app_localizations.dart';
import 'ai_text_service.dart';
import 'request_widgets.dart';

String _replyText(AppLocalizations l10n, AiReplyTopic topic) => switch (topic) {
  AiReplyTopic.greeting => l10n.aiTextReplyGreeting,
  AiReplyTopic.flutter => l10n.aiTextReplyFlutter,
  AiReplyTopic.weather => l10n.aiTextReplyWeather,
  AiReplyTopic.food => l10n.aiTextReplyFood,
  AiReplyTopic.study => l10n.aiTextReplyStudy,
  AiReplyTopic.generalA => l10n.aiTextReplyGeneralA,
  AiReplyTopic.generalB => l10n.aiTextReplyGeneralB,
  AiReplyTopic.generalC => l10n.aiTextReplyGeneralC,
};

class AiTextPage extends StatefulWidget {
  const AiTextPage({super.key});

  @override
  State<AiTextPage> createState() => _AiTextPageState();
}

class _AiTextPageState extends State<AiTextPage> {
  final AiTextService _service = aiTextService;
  final _prompt = TextEditingController();
  String _sent = '';
  bool _promptMissing = false;
  bool _loading = false;
  bool _failed = false;
  AiReplyTopic? _reply;

  @override
  void dispose() {
    _prompt.dispose();
    super.dispose();
  }

  void _submit() {
    if (_loading) return;
    final prompt = _prompt.text.trim();
    setState(() => _promptMissing = prompt.isEmpty);
    if (prompt.isEmpty) return;
    _sent = prompt;
    _generate();
  }

  /// Sends [_sent]. Retry calls this again.
  Future<void> _generate() async {
    setState(() {
      _loading = true;
      _failed = false;
      _reply = null;
    });
    AiReplyTopic? reply;
    try {
      reply = await _service.generate(_sent);
    } on Exception catch (error) {
      debugPrint('Request failed: $error');
    }
    if (!mounted) return;
    setState(() {
      _loading = false;
      _reply = reply;
      _failed = reply == null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final reply = _reply;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.aiTextTitle)),
      body: Column(
        children: [
          const MockDataBanner(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(l10n.aiTextNotice),
                  const SizedBox(height: 16),
                  TextField(
                    key: const ValueKey('aiText-prompt'),
                    controller: _prompt,
                    maxLength: 500,
                    minLines: 1,
                    maxLines: 4,
                    textInputAction: TextInputAction.send,
                    onSubmitted: (_) => _submit(),
                    decoration: InputDecoration(
                      labelText: l10n.aiTextPrompt,
                      errorText: _promptMissing
                          ? l10n.aiTextPromptRequired
                          : null,
                    ),
                  ),
                  Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      FailureChip(network: _service.network),
                      FilledButton(
                        key: const ValueKey('aiText-generate'),
                        onPressed: _loading ? null : _submit,
                        child: Text(l10n.aiTextGenerate),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  if (_loading)
                    const Center(child: CircularProgressIndicator()),
                  if (_failed)
                    ErrorRetry(message: l10n.aiTextError, onRetry: _generate),
                  if (reply != null)
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.aiTextReplyLabel,
                              style: Theme.of(context).textTheme.labelLarge,
                            ),
                            const SizedBox(height: 8),
                            SelectableText(_replyText(l10n, reply)),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
