import 'package:material_ui/material_ui.dart';

import '../../app/widgets.dart';

/// Loading, error and retry handling shared by the database pages.
mixin DbPage<W extends StatefulWidget, D> on State<W> {
  D? _data;
  bool _failed = false;
  Future<void> Function()? _unsaved;

  /// Reads everything the page shows.
  Future<D> load();

  /// The loaded data, or null while loading or after an error.
  D? get data => _failed ? null : _data;

  @override
  void initState() {
    super.initState();
    run();
  }

  /// Runs [write], if given, then reloads. Returns whether the write succeeded.
  /// A write that failed is kept, so that Retry runs it again; one that
  /// succeeded is never repeated, even if the reload after it fails.
  Future<bool> run([Future<void> Function()? write]) async {
    var written = false;
    try {
      await write?.call();
      written = true;
      final loaded = await load();
      if (mounted) {
        setState(() {
          _data = loaded;
          _failed = false;
        });
      }
    } catch (error) {
      debugPrint('Database error: $error');
      if (mounted) {
        setState(() {
          _failed = true;
          _unsaved = written ? null : write;
        });
      }
    }
    return written;
  }

  void _retry() {
    final write = _unsaved;
    // Showing the spinner also stops a second tap from writing twice.
    setState(() {
      _unsaved = null;
      _failed = false;
      _data = null;
    });
    run(write);
  }

  Widget dbBody({
    required String errorMessage,
    required Widget Function(D data) builder,
  }) {
    if (_failed) return ErrorRetry(message: errorMessage, onRetry: _retry);
    final loaded = _data;
    if (loaded == null) {
      return const Center(child: CircularProgressIndicator());
    }
    return builder(loaded);
  }
}
