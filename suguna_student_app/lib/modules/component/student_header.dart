



import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:suguna_student_app/core/services/auth_api_service.dart';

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
    AuthApiService authApiService = AuthApiService();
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
            authApiService.getUserData()?['name'],
            style: AppTextStyle.titleLarge,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
            fontSize: 22,
            maxLines: 2,
            overflow: TextOverflow.visible,
          ),
        ),

        const SizedBox(width: 24),

        // Enrolment
        _infoColumn(
          label: AppStrings.enrolmentNo,
          value:  authApiService.getUserData()?['admissionNo'],
          alignEnd: true,
          isTablet: true,
        ),

        const SizedBox(width: 32),

        // Batch
        _infoColumn(
          label: AppStrings.batchCode,
          value:  authApiService.getUserData()?['batchCode'] ?? '',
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
    AuthApiService authApiService = AuthApiService();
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
              authApiService.getUserData()?['name'],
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
              value:  authApiService.getUserData()?['admissionNo'],
              alignEnd: false,
              isTablet: false,
            ),
            _infoColumn(
              label: AppStrings.batchCode,
              value:  authApiService.getUserData()?['batchCode'],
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
