


import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_app_bar.dart';
import '../../../core/widgets/app_text.dart';
import '../controllers/my_circulars_controller.dart';

class ViewCirculars extends  GetView<MyCircularsController> {
  const ViewCirculars({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppAppBar(title: "Circular"),
      body:  Column(
        spacing: 12,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            "Tuesday, September 2, 2025",
            style: AppTextStyle.titleMedium,
            color: AppColors.primary,
            fontSize:16,
          ),
          AppText(  "School parents meeting",
            style: AppTextStyle.bodyLarge,
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
          Divider(),
          AppText("Parents meeting will be held on 18th jan",
            style: AppTextStyle.bodyLarge,
            fontSize: 16,
            color: AppColors.textPrimary,
          ),
        ],
      ).paddingAll(16),
    );
  }
}