import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:suguna_student_app/core/routes/app_routes.dart';
import 'package:suguna_student_app/main.dart';
import '../../../core/resources/app_strings.dart';
import '../../../core/widgets/app_app_bar.dart';
import '../controllers/my_fiis_controller.dart';

/// Cozy Bookshelf Subject View
/// - Books on wooden shelves with embossed-style text
/// - One book per row is "pulled out" slightly to invite tapping
/// - Thick book spines with gold/silver accents
class SubjectMaterialsView extends GetView<MyFiisController> {
  const SubjectMaterialsView({super.key});


  static const List<_SpineStyle> _spines = [
    _SpineStyle(Color(0xFF2C3E50), Color(0xFFD4AF37), 76), // Navy + Gold
    _SpineStyle(Color(0xFF7B241C), Color(0xFFF5CBA7), 68), // Burgundy + Cream
    _SpineStyle(Color(0xFF1A5276), Color(0xFFAED6F1), 82), // Teal + Light Blue
    _SpineStyle(Color(0xFF4A235A), Color(0xFFD7BDE2), 72), // Purple + Lavender
    _SpineStyle(Color(0xFF186A3B), Color(0xFFA9DFBF), 64), // Forest + Mint
    _SpineStyle(Color(0xFF784212), Color(0xFFFAD7A0), 78), // Leather + Tan
    _SpineStyle(Color(0xFF1B2631), Color(0xFFD5D8DC), 70), // Charcoal + Silver
    _SpineStyle(Color(0xFF6C3483), Color(0xFFF5B7B1), 74), // Plum + Rose
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppAppBar(title: AppStrings.myFiis),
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
        return _buildBookshelf(context);
      }),
    );
  }

  static const double _bookSpacing = 8.0;
  static const double _shelfPadding = 12.0;
  static const double _shelfMargin = 12.0;
  static const int _booksPerRow = 3;

  Widget _buildBookshelf(BuildContext context) {
    final subjects = controller.subjects;

    return LayoutBuilder(
      builder: (context, constraints) {
        final booksPerRow = _booksPerRow;
        final shelvesCount = (subjects.length / booksPerRow).ceil();

        return SingleChildScrollView(
          child: Column(
            children: [
              // Header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Pull out a book to start studying",
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.brown[300],
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
              ),

              // Shelves
              for (int shelf = 0; shelf < shelvesCount; shelf++)
                _buildShelfSection(shelf, subjects, booksPerRow),

              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  Widget _buildShelfSection(
      int shelfIndex, List<Map<String, dynamic>> subjects, int booksPerRow) {
    final start = shelfIndex * booksPerRow;
    final end = (start + booksPerRow).clamp(0, subjects.length);
    final shelfSubjects = subjects.sublist(start, end);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: _shelfMargin),
      child: Column(
        children: [
          // Wall panel behind shelf
          Container(
            padding: EdgeInsets.fromLTRB(_shelfPadding, 16, _shelfPadding, 0),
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

          // Shelf plank (thick wood)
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
            // Wood grain lines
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
                          color: Colors.brown[800]!.withValues(alpha: 0.3),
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

  Widget _buildBookSpine(
      Map<String, dynamic> subject, int index) {
    final style = _spines[index % _spines.length];
    final name = subject['subjectName'] ?? '';
    final count = subject['materialCount'] ?? 0;

    const double height = 200.0;

    return GestureDetector(
      onTap: () {
        controller.loadFiisData(subject['subjectId']);
        navigatorKey.currentContext?.push(AppRoutes.myFiis);
      },
      child: Container(

        // "Pull out" effect — one book extends above the rest
        margin: const EdgeInsets.only(top: 0),
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            // Book body
            Container(
              width: 80,
              height: height,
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
                    margin:
                        const EdgeInsets.symmetric(horizontal: 14, vertical: 3),
                    color: style.accent.withValues(alpha: 0.5),
                  ),
                  // Title area (vertical text)
                  Expanded(
                    child: RotatedBox(
                      quarterTurns: 3,
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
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

                  // Material count — embossed circle
                  Container(
                    width: 30,
                    height: 30,
                    margin: const EdgeInsets.only(bottom: 6),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: style.accent, width: 1.5),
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
                    margin:
                        const EdgeInsets.symmetric(horizontal: 14, vertical: 3),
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

          ],
        ),
      ),
    );
  }
}

class _SpineStyle {
  final Color color;
  final Color accent;
  final double width;
  const _SpineStyle(this.color, this.accent, this.width);
}
