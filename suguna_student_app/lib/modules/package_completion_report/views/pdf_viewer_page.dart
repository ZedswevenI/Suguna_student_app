import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

import '../../../core/services/api_service.dart';

class PdfViewerPage extends StatefulWidget {
  final String filePath;
  final String title;

  const PdfViewerPage({
    super.key,
    required this.filePath,
    required this.title,
  });

  @override
  State<PdfViewerPage> createState() => _PdfViewerPageState();
}

class _PdfViewerPageState extends State<PdfViewerPage> {
  int _currentPage = 0;
  int _totalPages = 0;
  String _localPath = '';
  bool _isDownloading = true;
  String? _errorMessage;
  PDFViewController? _pdfController;
  double? _sliderValue; // non-null while the user is dragging the slider

  @override
  void initState() {
    super.initState();
    _downloadPdf();
  }

  Future<void> _downloadPdf() async {
    try {
      setState(() {
        _isDownloading = true;
        _errorMessage = null;
      });

      final response = await http.post(
        Uri.parse('${ApiService.baseUrl}/ims/download'),
        body: {'url': widget.filePath},
      );

      if (response.statusCode == 200) {
        final dir = await getTemporaryDirectory();
        final file = File('${dir.path}/temp_${DateTime.now().millisecondsSinceEpoch}.pdf');
        await file.writeAsBytes(response.bodyBytes);
        setState(() {
          _localPath = file.path;
          _isDownloading = false;
        });
      } else {
        setState(() {
          _errorMessage = 'Failed to load PDF (${response.statusCode})';
          _isDownloading = false;
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = 'Something went wrong: $e';
        _isDownloading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        centerTitle: true,
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    // ── Downloading ──────────────────────────────────────────────
    if (_isDownloading) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text(
              'Loading PDF...',
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
          ],
        ),
      );
    }

    // ── Error ────────────────────────────────────────────────────
    if (_errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, size: 48, color: Colors.red),
              const SizedBox(height: 12),
              Text(
                _errorMessage!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.red),
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: _downloadPdf,
                icon: const Icon(Icons.refresh),
                label: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    // ── PDF Viewer ───────────────────────────────────────────────
    return Column(
      children: [
        Expanded(
          child: PDFView(
            filePath: _localPath,
            enableSwipe: true,
            swipeHorizontal: true,
            pageSnap: true,
            pageFling: true,
            autoSpacing: false,
            onViewCreated: (controller) => _pdfController = controller,
            onRender: (pages) {
              setState(() => _totalPages = pages ?? 0);
            },
            onPageChanged: (page, _) {
              setState(() => _currentPage = page ?? 0);
            },
            onError: (error) {
              setState(() => _errorMessage = error.toString());
            },
          ),
        ),
        _buildPageNavigator(),
      ],
    );
  }

  Future<void> _goToPage(int page) async {
    if (_pdfController == null || _totalPages == 0) return;
    final target = page.clamp(0, _totalPages - 1);
    await _pdfController!.setPage(target);
    setState(() => _currentPage = target);
  }

  Future<void> _showGoToPageDialog() async {
    final controller = TextEditingController();
    final page = await showDialog<int>(
      context: context,
      builder: (ctx) {
        void submit() {
          final value = int.tryParse(controller.text.trim());
          if (value != null && value >= 1 && value <= _totalPages) {
            Navigator.pop(ctx, value);
          }
        }

        return AlertDialog(
          title: const Text('Go to page'),
          content: TextField(
            controller: controller,
            autofocus: true,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: InputDecoration(hintText: '1 - $_totalPages'),
            onSubmitted: (_) => submit(),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            TextButton(onPressed: submit, child: const Text('Go')),
          ],
        );
      },
    );
    controller.dispose();
    if (page != null) _goToPage(page - 1);
  }

  Widget _buildPageNavigator() {
    if (_totalPages == 0) return const SizedBox.shrink();

    final displayPage = (_sliderValue ?? _currentPage.toDouble()).round();

    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(4, 4, 4, 4),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 6,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          children: [
            IconButton(
              icon: const Icon(Icons.chevron_left),
              onPressed:
                  _currentPage > 0 ? () => _goToPage(_currentPage - 1) : null,
            ),
            Expanded(
              child: _totalPages > 1
                  ? Slider(
                      min: 0,
                      max: (_totalPages - 1).toDouble(),
                      divisions: _totalPages - 1,
                      value: displayPage.toDouble(),
                      label: '${displayPage + 1}',
                      onChanged: (v) => setState(() => _sliderValue = v),
                      onChangeEnd: (v) {
                        setState(() => _sliderValue = null);
                        _goToPage(v.round());
                      },
                    )
                  : const SizedBox.shrink(),
            ),
            IconButton(
              icon: const Icon(Icons.chevron_right),
              onPressed: _currentPage < _totalPages - 1
                  ? () => _goToPage(_currentPage + 1)
                  : null,
            ),
            InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: _showGoToPageDialog,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.6),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${displayPage + 1} / $_totalPages',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
          ],
        ),
      ),
    );
  }
}
