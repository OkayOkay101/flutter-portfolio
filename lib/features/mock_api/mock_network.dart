import 'dart:async';

import 'package:flutter/foundation.dart';

/// What a failed request throws, in place of a network or server error.
class MockRequestException implements Exception {
  const MockRequestException(this.reason);

  final String reason;

  @override
  String toString() => 'MockRequestException: $reason';
}

/// Whether the next request is to fail.
class FailureSwitch extends ChangeNotifier implements ValueListenable<bool> {
  bool _armed = false;

  @override
  bool get value => _armed;

  set value(bool armed) {
    if (armed == _armed) return;
    _armed = armed;
    notifyListeners();
  }

  /// Uses up the failure, if one is armed. Pages send requests while the widget
  /// tree is being built, so listeners are only told afterwards.
  bool _take() {
    if (!_armed) return false;
    _armed = false;
    scheduleMicrotask(notifyListeners);
    return true;
  }
}

/// Stands in for the network: every request takes [delay], and the user can ask
/// for the next one to fail. Nothing leaves the device.
class MockNetwork {
  MockNetwork({this.delay = const Duration(milliseconds: 600)});

  final Duration delay;

  /// While true, the next request that starts fails and sets this back to false.
  final FailureSwitch failNext = FailureSwitch();

  /// Runs [handler], the "server side", unless this request is to fail.
  Future<T> send<T>(T Function() handler) async {
    final fail = failNext._take();
    await Future<void>.delayed(delay);
    if (fail) throw const MockRequestException('simulated failure');
    return handler();
  }
}
