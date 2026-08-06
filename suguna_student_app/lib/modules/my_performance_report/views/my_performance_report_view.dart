import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/resources/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../../core/widgets/app_app_bar.dart';
import '../../component/student_header.dart';
import '../controllers/my_performance_report_controller.dart';

class MyPerformanceReportView extends GetView<MyPerformanceReportController> {
  const MyPerformanceReportView({super.key});

  @override
  Widget build(BuildContext context) {
    final isTablet = ResponsiveHelper.isTablet(context);

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: const AppAppBar(title: AppStrings.myPerformanceReport),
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
              const SizedBox(height: 12),
              _buildTabSelector(isTablet),
              const SizedBox(height: 4),
              _buildTabContent(isTablet),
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
            const Icon(Icons.error_outline, size: 48, color: AppColors.error),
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
  // Tabs (chip selector + content, all within the page's single scroll view)
  // ---------------------------------------------------------------------------
  static const _tabLabels = [
    'Assignments',
    'Mock Exams',
    'School Exams',
    // 'Staff Remarks',
  ];

  Widget _buildTabSelector(bool isTablet) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: isTablet ? 24 : 16),
        itemCount: _tabLabels.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final isSelected = controller.selectedTabIndex.value == index;
          return InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () => controller.selectTab(index),
            child: Container(
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.primary
                    : AppColors.primary.withOpacity(0.08),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                _tabLabels[index],
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: isSelected ? Colors.white : AppColors.primary,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTabContent(bool isTablet) {
    switch (controller.selectedTabIndex.value) {
      case 0:
        return _buildAssignments(isTablet);
      case 1:
        return _buildMockExams(isTablet);
      case 2:
        return _buildSchoolExams(isTablet);
      default:
        return _buildStaffRemarks(isTablet);
    }
  }

  Widget _tabPane({
    required bool isTablet,
    required bool isEmpty,
    required String emptyMessage,
    required List<Widget> children,
  }) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        isTablet ? 24 : 16,
        12,
        isTablet ? 24 : 16,
        0,
      ),
      child: Column(children: isEmpty ? [_emptyState(emptyMessage)] : children),
    );
  }

  Widget _emptyState(String message) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 40),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.info_outline, size: 32, color: AppColors.textHint),
            const SizedBox(height: 8),
            Text(
              message,
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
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
      trailing: _yearDropdown(),
      child: _card(
        child: Column(
          children: [
            // Headline: combined score + batch rank + assignment avg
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
                const SizedBox(width: 10),
                Expanded(
                  child: _highlightCard(
                    label: 'Batch Rank',
                    value: controller.formatValue(s['batchRank']),
                    color: AppColors.info,
                    icon: Icons.leaderboard_outlined,
                    isTablet: isTablet,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _highlightCard(
                    label: 'Assignment Avg %',
                    value: controller.formatValue(
                      s['assignmentAvgPct'],
                      suffix: '%',
                    ),
                    color: AppColors.success,
                    icon: Icons.assignment_outlined,
                    isTablet: isTablet,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _metricsGrid(
              isTablet: isTablet,
              metrics: [
                MapEntry(
                  'Assignment CGPA',
                  controller.formatValue(s['assignmentAvgCgpa']),
                ),
                MapEntry(
                  'Mock Avg %',
                  controller.formatValue(s['mockAvgPct'], suffix: '%'),
                ),
                MapEntry(
                  'Mock Best %',
                  controller.formatValue(s['mockBestPct'], suffix: '%'),
                ),
                MapEntry(
                  'Mock Best Rank',
                  controller.formatValue(s['mockBestRank']),
                ),
                MapEntry(
                  'School Avg %',
                  controller.formatValue(s['schoolAvgPct'], suffix: '%'),
                ),
                MapEntry(
                  'School Best %',
                  controller.formatValue(s['schoolBestPct'], suffix: '%'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Lays metrics out in fixed, evenly-aligned columns (2 on phones, 4 on
  /// tablets) instead of a Wrap, so rows stay aligned regardless of label length.
  Widget _metricsGrid({
    required bool isTablet,
    required List<MapEntry<String, String>> metrics,
  }) {
    final columns = isTablet ? 6 : 3;
    final rows = <Widget>[];

    for (var i = 0; i < metrics.length; i += columns) {
      final rowItems = metrics.skip(i).take(columns).toList();
      final isLastRow = i + columns >= metrics.length;

      rows.add(
        Padding(
          padding: EdgeInsets.only(
            bottom: isLastRow ? 12 : 16,
            left: 12,
            top: 12,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var c = 0; c < columns; c++) ...[
                if (c > 0) const SizedBox(width: 12),
                Expanded(
                  child: c < rowItems.length
                      ? _metric(rowItems[c].key, rowItems[c].value)
                      : const SizedBox.shrink(),
                ),
              ],
            ],
          ),
        ),
      );
    }

    return Column(children: rows);
  }

  Widget _highlightCard({
    required String label,
    required String value,
    required Color color,
    required IconData icon,
    required bool isTablet,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isTablet ? 16 : 12,
        vertical: isTablet ? 14 : 10,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [color, color.withOpacity(0.75)],
        ),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white70, size: isTablet ? 18 : 16),
          SizedBox(height: isTablet ? 8 : 6),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: isTablet ? 18 : 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 11, color: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget _metric(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // Staff remarks
  // ---------------------------------------------------------------------------
  Widget _buildStaffRemarks(bool isTablet) {
    return _tabPane(
      isTablet: isTablet,
      isEmpty: controller.staffRemarks.isEmpty,
      emptyMessage: 'No staff remarks yet',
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
                    const Icon(
                      Icons.person_outline,
                      size: 16,
                      color: AppColors.textSecondary,
                    ),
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
    );
  }

  // ---------------------------------------------------------------------------
  // Assignments
  // ---------------------------------------------------------------------------
  Widget _buildAssignments(bool isTablet) {
    return _tabPane(
      isTablet: isTablet,
      isEmpty: controller.assignments.isEmpty,
      emptyMessage: 'No assignment records yet',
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
                    _statCell(
                      'Attempts',
                      controller.formatValue(a['attempts']),
                    ),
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
    );
  }

  // ---------------------------------------------------------------------------
  // Mock exams
  // ---------------------------------------------------------------------------
  Widget _buildMockExams(bool isTablet) {
    return _tabPane(
      isTablet: isTablet,
      isEmpty: controller.mockExams.isEmpty,
      emptyMessage: 'No mock exam records yet',
      children: controller.mockExams.map((exam) {
        final sections = List<Map<String, dynamic>>.from(
          exam['sectionResults'] ?? [],
        );
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _card(
            padding: EdgeInsets.zero,
            child: Theme(
              data: ThemeData(dividerColor: Colors.transparent),
              child: ExpansionTile(
                tilePadding: const EdgeInsets.symmetric(horizontal: 16),
                childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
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
                children: [...sections.map((sec) => _sectionResultRow(sec))],
              ),
            ),
          ),
        );
      }).toList(),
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
              _pill(
                'Correct',
                controller.formatValue(sec['correctCount']),
                AppColors.success,
              ),
              const SizedBox(width: 8),
              _pill(
                'Wrong',
                controller.formatValue(sec['wrongCount']),
                AppColors.error,
              ),
              const SizedBox(width: 8),
              _pill(
                'Skipped',
                controller.formatValue(sec['skippedCount']),
                AppColors.textSecondary,
              ),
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
    return _tabPane(
      isTablet: isTablet,
      isEmpty: controller.schoolExams.isEmpty,
      emptyMessage: 'No school exam records yet',
      children: controller.schoolExams.map((exam) {
        final subjects = List<Map<String, dynamic>>.from(
          exam['subjects'] ?? [],
        );
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _card(
            padding: EdgeInsets.zero,
            child: Theme(
              data: ThemeData(dividerColor: Colors.transparent),
              child: ExpansionTile(
                tilePadding: const EdgeInsets.symmetric(horizontal: 16),
                childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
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
                children: [...subjects.map((sub) => _schoolSubjectRow(sub))],
              ),
            ),
          ),
        );
      }).toList(),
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

  Widget _yearDropdown() {
    if (controller.academicYears.length <= 1) {
      return _chip(controller.academicYear.value, AppColors.primary);
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: controller.academicYear.value,
          isDense: true,
          icon: const Icon(
            Icons.expand_more,
            size: 18,
            color: AppColors.primary,
          ),
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: AppColors.primary,
          ),
          dropdownColor: AppColors.background,
          items: controller.academicYears
              .map(
                (year) =>
                    DropdownMenuItem<String>(value: year, child: Text(year)),
              )
              .toList(),
          onChanged: controller.onYearChanged,
        ),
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
            Text(label, style: TextStyle(fontSize: 11, color: color)),
          ],
        ),
      ),
    );
  }
}
