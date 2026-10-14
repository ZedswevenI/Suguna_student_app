import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// Loads a Zoom join link inside an in-app WebView so students don't have to
/// leave the app / open the Zoom app. Falls back to an external browser via
/// the app bar action, since Zoom's web client can be unreliable over
/// WebRTC inside an embedded WebView on some devices.
class ZoomMeetingPage extends StatefulWidget {
  final String zoomUrl;
  final String title;

  const ZoomMeetingPage({
    super.key,
    required this.zoomUrl,
    this.title = 'Zoom Meeting',
  });

  @override
  State<ZoomMeetingPage> createState() => _ZoomMeetingPageState();
}

class _ZoomMeetingPageState extends State<ZoomMeetingPage> {
  late final WebViewController _controller;
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _controller =
        WebViewController(
            onPermissionRequest: (request) {
              debugPrint('[ZoomMeetingPage] permission request: ${request.types}');
              request.grant();
            },
          )
          ..setJavaScriptMode(JavaScriptMode.unrestricted)
          ..setBackgroundColor(Colors.white)
          ..setOnConsoleMessage((message) {
            debugPrint('[ZoomMeetingPage] console: ${message.level} ${message.message}');
          })
          ..setNavigationDelegate(
            NavigationDelegate(
              onPageStarted: (url) {
                debugPrint('[ZoomMeetingPage] page started: $url');
                if (!mounted) return;
                setState(() {
                  _isLoading = true;
                  _errorMessage = null;
                });
              },
              onPageFinished: (url) {
                debugPrint('[ZoomMeetingPage] page finished: $url');
                if (!mounted) return;
                setState(() => _isLoading = false);
              },
              onNavigationRequest: (request) {
                final uri = Uri.tryParse(request.url);
                final scheme = uri?.scheme;
                final host = uri?.host ?? '';

                // Zoom's join page tries to hand off to the native app via a
                // custom scheme (e.g. zoommtg://) before falling back to its
                // browser client. A WebView can't load that and would fail
                // the whole page with an "unsupported scheme" error, so we
                // just ignore the attempt and let the page's own web-client
                // fallback take over.
                final isNonWebScheme = scheme != 'http' && scheme != 'https';

                // The "Open" / "Install" banner Zoom shows for its native app
                // links straight to the Play Store / App Store listing. We
                // want students to stay inside this in-app browser, so that
                // navigation is blocked too instead of taking over the page.
                final isAppStoreLink =
                    host.contains('play.google.com') ||
                    host.contains('apps.apple.com') ||
                    host.contains('itunes.apple.com');

                if (isNonWebScheme || isAppStoreLink) {
                  debugPrint('[ZoomMeetingPage] blocked navigation: ${request.url}');
                  return NavigationDecision.prevent;
                }
                return NavigationDecision.navigate;
              },
              onWebResourceError: (error) {
                debugPrint(
                  '[ZoomMeetingPage] resource error (mainFrame=${error.isForMainFrame}): '
                  '${error.errorType} ${error.errorCode} ${error.description} ${error.url}',
                );
                // Zoom's join page loads several iframes/trackers that can
                // fail independently of the meeting itself; only a failure
                // on the main frame means the meeting page failed to load.
                if (!mounted || error.isForMainFrame == false) return;
                setState(() {
                  _isLoading = false;
                  _errorMessage = error.description;
                });
              },
            ),
          )
          ..loadRequest(Uri.parse(widget.zoomUrl));
  }

  Future<void> _openExternally() async {
    final uri = Uri.parse(widget.zoomUrl);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.open_in_browser),
            tooltip: 'Open in browser',
            onPressed: _openExternally,
          ),
        ],
      ),
      body: Stack(
        children: [
          WebViewWidget(controller: _controller),
          if (_isLoading) const Center(child: CircularProgressIndicator()),
          if (_errorMessage != null) _buildError(),
        ],
      ),
    );
  }

  Widget _buildError() {
    return Container(
      color: Colors.white,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, size: 48, color: Colors.red),
              const SizedBox(height: 12),
              Text(
                'Could not load the meeting.\n$_errorMessage',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.red),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: _openExternally,
                icon: const Icon(Icons.open_in_new),
                label: const Text('Open in Browser Instead'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
