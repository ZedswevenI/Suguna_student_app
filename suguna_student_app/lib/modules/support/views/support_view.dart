import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:suguna_student_app/core/resources/app_strings.dart';
import 'package:suguna_student_app/core/theme/app_colors.dart';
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
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Section
              _buildHeader(context),
              const SizedBox(height: 24),
              // Welcome Message
              _buildWelcomeMessage(context),
              const SizedBox(height: 24),
              // Main Content
              if (controller.isNewTicket.value)
                _buildNewTicketForm(context)
              else
                _buildExistingTickets(context),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildHeader(BuildContext context) {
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

  Widget _buildWelcomeMessage(BuildContext context) {
    return Column(
      children: [
        AppText(
          AppStrings.weAreHappyToHelp,
          style: AppTextStyle.bodyLarge,
          color: AppColors.textPrimary,
        ),
        const SizedBox(height: 8),
        AppText(
          AppStrings.selectSupportArea,
          style: AppTextStyle.bodyMedium,
          color: Colors.grey[700],
        ),
      ],
    );
  }

  Widget _buildNewTicketForm(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Area Selection
        AppText(
          AppStrings.area,
          style: AppTextStyle.labelLarge,
          color: AppColors.textPrimary,
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey[400]!),
            borderRadius: BorderRadius.circular(4),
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
              padding: const EdgeInsets.symmetric(horizontal: 12),
              items: controller.supportAreas.map((area) {
                return DropdownMenuItem<String>(
                  value: area,
                  child: AppText(area, style: AppTextStyle.bodyMedium),
                );
              }).toList(),
              onChanged: (value) {
                controller.selectedArea.value = value ?? '';
              },
            ),
          ),
        ),
        const SizedBox(height: 16),
        // Ticket Action Buttons
        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: () => controller.toggleTicketView(true),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                child: AppText(
                  AppStrings.newTicket,
                  style: AppTextStyle.titleSmall,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(width: 16),
            TextButton(
              onPressed: () => controller.toggleTicketView(false),
              child: AppText(
                AppStrings.existingTickets,
                style: AppTextStyle.titleSmall,
                color: Colors.blue,
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        // Subject Field
        AppText(
          AppStrings.supportSubject,
          style: AppTextStyle.labelLarge,
          color: Colors.black87,
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller.subjectController,
          decoration: InputDecoration(
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(4)),
            contentPadding: const EdgeInsets.all(12),
          ),
        ),
        const SizedBox(height: 16),
        // Details Field
        AppText(
          AppStrings.details,
          style: AppTextStyle.labelLarge,
          color: Colors.black87,
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller.detailsController,
          decoration: InputDecoration(
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(4)),
            contentPadding: const EdgeInsets.all(12),
          ),
          maxLines: 5,
        ),
        const SizedBox(height: 24),
        // Security Code Section
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Security Code Image
            Obx(
              () => Container(
                width: 120,
                height: 50,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.red, width: 2),
                  borderRadius: BorderRadius.circular(4),
                  color: Colors.grey[100],
                ),
                child: Center(
                  child: AppText(
                    controller.securityCodeImage.value,
                    style: AppTextStyle.titleMedium,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            // Refresh Link
            Padding(
              padding: const EdgeInsets.only(top: 16),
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
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        // Security Code Input
        AppText(
          AppStrings.enterSecurityCode,
          style: AppTextStyle.labelLarge,
          color: Colors.black87,
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller.securityCodeController,
          decoration: InputDecoration(
            hintText: AppStrings.enterSecurityCode,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(4)),
            contentPadding: const EdgeInsets.all(12),
          ),
        ),
        const SizedBox(height: 32),
        // Create Support Ticket Button
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: controller.submitTicket,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            child: AppText(
              AppStrings.createSupportTicket,
              style: AppTextStyle.titleSmall,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildExistingTickets(BuildContext context) {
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
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ElevatedButton(
                onPressed: () => controller.toggleTicketView(false),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                child: AppText(
                  AppStrings.existingTickets,
                  style: AppTextStyle.titleSmall,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        // Tickets List
        if (controller.supportTickets.isEmpty)
          Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: AppText(
                AppStrings.noSupportTicketsFound,
                style: AppTextStyle.bodyLarge,
                color: Colors.grey,
              ),
            ),
          )
        else
          ...controller.supportTickets.map(
            (ticket) => Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: const Icon(Icons.support_agent),
                title: AppText(
                  ticket['subject'] ?? '',
                  style: AppTextStyle.bodyMedium,
                ),
                subtitle: AppText(
                  ticket['date'] ?? '',
                  style: AppTextStyle.bodySmall,
                ),
                trailing: Chip(
                  label: AppText(
                    ticket['status'] ?? '',
                    style: AppTextStyle.bodySmall,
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
