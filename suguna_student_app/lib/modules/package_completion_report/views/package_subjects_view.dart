import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:suguna_student_app/core/routes/app_routes.dart';
import 'package:suguna_student_app/main.dart';
import '../../../core/resources/app_strings.dart';
import '../../../core/widgets/app_app_bar.dart';
import '../controllers/package_completion_report_controller.dart';

/// Cozy Bookshelf — same library style as SubjectMaterialsView
class PackageSubjectsView
    extends GetView<PackageCompletionReportController> {
  const PackageSubjectsView({super.key});

  static const List<_SpineStyle> _spines = [
    _SpineStyle(Color(0xFF2C3E50), Color(0xFFD4AF37)),
    _SpineStyle(Color(0xFF7B241C), Color(0xFFF5CBA7)),
    _SpineStyle(Color(0xFF1A5276), Color(0xFFAED6F1)),
    _SpineStyle(Color(0xFF4A235A), Color(0xFFD7BDE2)),
    _SpineStyle(Color(0xFF186A3B), Color(0xFFA9DFBF)),
    _SpineStyle(Color(0xFF784212), Color(0xFFFAD7A0)),
    _SpineStyle(Color(0xFF1B2631), Color(0xFFD5D8DC)),
    _SpineStyle(Color(0xFF6C3483), Color(0xFFF5B7B1)),
  ];

  static const double _bookSpacing = 8.0;
  static const double _shelfPadding = 12.0;
  static const double _shelfMargin = 12.0;
  static const int _booksPerRow = 3;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppAppBar(title: AppStrings.packageCompletionReport),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
              child: CircularProgressIndicator(color: Colors.amber));
        }
        if (controller.subjects.isEmpty) {
          return Center(
              child: Text("No subjects available",
                  style: TextStyle(color: Colors.brown[200])));
        }
        return _buildBookshelf();
      }),
    );
  }

  Widget _buildBookshelf() {
    final subjects = controller.subjects;
    final shelvesCount = (subjects.length / _booksPerRow).ceil();

    return SingleChildScrollView(
      child: Column(
        children: [
          // Header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 16),
            child: Text(
              "Pull out a book to view packages",
              style: TextStyle(
                fontSize: 13,
                color: Colors.brown[300],
                fontStyle: FontStyle.italic,
              ),
            ),
          ),

          // Shelves
          for (int shelf = 0; shelf < shelvesCount; shelf++)
            _buildShelfSection(shelf, subjects),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildShelfSection(
      int shelfIndex, List<Map<String, dynamic>> subjects) {
    final start = shelfIndex * _booksPerRow;
    final end = (start + _booksPerRow).clamp(0, subjects.length);
    final shelfSubjects = subjects.sublist(start, end);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: _shelfMargin),
      child: Column(
        children: [
          // Wall panel behind shelf
          Container(
            padding:
                EdgeInsets.fromLTRB(_shelfPadding, 16, _shelfPadding, 0),
            decoration: BoxDecoration(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(8)),
              border: Border.all(
                color: Colors.brown[800]!.withValues(alpha: 0.5),
                width: 1,
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (int i = 0; i < shelfSubjects.length; i++) ...[
                  _buildBookSpine(shelfSubjects[i], start + i),
                  if (i < shelfSubjects.length - 1)
                    const SizedBox(width: _bookSpacing),
                ],
              ],
            ),
          ),

          // Shelf plank
          Container(
            height: 18,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.brown[700]!,
                  Colors.brown[500]!,
                  Colors.brown[600]!,
                  Colors.brown[400]!,
                  Colors.brown[700]!,
                ],
                stops: const [0.0, 0.2, 0.5, 0.8, 1.0],
              ),
              borderRadius:
                  const BorderRadius.vertical(bottom: Radius.circular(4)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.5),
                  offset: const Offset(0, 4),
                  blurRadius: 8,
                ),
              ],
            ),
            child: Row(
              children: List.generate(
                20,
                (_) => Expanded(
                  child: Container(
                    margin: const EdgeInsets.symmetric(
                        vertical: 4, horizontal: 0.5),
                    decoration: BoxDecoration(
                      border: Border(
                        right: BorderSide(
                          color:
                              Colors.brown[800]!.withValues(alpha: 0.3),
                          width: 0.5,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 10),
        ],
      ),
    );
  }

  Widget _buildBookSpine(Map<String, dynamic> subject, int index) {
    final style = _spines[index % _spines.length];
    final name = subject['subjectName'] ?? '';
    final count = subject['packageCount'] ?? 0;

    return GestureDetector(
      onTap: () {
        controller.loadData(subject['subjectId']);
        navigatorKey.currentContext
            ?.push(AppRoutes.packageCompletionReport);
      },
      child: Container(
        width: 80,
        height: 200,
        decoration: BoxDecoration(
          color: style.color,
          borderRadius:
              const BorderRadius.vertical(top: Radius.circular(4)),
          gradient: LinearGradient(
            colors: [
              style.color,
              Color.lerp(style.color, Colors.black, 0.15)!,
              style.color,
              Color.lerp(style.color, Colors.white, 0.05)!,
            ],
            stops: const [0.0, 0.3, 0.7, 1.0],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.4),
              offset: const Offset(2, 0),
              blurRadius: 3,
            ),
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.2),
              offset: const Offset(-1, 0),
              blurRadius: 2,
            ),
          ],
        ),
        child: Column(
          children: [
            const SizedBox(height: 12),

            // Top embossed decoration
            Container(
              height: 2,
              margin: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: style.accent,
                borderRadius: BorderRadius.circular(1),
              ),
            ),
            Container(
              height: 1,
              margin: const EdgeInsets.symmetric(
                  horizontal: 14, vertical: 3),
              color: style.accent.withValues(alpha: 0.5),
            ),

            // Title (vertical text)
            Expanded(
              child: RotatedBox(
                quarterTurns: 3,
                child: Center(
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8),
                    child: Text(
                      name.toUpperCase(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: style.accent,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.8,
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // Package count — embossed circle
            Container(
              width: 30,
              height: 30,
              margin: const EdgeInsets.only(bottom: 6),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border:
                    Border.all(color: style.accent, width: 1.5),
              ),
              child: Center(
                child: Text(
                  "$count",
                  style: TextStyle(
                    color: style.accent,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            // Bottom embossed decoration
            Container(
              height: 1,
              margin: const EdgeInsets.symmetric(
                  horizontal: 14, vertical: 3),
              color: style.accent.withValues(alpha: 0.5),
            ),
            Container(
              height: 2,
              margin: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: style.accent,
                borderRadius: BorderRadius.circular(1),
              ),
            ),

            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}

class _SpineStyle {
  final Color color;
  final Color accent;
  const _SpineStyle(this.color, this.accent);
}
