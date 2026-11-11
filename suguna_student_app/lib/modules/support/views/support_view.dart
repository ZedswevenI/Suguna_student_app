import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:suguna_student_app/core/resources/app_strings.dart';
import 'package:suguna_student_app/core/theme/app_colors.dart';
import 'package:suguna_student_app/core/utils/responsive_helper.dart';
import 'package:suguna_student_app/core/widgets/app_app_bar.dart';
import 'package:suguna_student_app/core/widgets/app_keyboard.dart';
import 'package:suguna_student_app/core/widgets/app_text.dart';
import 'package:suguna_student_app/modules/component/student_header.dart';
import 'package:suguna_student_app/modules/support/controllers/support_controller.dart';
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
    final isTablet = ResponsiveHelper.isTablet(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppAppBar(title: AppStrings.support),
      body: Obx(() {
        if (controller.isLoading.value && !controller.isNewTicket.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return SingleChildScrollView(
          padding: EdgeInsets.all(isTablet ? 32 : 16),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 900),
              child: Column(
                spacing: 12,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  StudentHeader(isTablet: isTablet),

                  _welcomeCard(),

                  _toggleTabs(isTablet),

                  controller.isNewTicket.value
                      ? _newTicketCard(isTablet)
                      : _ticketList(isTablet,context),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }

  // ---------------------------------------------------------------------------
  // WELCOME CARD
  // ---------------------------------------------------------------------------
  Widget _welcomeCard() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            AppText(
              AppStrings.weAreHappyToHelp,
              style: AppTextStyle.bodyLarge,
              fontWeight: FontWeight.w600,
            ),
            AppText(
              AppStrings.selectSupportArea,
              style: AppTextStyle.bodyMedium,
              color: AppColors.textSecondary,
            ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // TOGGLE TABS
  // ---------------------------------------------------------------------------
  Widget _toggleTabs(bool isTablet) {
    return Row(
      children: [
        Expanded(
          child: _tabButton(
            label: AppStrings.newTicket,
            active: controller.isNewTicket.value,
            onTap: () => controller.toggleTicketView(true),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _tabButton(
            label: AppStrings.existingTickets,
            active: !controller.isNewTicket.value,
            onTap: () => controller.toggleTicketView(false),
          ),
        ),
      ],
    );
  }

  Widget _tabButton({
    required String label,
    required bool active,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: active ? AppColors.primary : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(12),
        ),
        child: AppText(
          label,
          style: AppTextStyle.titleSmall,
          fontWeight: FontWeight.w600,
          color: active ? Colors.white : Colors.black87,
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // NEW TICKET CARD
  // ---------------------------------------------------------------------------
  Widget _newTicketCard(bool isTablet) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      // shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: EdgeInsets.all(isTablet ? 28 : 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _dropdownField(),
            const SizedBox(height: 20),
            _textField(
              label: AppStrings.supportSubject,
              controller: controller.subjectController,
            ),
            const SizedBox(height: 20),
            _textField(
              label: AppStrings.details,
              controller: controller.detailsController,
              maxLines: isTablet ? 6 : 4,
            ),
            const SizedBox(height: 24),
            // _captchaSection(isTablet),
            const SizedBox(height: 24),
            _submitButton(isTablet),
          ],
        ),
      ),
    );
  }

  Widget _dropdownField() {
    return Obx(
          () => DropdownButtonFormField<String>(
        value: controller.selectedArea.value.isEmpty
            ? null
            : controller.selectedArea.value,
        decoration: InputDecoration(
          labelText: AppStrings.area,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        items: controller.supportAreas
            .map(
              (e) => DropdownMenuItem<String>(
            value: e,
            child: Text(e),
          ),
        )
            .toList(),
        onChanged: (v) => controller.selectedArea.value = v ?? '',
      ),
    );
  }

  /// Tapping the box opens the in-app keyboard dialog for that field — the
  /// OS keyboard is never used.
  Widget _textField({
    required String label,
    required TextEditingController controller,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 6),
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.textSecondary,
            ),
          ),
        ),
        Builder(
          builder: (ctx) => KeyboardInputBox(
            controller: controller,
            hint: label,
            maxLines: maxLines,
            fontSize: 15,
            onTap: () => showKeyboardInputDialog(
              ctx,
              title: label,
              controller: controller,
              hint: label,
              allowSpace: true,
              maxLines: maxLines,
            ),
          ),
        ),
      ],
    );
  }

  Widget _captchaSection(bool isTablet) {
    return Row(
      children: [
        Obx(
              () => Container(
            width: isTablet ? 160 : 120,
            height: isTablet ? 60 : 48,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.grey.shade200,
            ),
            child: AppText(
              controller.securityCodeImage.value,
              style: AppTextStyle.titleMedium,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(width: 16),
        TextButton(
          onPressed: controller.refreshSecurityCode,
          child: AppText(
            AppStrings.refreshSecurityCode,
            color: AppColors.primary,
          ),
        ),
      ],
    );
  }

  Widget _submitButton(bool isTablet) {
    return Obx(() => SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: controller.isLoading.value ? null : controller.submitTicket,
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.symmetric(vertical: isTablet ? 18 : 14),
          backgroundColor: AppColors.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: controller.isLoading.value
            ? const SizedBox(
          height: 22,
          width: 22,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            color: Colors.white,
          ),
        )
            : AppText(
          AppStrings.createSupportTicket,
          style: AppTextStyle.titleMedium,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    ));
  }

  // ---------------------------------------------------------------------------
  // TICKET LIST
  // ---------------------------------------------------------------------------
  Widget _ticketList(bool isTablet,BuildContext context) {
    if (controller.supportTickets.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: AppText(
            AppStrings.noSupportTicketsFound,
            color: AppColors.textSecondary,
          ),
        ),
      );
    }

    return Column(
      children: controller.supportTickets.map((ticket) {
        final status = ticket['status'] ?? '';
        final isOpen = status == 'OPEN';

        Color statusColor;
        if (status == 'OPEN') {
          statusColor = Colors.orange;
        } else if (status == 'RESOLVED') {
          statusColor = Colors.blue;
        } else {
          statusColor = Colors.green;
        }

        return Container(
          margin: const EdgeInsets.symmetric(vertical: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Header Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: AppText(
                      "#${ticket['id'].toString().split("-").last}",
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: statusColor.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: AppText(
                      status,
                      fontWeight: FontWeight.bold,
                      color: statusColor,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 8),

              /// Subject
              AppText(
                ticket['subject'] ?? '',
                fontWeight: FontWeight.w600,
              ),

              const SizedBox(height: 4),

              /// Area + Priority
              AppText(
                "Area: ${ticket['area']} | Priority: ${ticket['priority']}",
                color: Colors.black54,
              ),

              const SizedBox(height: 4),

              /// Date
              AppText(
                "Requested on: ${ticket['date']}",
                color: Colors.black45,
              ),

              /// Assigned Staff
              if ((ticket['assignedTo'] ?? '').isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: AppText(
                    "Assigned to: ${ticket['assignedTo']}",
                    color: Colors.black87,
                  ),
                ),

              /// Feedback
              if ((ticket['feedback'] ?? '').isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: AppText(
                    "Feedback: ${ticket['feedback']}",
                    color: Colors.green,
                  ),
                ),

              /// Reopen Button (if status is not OPEN)
              if (status != 'OPEN')
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () => _showReopenDialog(context, ticket['id']),
                      icon: const Icon(Icons.refresh, size: 18),
                      label: const Text("Reopen Ticket"),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.primary,
                        side: const BorderSide(color: AppColors.primary),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      }).toList(),
    );
  }

  void _showReopenDialog(BuildContext context, String ticketId) {
    final reasonController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const AppText("Reopen Ticket", style: AppTextStyle.titleLarge),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AppText(
              "Please provide a reason for reopening this ticket.",
              style: AppTextStyle.bodyMedium,
              color: Colors.black54,
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: 560,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  KeyboardInputBox(
                    controller: reasonController,
                    hint: "Enter reason...",
                    maxLines: 3,
                    fontSize: 15,
                  ),
                  const SizedBox(height: 12),
                  AppKeyboard(
                    allowSpace: true,
                    onKey: (k) => applyKeyboardKey(reasonController, k),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              controller.reopenTicket(ticketId, reasonController.text);
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text("Submit", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
