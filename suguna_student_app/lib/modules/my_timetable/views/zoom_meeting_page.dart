import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// Loads a Zoom join link inside an in-app WebView so students don't have to
/// leave the app / open the Zoom app. Only used on school-managed tablets, so
/// it stays on Zoom's own pages and offers no way to a browser.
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

/// True for Zoom's own pages. Compared as a whole name or a real subdomain:
/// "zoom.us.example.com" and "myzoom.us" are not Zoom.
bool isZoomAddress(Uri? uri) {
  final host = uri?.host.toLowerCase() ?? '';
  return uri?.scheme == 'https' &&
      ['zoom.us', 'zoom.com'].any((d) => host == d || host.endsWith('.$d'));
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

                // Zoom's join page tries to hand off to the native app via a
                // custom scheme (e.g. zoommtg://) before falling back to its
                // browser client. A WebView can't load that and would fail
                // the whole page with an "unsupported scheme" error, so we
                // just ignore the attempt and let the page's own web-client
                // fallback take over.
                final isNonWebScheme = scheme != 'http' && scheme != 'https';

                // Zoom's pages link to app stores, help pages, social media
                // and search engines. Following one would turn this page into
                // an open web browser, so only Zoom itself may be opened.
                final leavesZoom = request.isMainFrame && !isZoomAddress(uri);

                if (isNonWebScheme || leavesZoom) {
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
          );
    _load();
  }

  void _load() {
    final uri = Uri.tryParse(widget.zoomUrl.trim());
    if (!isZoomAddress(uri)) {
      _isLoading = false;
      _errorMessage = 'This is not a Zoom link. Please tell your teacher.';
      return;
    }
    _controller.loadRequest(uri!);
  }

  void _retry() {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
      _load();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        centerTitle: true,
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
                onPressed: _retry,
                icon: const Icon(Icons.refresh),
                label: const Text('Try again'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
