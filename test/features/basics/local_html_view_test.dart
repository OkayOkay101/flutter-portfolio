// A fake WebView platform has to implement the platform interface, which
// webview_flutter brings in. Only this test imports it.
// ignore_for_file: depend_on_referenced_packages

import 'package:flutter_portfolio/features/basics/html_view.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:webview_flutter_platform_interface/webview_flutter_platform_interface.dart';

/// Records what the app asks the WebView to do. Anything not overridden here,
/// loading a URL for example, throws.
class _Controller extends PlatformWebViewController {
  _Controller(super.params) : super.implementation();

  final calls = <String>[];
  JavaScriptMode? javaScriptMode;
  _Delegate? delegate;

  @override
  Future<void> setJavaScriptMode(JavaScriptMode javaScriptMode) async {
    calls.add('javaScript');
    this.javaScriptMode = javaScriptMode;
  }

  @override
  Future<void> setPlatformNavigationDelegate(
    PlatformNavigationDelegate handler,
  ) async {
    calls.add('delegate');
    delegate = handler as _Delegate;
  }

  @override
  Future<void> loadHtmlString(String html, {String? baseUrl}) async {
    calls.add('html $html ${baseUrl ?? '(no base URL)'}');
  }
}

class _Delegate extends PlatformNavigationDelegate {
  _Delegate(super.params) : super.implementation();

  NavigationRequestCallback? onRequest;

  @override
  Future<void> setOnNavigationRequest(
    NavigationRequestCallback onNavigationRequest,
  ) async {
    onRequest = onNavigationRequest;
  }
}

class _Widget extends PlatformWebViewWidget {
  _Widget(super.params) : super.implementation();

  @override
  Widget build(BuildContext context) => const SizedBox.expand();
}

class _Platform extends WebViewPlatform {
  final controllers = <_Controller>[];

  @override
  PlatformWebViewController createPlatformWebViewController(
    PlatformWebViewControllerCreationParams params,
  ) {
    final controller = _Controller(params);
    controllers.add(controller);
    return controller;
  }

  @override
  PlatformNavigationDelegate createPlatformNavigationDelegate(
    PlatformNavigationDelegateCreationParams params,
  ) => _Delegate(params);

  @override
  PlatformWebViewWidget createPlatformWebViewWidget(
    PlatformWebViewWidgetCreationParams params,
  ) => _Widget(params);
}

void main() {
  late _Platform platform;

  setUp(() => WebViewPlatform.instance = platform = _Platform());

  Future<void> pumpView(WidgetTester tester, String html) => tester.pumpWidget(
    Directionality(
      textDirection: TextDirection.ltr,
      child: LocalHtmlView(html),
    ),
  );

  testWidgets('JavaScript is off and navigation is guarded before loading', (
    tester,
  ) async {
    await pumpView(tester, 'one');
    final controller = platform.controllers.single;
    expect(controller.javaScriptMode, JavaScriptMode.disabled);
    expect(controller.calls, [
      'javaScript',
      'delegate',
      'html one (no base URL)',
    ]);
  });

  testWidgets('every navigation is refused', (tester) async {
    await pumpView(tester, 'one');
    final onRequest = platform.controllers.single.delegate!.onRequest!;
    for (final url in ['about:blank', 'file:///x', 'intent://x', 'data:,x']) {
      for (final isMainFrame in [true, false]) {
        expect(
          await onRequest(
            NavigationRequest(url: url, isMainFrame: isMainFrame),
          ),
          NavigationDecision.prevent,
        );
      }
    }
  });

  testWidgets('new text reloads the same view, unchanged text does not', (
    tester,
  ) async {
    await pumpView(tester, 'one');
    await pumpView(tester, 'one');
    await pumpView(tester, 'two');
    expect(platform.controllers, hasLength(1));
    expect(
      platform.controllers.single.calls.where((c) => c.startsWith('html')),
      ['html one (no base URL)', 'html two (no base URL)'],
    );
  });
}
