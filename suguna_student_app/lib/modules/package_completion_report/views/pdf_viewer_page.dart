import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Stack(
        children: [
          _buildPdfView(),
          _buildPageCounter(), // 👈 overlay
        ],
      ),
    );
  }

  Widget _buildPdfView() {
    return PDFView(
      filePath: widget.filePath,

      enableSwipe: true,
      swipeHorizontal: true, // ✅ LEFT ↔ RIGHT
      pageSnap: true,
      pageFling: true,
      autoSpacing: false,

      onRender: (pages) {
        setState(() {
          _totalPages = pages ?? 0;
        });
      },

      onPageChanged: (page, _) {
        setState(() {
          _currentPage = page ?? 0;
        });
      },

      onError: (error) {
        debugPrint(error.toString());
      },
    );
  }


  Widget _buildPageCounter() {
    if (_totalPages == 0) return const SizedBox.shrink();

    return Positioned(
      bottom: 20,
      left: 0,
      right: 0,
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 8,
          ),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.6),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            '${_currentPage + 1} / $_totalPages',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
