import 'package:material_ui/material_ui.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// Shows an HTML document the app built itself. Widget tests replace it.
Widget Function(String html) buildHtmlView = LocalHtmlView.new;

/// A WebView that only ever shows the given document: JavaScript is off, every
/// navigation is refused and no URL is loaded.
class LocalHtmlView extends StatefulWidget {
  const LocalHtmlView(this.html, {super.key});

  final String html;

  @override
  State<LocalHtmlView> createState() => _LocalHtmlViewState();
}

class _LocalHtmlViewState extends State<LocalHtmlView> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();
    // The calls reach the platform in this order, so both guards are in place
    // before anything is shown. Loading a string is not a navigation.
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.disabled)
      ..setNavigationDelegate(
        NavigationDelegate(
          onNavigationRequest: (_) => NavigationDecision.prevent,
        ),
      )
      ..loadHtmlString(widget.html);
  }

  @override
  void didUpdateWidget(LocalHtmlView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.html != oldWidget.html) _controller.loadHtmlString(widget.html);
  }

  @override
  Widget build(BuildContext context) => WebViewWidget(controller: _controller);
}
