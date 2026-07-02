import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/resources/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../../core/widgets/app_app_bar.dart';
import '../../component/student_header.dart';
import '../controllers/my_performance_report_controller.dart';

class MyPerformanceReportView
    extends GetView<MyPerformanceReportController> {
  const MyPerformanceReportView({super.key});

  @override
  Widget build(BuildContext context) {
    final isTablet = ResponsiveHelper.isTablet(context);

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: const AppAppBar(
        title: AppStrings.myPerformanceReport,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.errorMessage.value.isNotEmpty) {
          return _buildError(isTablet);
        }

        return RefreshIndicator(
          onRefresh: controller.loadPerformance,
          child: ListView(
            padding: EdgeInsets.only(bottom: isTablet ? 32 : 24),
            children: [
              Container(
                color: AppColors.background,
                child: StudentHeader(isTablet: isTablet),
              ),
              _buildSummary(isTablet),
              _buildStaffRemarks(isTablet),
              _buildAssignments(isTablet),
              _buildMockExams(isTablet),
              _buildSchoolExams(isTablet),
            ],
          ),
        );
      }),
    );
  }

  // ---------------------------------------------------------------------------
  // Error state
  // ---------------------------------------------------------------------------
  Widget _buildError(bool isTablet) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(isTablet ? 32 : 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline,
                size: 48, color: AppColors.error),
            const SizedBox(height: 12),
            Text(
              controller.errorMessage.value.isEmpty
                  ? AppStrings.noPerformanceData
                  : AppStrings.performanceLoadFailed,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: controller.loadPerformance,
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Section scaffold
  // ---------------------------------------------------------------------------
  Widget _section({
    required String title,
    required bool isTablet,
    IconData? icon,
    Widget? trailing,
    required Widget child,
  }) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        isTablet ? 24 : 16,
        isTablet ? 20 : 16,
        isTablet ? 24 : 16,
        0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (icon != null) ...[
                Icon(icon, size: isTablet ? 22 : 20, color: AppColors.primary),
                const SizedBox(width: 8),
              ],
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: isTablet ? 18 : 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              if (trailing != null) trailing,
            ],
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }

  Widget _card({required Widget child, EdgeInsetsGeometry? padding}) {
    return Container(
      width: double.infinity,
      padding: padding ?? const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }

  // ---------------------------------------------------------------------------
  // Summary
  // ---------------------------------------------------------------------------
  Widget _buildSummary(bool isTablet) {
    final s = controller.summary;

    return _section(
      title: 'Overall Summary',
      isTablet: isTablet,
      icon: Icons.insights_outlined,
      trailing: _chip(controller.academicYear.value, AppColors.primary),
      child: Column(
        children: [
          // Headline: combined score + batch rank
          Row(
            children: [
              Expanded(
                child: _highlightCard(
                  label: 'Combined Score',
                  value: controller.formatValue(s['combinedScore']),
                  color: AppColors.primary,
                  icon: Icons.emoji_events_outlined,
                  isTablet: isTablet,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _highlightCard(
                  label: 'Batch Rank',
                  value: controller.formatValue(s['batchRank']),
                  color: AppColors.info,
                  icon: Icons.leaderboard_outlined,
                  isTablet: isTablet,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _card(
            child: Wrap(
              spacing: isTablet ? 24 : 16,
              runSpacing: 16,
              children: [
                _metric('Assignment Avg %',
                    controller.formatValue(s['assignmentAvgPct'], suffix: '%')),
                _metric('Assignment CGPA',
                    controller.formatValue(s['assignmentAvgCgpa'])),
                _metric('Mock Avg %',
                    controller.formatValue(s['mockAvgPct'], suffix: '%')),
                _metric('Mock Best %',
                    controller.formatValue(s['mockBestPct'], suffix: '%')),
                _metric('Mock Best Rank',
                    controller.formatValue(s['mockBestRank'])),
                _metric('School Avg %',
                    controller.formatValue(s['schoolAvgPct'], suffix: '%')),
                _metric('School Best %',
                    controller.formatValue(s['schoolBestPct'], suffix: '%')),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _highlightCard({
    required String label,
    required String value,
    required Color color,
    required IconData icon,
    required bool isTablet,
  }) {
    return Container(
      padding: EdgeInsets.all(isTablet ? 20 : 16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [color, color.withOpacity(0.75)],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.white70, size: isTablet ? 26 : 22),
          const SizedBox(height: 10),
          Text(
            value,
            style: TextStyle(
              fontSize: isTablet ? 30 : 26,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _metric(String label, String value) {
    return SizedBox(
      width: 100,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Staff remarks
  // ---------------------------------------------------------------------------
  Widget _buildStaffRemarks(bool isTablet) {
    if (controller.staffRemarks.isEmpty) return const SizedBox.shrink();

    return _section(
      title: 'Staff Remarks',
      isTablet: isTablet,
      icon: Icons.rate_review_outlined,
      child: Column(
        children: controller.staffRemarks.map((r) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    (r['remarks'] ?? '').toString(),
                    style: const TextStyle(
                      fontSize: 15,
                      color: AppColors.textPrimary,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.person_outline,
                          size: 16, color: AppColors.textSecondary),
                      const SizedBox(width: 4),
                      Text(
                        (r['staffName'] ?? 'Staff').toString(),
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        controller.formatDate(r['addedAt']),
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.textHint,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Assignments
  // ---------------------------------------------------------------------------
  Widget _buildAssignments(bool isTablet) {
    if (controller.assignments.isEmpty) return const SizedBox.shrink();

    return _section(
      title: 'Assignments',
      isTablet: isTablet,
      icon: Icons.assignment_outlined,
      child: Column(
        children: controller.assignments.map((a) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          (a['subjectName'] ?? '-').toString(),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                      _chip(
                        controller.formatValue(a['percentage'], suffix: '%'),
                        AppColors.success,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      _statCell('CGPA', controller.formatValue(a['cgpa'])),
                      _statCell('Attempts',
                          controller.formatValue(a['attempts'])),
                      _statCell(
                        'Marks',
                        '${controller.formatValue(a['obtainedMarks'])}/${controller.formatValue(a['totalMarks'])}',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Mock exams
  // ---------------------------------------------------------------------------
  Widget _buildMockExams(bool isTablet) {
    if (controller.mockExams.isEmpty) return const SizedBox.shrink();

    return _section(
      title: 'Mock Exams',
      isTablet: isTablet,
      icon: Icons.quiz_outlined,
      child: Column(
        children: controller.mockExams.map((exam) {
          final sections = List<Map<String, dynamic>>.from(
              exam['sectionResults'] ?? []);
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _card(
              padding: EdgeInsets.zero,
              child: Theme(
                data: ThemeData(dividerColor: Colors.transparent),
                child: ExpansionTile(
                  tilePadding:
                      const EdgeInsets.symmetric(horizontal: 16),
                  childrenPadding:
                      const EdgeInsets.fromLTRB(16, 0, 16, 12),
                  title: Text(
                    (exam['examName'] ?? '-').toString(),
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Row(
                      children: [
                        _chip(
                          controller.formatValue(exam['percentage'], suffix: '%'),
                          AppColors.info,
                        ),
                        const SizedBox(width: 8),
                        _chip(
                          'Rank ${controller.formatValue(exam['rank'])}',
                          AppColors.warning,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '${controller.formatValue(exam['obtainedMarks'])}/${controller.formatValue(exam['totalMarks'])}',
                          style: const TextStyle(
                            fontSize: 13,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  children: [
                    ...sections.map((sec) => _sectionResultRow(sec)),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _sectionResultRow(Map<String, dynamic> sec) {
    return Container(
      margin: const EdgeInsets.only(top: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.backgroundLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  (sec['subjectName'] ?? '-').toString(),
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              Text(
                '${controller.formatValue(sec['obtainedMarks'])}/${controller.formatValue(sec['totalMarks'])}',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              _pill('Correct', controller.formatValue(sec['correctCount']),
                  AppColors.success),
              const SizedBox(width: 8),
              _pill('Wrong', controller.formatValue(sec['wrongCount']),
                  AppColors.error),
              const SizedBox(width: 8),
              _pill('Skipped', controller.formatValue(sec['skippedCount']),
                  AppColors.textSecondary),
            ],
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // School exams
  // ---------------------------------------------------------------------------
  Widget _buildSchoolExams(bool isTablet) {
    return _section(
      title: 'School Exams',
      isTablet: isTablet,
      icon: Icons.school_outlined,
      child: controller.schoolExams.isEmpty
          ? _card(
              child: Row(
                children: const [
                  Icon(Icons.info_outline,
                      size: 20, color: AppColors.textHint),
                  SizedBox(width: 8),
                  Text(
                    'No school exam records yet',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            )
          : Column(
              children: controller.schoolExams.map((exam) {
                final subjects = List<Map<String, dynamic>>.from(
                    exam['subjects'] ?? []);
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _card(
                    padding: EdgeInsets.zero,
                    child: Theme(
                      data: ThemeData(dividerColor: Colors.transparent),
                      child: ExpansionTile(
                        tilePadding:
                            const EdgeInsets.symmetric(horizontal: 16),
                        childrenPadding:
                            const EdgeInsets.fromLTRB(16, 0, 16, 12),
                        title: Text(
                          (exam['examName'] ?? '-').toString(),
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Row(
                            children: [
                              _chip(
                                controller.formatValue(exam['percentage'],
                                    suffix: '%'),
                                AppColors.success,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                '${controller.formatValue(exam['obtainedMarks'])}/${controller.formatValue(exam['totalMarks'])}',
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                              const Spacer(),
                              Text(
                                controller.formatDate(exam['examDate']),
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: AppColors.textHint,
                                ),
                              ),
                            ],
                          ),
                        ),
                        children: [
                          ...subjects.map((sub) => _schoolSubjectRow(sub)),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
    );
  }

  Widget _schoolSubjectRow(Map<String, dynamic> sub) {
    final grade = sub['grade'];
    return Container(
      margin: const EdgeInsets.only(top: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.backgroundLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              (sub['subjectName'] ?? '-').toString(),
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          if (grade != null && grade.toString().isNotEmpty) ...[
            _chip(grade.toString(), AppColors.primary),
            const SizedBox(width: 8),
          ],
          _chip(
            controller.formatValue(sub['percentage'], suffix: '%'),
            AppColors.info,
          ),
          const SizedBox(width: 8),
          Text(
            '${controller.formatValue(sub['obtainedMarks'])}/${controller.formatValue(sub['maxMarks'])}',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Small reusable pieces
  // ---------------------------------------------------------------------------
  Widget _statCell(String label, String value) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _chip(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }

  Widget _pill(String label, String value, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 6),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
