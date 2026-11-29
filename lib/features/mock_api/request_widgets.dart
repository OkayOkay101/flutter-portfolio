import 'package:material_ui/material_ui.dart';

import '../../app/l10n_ext.dart';
import '../../app/widgets.dart';
import 'mock_network.dart';

/// Loading, error and retry handling for a page that sends one read request.
mixin RequestState<W extends StatefulWidget, D extends Object> on State<W> {
  D? _data;
  bool _failed = false;
  int _latest = 0;

  /// The request that fetches what the page shows.
  Future<D> request();

  /// The reply, or null while loading or after an error.
  D? get data => _data;

  @override
  void initState() {
    super.initState();
    reload();
  }

  Future<void> reload() async {
    final number = ++_latest;
    if (_data != null || _failed) {
      setState(() {
        _data = null;
        _failed = false;
      });
    }
    D? reply;
    try {
      reply = await request();
    } on Exception catch (error) {
      debugPrint('Request failed: $error');
    }
    // A reply that a newer request has overtaken is dropped.
    if (!mounted || number != _latest) return;
    setState(() {
      _data = reply;
      _failed = reply == null;
    });
  }

  Widget requestBody({
    required String errorMessage,
    required Widget Function(D data) builder,
  }) {
    if (_failed) return ErrorRetry(message: errorMessage, onRetry: reload);
    final data = _data;
    if (data == null) return const Center(child: CircularProgressIndicator());
    return builder(data);
  }
}

/// Arms one simulated failure, so the error and Retry states can be seen.
class FailureChip extends StatelessWidget {
  const FailureChip({required this.network, super.key});

  final MockNetwork network;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: network.failNext,
      builder: (context, armed, _) => FilterChip(
        label: Text(context.l10n.commonSimulateFailure),
        selected: armed,
        onSelected: (selected) => network.failNext.value = selected,
      ),
    );
  }
}

/// The failure switch and a button that sends the request again.
class RequestControls extends StatelessWidget {
  const RequestControls({
    required this.network,
    required this.onReload,
    super.key,
  });

  final MockNetwork network;
  final VoidCallback onReload;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(start: 12, end: 4),
      child: Row(
        children: [
          Expanded(
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: FailureChip(network: network),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: context.l10n.commonReload,
            onPressed: onReload,
          ),
        ],
      ),
    );
  }
}
