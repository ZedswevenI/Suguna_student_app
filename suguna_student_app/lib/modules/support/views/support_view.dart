import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:suguna_student_app/core/resources/app_strings.dart';
import 'package:suguna_student_app/core/theme/app_colors.dart';
import 'package:suguna_student_app/core/utils/responsive_helper.dart';
import 'package:suguna_student_app/core/widgets/app_app_bar.dart';
import 'package:suguna_student_app/core/widgets/app_text.dart';
import 'package:suguna_student_app/modules/support/controllers/support_controller.dart';

class SupportView extends GetView<SupportController> {
  const SupportView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppAppBar(title: AppStrings.support),
      body: Obx(() {
        if (controller.isLoading.value && !controller.isNewTicket.value) {
          return const Center(child: CircularProgressIndicator());
        }
        return LayoutBuilder(
          builder: (context, constraints) {
            if (ResponsiveHelper.isTablet(context)) {
              return _buildTabletLayout(context);
            } else {
              return _buildMobileLayout(context);
            }
          },
        );
      }),
    );
  }

  // Mobile Layout
  Widget _buildMobileLayout(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Section
          _buildHeader(context, isTablet: false),
          const SizedBox(height: 24),
          // Welcome Message
          _buildWelcomeMessage(context, isTablet: false),
          const SizedBox(height: 24),
          // Main Content
          if (controller.isNewTicket.value)
            _buildNewTicketForm(context, isTablet: false)
          else
            _buildExistingTickets(context, isTablet: false),
        ],
      ),
    );
  }

  // Tablet/iPad Layout
  Widget _buildTabletLayout(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 900),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(48),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Section
              _buildHeader(context, isTablet: true),
              const SizedBox(height: 32),
              // Welcome Message
              _buildWelcomeMessage(context, isTablet: true),
              const SizedBox(height: 32),
              // Main Content
              if (controller.isNewTicket.value)
                _buildNewTicketForm(context, isTablet: true)
              else
                _buildExistingTickets(context, isTablet: true),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, {required bool isTablet}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Name Section
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppText(
              AppStrings.name,
              style: AppTextStyle.labelSmall,
              color: Colors.grey[600],
            ),
            const SizedBox(height: 4),
            Obx(
              () => AppText(
                controller.studentName.value,
                style: AppTextStyle.titleMedium,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ],
        ),
        // Enrolment No. Section
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            AppText(
              AppStrings.enrolmentNo,
              style: AppTextStyle.labelSmall,
              color: Colors.grey[600],
            ),
            const SizedBox(height: 4),
            Obx(
              () => AppText(
                controller.enrolmentNo.value,
                style: AppTextStyle.titleMedium,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildWelcomeMessage(BuildContext context, {required bool isTablet}) {
    return Column(
      children: [
        AppText(
          AppStrings.weAreHappyToHelp,
          style: AppTextStyle.bodyLarge,
          color: AppColors.textPrimary,
          fontSize: isTablet ? 20 : null,
        ),
        SizedBox(height: isTablet ? 12 : 8),
        AppText(
          AppStrings.selectSupportArea,
          style: AppTextStyle.bodyMedium,
          color: Colors.grey[700],
          fontSize: isTablet ? 18 : null,
        ),
      ],
    );
  }

  Widget _buildNewTicketForm(BuildContext context, {required bool isTablet}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Area Selection
        AppText(
          AppStrings.area,
          style: AppTextStyle.labelLarge,
          color: AppColors.textPrimary,
          fontSize: isTablet ? 18 : null,
        ),
        SizedBox(height: isTablet ? 12 : 8),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey[400]!),
            borderRadius: BorderRadius.circular(isTablet ? 8 : 4),
          ),
          child: Obx(
            () => DropdownButton<String>(
              value: controller.selectedArea.value.isEmpty
                  ? null
                  : controller.selectedArea.value,
              hint: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: AppText(
                  AppStrings.select,
                  style: AppTextStyle.bodyMedium,
                ),
              ),
              isExpanded: true,
              underline: const SizedBox(),
              padding: EdgeInsets.symmetric(
                horizontal: isTablet ? 16 : 12,
                vertical: isTablet ? 8 : 0,
              ),
              items: controller.supportAreas.map((area) {
                return DropdownMenuItem<String>(
                  value: area,
                  child: AppText(
                    area,
                    style: AppTextStyle.bodyMedium,
                    fontSize: isTablet ? 18 : null,
                  ),
                );
              }).toList(),
              onChanged: (value) {
                controller.selectedArea.value = value ?? '';
              },
            ),
          ),
        ),
        SizedBox(height: isTablet ? 24 : 16),
        // Ticket Action Buttons
        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: () => controller.toggleTicketView(true),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: isTablet ? 18 : 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(isTablet ? 8 : 4),
                  ),
                ),
                child: AppText(
                  AppStrings.newTicket,
                  style: AppTextStyle.titleSmall,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                  fontSize: isTablet ? 18 : null,
                ),
              ),
            ),
            SizedBox(width: isTablet ? 24 : 16),
            TextButton(
              onPressed: () => controller.toggleTicketView(false),
              child: AppText(
                AppStrings.existingTickets,
                style: AppTextStyle.titleSmall,
                color: Colors.blue,
                fontSize: isTablet ? 18 : null,
              ),
            ),
          ],
        ),
        SizedBox(height: isTablet ? 32 : 24),
        // Subject Field
        AppText(
          AppStrings.supportSubject,
          style: AppTextStyle.labelLarge,
          color: Colors.black87,
          fontSize: isTablet ? 18 : null,
        ),
        SizedBox(height: isTablet ? 12 : 8),
        TextField(
          controller: controller.subjectController,
          style: TextStyle(fontSize: isTablet ? 18 : null),
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(isTablet ? 8 : 4),
            ),
            contentPadding: EdgeInsets.all(isTablet ? 16 : 12),
          ),
        ),
        SizedBox(height: isTablet ? 24 : 16),
        // Details Field
        AppText(
          AppStrings.details,
          style: AppTextStyle.labelLarge,
          color: Colors.black87,
          fontSize: isTablet ? 18 : null,
        ),
        SizedBox(height: isTablet ? 12 : 8),
        TextField(
          controller: controller.detailsController,
          style: TextStyle(fontSize: isTablet ? 18 : null),
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(isTablet ? 8 : 4),
            ),
            contentPadding: EdgeInsets.all(isTablet ? 16 : 12),
          ),
          maxLines: isTablet ? 7 : 5,
        ),
        SizedBox(height: isTablet ? 32 : 24),
        // Security Code Section
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Security Code Image
            Obx(
              () => Container(
                width: isTablet ? 160 : 120,
                height: isTablet ? 70 : 50,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.red, width: 2),
                  borderRadius: BorderRadius.circular(isTablet ? 8 : 4),
                  color: Colors.grey[100],
                ),
                child: Center(
                  child: AppText(
                    controller.securityCodeImage.value,
                    style: AppTextStyle.titleMedium,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                    fontSize: isTablet ? 24 : null,
                  ),
                ),
              ),
            ),
            SizedBox(width: isTablet ? 16 : 12),
            // Refresh Link
            Padding(
              padding: EdgeInsets.only(top: isTablet ? 24 : 16),
              child: TextButton(
                onPressed: controller.refreshSecurityCode,
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: AppText(
                  AppStrings.refreshSecurityCode,
                  style: AppTextStyle.bodyMedium,
                  color: Colors.blue,
                  fontSize: isTablet ? 18 : null,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: isTablet ? 16 : 12),
        // Security Code Input
        AppText(
          AppStrings.enterSecurityCode,
          style: AppTextStyle.labelLarge,
          color: Colors.black87,
          fontSize: isTablet ? 18 : null,
        ),
        SizedBox(height: isTablet ? 12 : 8),
        TextField(
          controller: controller.securityCodeController,
          style: TextStyle(fontSize: isTablet ? 18 : null),
          decoration: InputDecoration(
            hintText: AppStrings.enterSecurityCode,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(isTablet ? 8 : 4),
            ),
            contentPadding: EdgeInsets.all(isTablet ? 16 : 12),
          ),
        ),
        SizedBox(height: isTablet ? 40 : 32),
        // Create Support Ticket Button
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: controller.submitTicket,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(vertical: isTablet ? 20 : 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(isTablet ? 8 : 4),
              ),
            ),
            child: AppText(
              AppStrings.createSupportTicket,
              style: AppTextStyle.titleSmall,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              fontSize: isTablet ? 18 : null,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildExistingTickets(BuildContext context, {required bool isTablet}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Ticket Action Buttons
        Row(
          children: [
            TextButton(
              onPressed: () => controller.toggleTicketView(true),
              child: AppText(
                AppStrings.newTicket,
                style: AppTextStyle.titleSmall,
                color: Colors.blue,
                fontSize: isTablet ? 18 : null,
              ),
            ),
            SizedBox(width: isTablet ? 24 : 16),
            Expanded(
              child: ElevatedButton(
                onPressed: () => controller.toggleTicketView(false),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: isTablet ? 18 : 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(isTablet ? 8 : 4),
                  ),
                ),
                child: AppText(
                  AppStrings.existingTickets,
                  style: AppTextStyle.titleSmall,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                  fontSize: isTablet ? 18 : null,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: isTablet ? 32 : 24),
        // Tickets List
        if (controller.supportTickets.isEmpty)
          Center(
            child: Padding(
              padding: EdgeInsets.all(isTablet ? 48 : 24),
              child: AppText(
                AppStrings.noSupportTicketsFound,
                style: AppTextStyle.bodyLarge,
                color: Colors.grey,
                fontSize: isTablet ? 20 : null,
              ),
            ),
          )
        else
          ...controller.supportTickets.map(
            (ticket) => Card(
              margin: EdgeInsets.only(bottom: isTablet ? 16 : 12),
              child: ListTile(
                leading: Icon(Icons.support_agent, size: isTablet ? 32 : null),
                title: AppText(
                  ticket['subject'] ?? '',
                  style: AppTextStyle.bodyMedium,
                  fontSize: isTablet ? 18 : null,
                ),
                subtitle: AppText(
                  ticket['date'] ?? '',
                  style: AppTextStyle.bodySmall,
                  fontSize: isTablet ? 16 : null,
                ),
                trailing: Chip(
                  label: AppText(
                    ticket['status'] ?? '',
                    style: AppTextStyle.bodySmall,
                    fontSize: isTablet ? 16 : null,
                  ),
                  backgroundColor: ticket['status'] == 'Open'
                      ? Colors.orange.withValues(alpha: 0.2)
                      : Colors.green.withValues(alpha: 0.2),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
