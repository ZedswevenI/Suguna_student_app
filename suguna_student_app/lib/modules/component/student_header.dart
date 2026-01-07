



import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/resources/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/app_text.dart';

class StudentHeader extends StatelessWidget {
  final bool isTablet;
  const StudentHeader({super.key, required this.isTablet});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isTablet ? 24 : 16),
      child: isTablet ? _tabletHeader() : _mobileHeader(),
    );
  }

  // ---------------------------------------------------------------------------
  // TABLET HEADER
  // ---------------------------------------------------------------------------
  Widget _tabletHeader() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Avatar
        Container(
          width: 72,
          height: 72,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.backgroundLight,
            border: Border.all(
              color: AppColors.accentLight,
              width: 2,
            ),
          ),
          child: Icon(
            Icons.school,
            size: 40,
            color: AppColors.accent,
          ),
        ),

        const SizedBox(width: 20),

        // Name (Expanded so right section never overlaps)
        Expanded(
          child: AppText(
            "AARADHYA SANVI",
            style: AppTextStyle.titleLarge,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
            fontSize: 22,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),

        const SizedBox(width: 24),

        // Enrolment
        _infoColumn(
          label: AppStrings.enrolmentNo,
          value: "4343434343434",
          alignEnd: true,
          isTablet: true,
        ),

        const SizedBox(width: 32),

        // Batch
        _infoColumn(
          label: AppStrings.batchCode,
          value: "MU123443",
          alignEnd: true,
          isTablet: true,
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // MOBILE HEADER
  // ---------------------------------------------------------------------------
  Widget _mobileHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.backgroundLight,
                border: Border.all(
                  color: AppColors.accentLight,
                  width: 2,
                ),
              ),
              child: Icon(
                Icons.school,
                size: 32,
                color: AppColors.accent,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                "AARADHYA SANVI",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 16),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _infoColumn(
              label: AppStrings.enrolmentNo,
              value: "3243434343434",
              alignEnd: false,
              isTablet: false,
            ),
            _infoColumn(
              label: AppStrings.batchCode,
              value: "MU12132334",
              alignEnd: true,
              isTablet: false,
            ),
          ],
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // REUSABLE INFO COLUMN
  // ---------------------------------------------------------------------------
  Widget _infoColumn({
    required String label,
    required String value,
    required bool alignEnd,
    required bool isTablet,
  }) {
    return Column(
      crossAxisAlignment:
      alignEnd ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        AppText(
          label,
          style: AppTextStyle.labelMedium,
          color: AppColors.textSecondary,
          fontSize: isTablet ? 14 : 12,
        ),
        const SizedBox(height: 4),
        AppText(
          value,
          style: AppTextStyle.bodyLarge,
          fontWeight: FontWeight.bold,
          color: AppColors.textPrimary,
          fontSize: isTablet ? 18 : 16,
        ),
      ],
    );
  }
}
