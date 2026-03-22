import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:suguna_student_app/core/routes/app_routes.dart';
import 'package:suguna_student_app/core/services/app_snackbar.dart';
import 'package:suguna_student_app/core/widgets/app_app_bar.dart';
import 'package:suguna_student_app/main.dart';
import '../controllers/ptm_controller.dart';

class PtmView extends GetView<PtmController> {
  const PtmView({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.loadPtm();
    });
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F9),
      appBar: const AppAppBar(title: "Parent Teacher Meeting"),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.ptmData.isEmpty) {
          return const Center(child: Text("No PTMs Available"));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.ptmData.length,
          itemBuilder: (_, index) {
            final ptm = controller.ptmData[index];
            return _buildPtmCard(context, ptm, index);
          },
        );
      }),
    );
  }

  Widget _buildPtmCard(
      BuildContext context, Map<String, dynamic> ptm, int index) {
    final status = ptm['status'] ?? '';
    final ptmId = ptm['ptmId'] as String;
    final isCompleted = status == "COMPLETED";

    final prePtmQuestions = _parseQuestions(ptm['prePtmQuestions']);
    final postPtmQuestions = _parseQuestions(ptm['postPtmQuestions']);
    final isPreSubmitted = controller.isPrePtmSubmitted(ptm);
    final isPostSubmitted = controller.isPostPtmSubmitted(ptm);
    final isPostEnabled = controller.isPostPtmEnabled(ptm);

    return GestureDetector(
      onTap: () {
        controller.selectedPtmIndex.value = index;
        navigatorKey.currentContext?.push(AppRoutes.ptmDetails);
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Header row
            Row(
              children: [
                Expanded(
                  child: Text(
                    ptm['studentName'] ?? '',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                ),
                _statusBadge(status),
              ],
            ),

            const SizedBox(height: 10),

            /// Date, time, venue row
            Row(
              children: [
                Icon(Icons.calendar_today, size: 14, color: Colors.grey[600]),
                const SizedBox(width: 4),
                Text(
                  controller.formatDate(ptm['ptmDate']),
                  style: TextStyle(fontSize: 13, color: Colors.grey[700]),
                ),
                const SizedBox(width: 16),
                Icon(Icons.access_time, size: 14, color: Colors.grey[600]),
                const SizedBox(width: 4),
                Text(
                  "${controller.formatTime(ptm['startTime'])} - ${controller.formatTime(ptm['endTime'])}",
                  style: TextStyle(fontSize: 13, color: Colors.grey[700]),
                ),
              ],
            ),

            const SizedBox(height: 4),

            Row(
              children: [
                Icon(Icons.location_on_outlined,
                    size: 14, color: Colors.grey[600]),
                const SizedBox(width: 4),
                Text(
                  ptm['venue'] ?? '',
                  style: TextStyle(fontSize: 13, color: Colors.grey[700]),
                ),
                const SizedBox(width: 16),
                Icon(Icons.videocam_outlined,
                    size: 14, color: Colors.grey[600]),
                const SizedBox(width: 4),
                Text(
                  ptm['meetingMode'] ?? '',
                  style: TextStyle(fontSize: 13, color: Colors.grey[700]),
                ),
              ],
            ),

            const SizedBox(height: 12),

            /// Feedback status flags + submit buttons
            Row(
              children: [
                // Pre-PTM flag (not allowed after COMPLETED)
                if (prePtmQuestions.isNotEmpty)
                  (isPreSubmitted || isCompleted)
                      ? _feedbackChip(
                          "Pre-PTM",
                          isPreSubmitted
                              ? Icons.check_circle
                              : Icons.block,
                          isPreSubmitted ? Colors.blue : Colors.grey,
                        )
                      : _feedbackActionChip(
                          label: "Pre-PTM",
                          color: Colors.orange,
                          onTap: () => _showFeedbackSheet(
                            navigatorKey.currentContext!,
                            ptmId: ptmId,
                            title: "Pre-PTM Feedback",
                            questions: prePtmQuestions,
                            isPrePtm: true,
                          ),
                        ),

                if (prePtmQuestions.isNotEmpty) const SizedBox(width: 8),

                // Post-PTM flag
                if (isPostEnabled &&
                    postPtmQuestions.isNotEmpty &&
                    isCompleted)
                  isPostSubmitted
                      ? _feedbackChip(
                          "Post-PTM", Icons.check_circle, Colors.teal)
                      : _feedbackActionChip(
                          label: "Post-PTM",
                          color: Colors.teal,
                          onTap: () => _showFeedbackSheet(
                            navigatorKey.currentContext!,
                            ptmId: ptmId,
                            title: "Post-PTM Feedback",
                            questions: postPtmQuestions,
                            isPrePtm: false,
                          ),
                        ),

                const Spacer(),

                // Arrow to details
                Icon(Icons.chevron_right, color: Colors.grey[400]),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Submitted feedback chip (read-only flag)
  Widget _feedbackChip(String label, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  /// Pending feedback action chip (tappable submit button)
  Widget _feedbackActionChip({
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.edit_note, size: 14, color: color),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Parse questions list safely
  List<Map<String, dynamic>> _parseQuestions(dynamic raw) {
    if (raw == null) return [];
    if (raw is List) {
      return raw.map((e) => Map<String, dynamic>.from(e)).toList();
    }
    return [];
  }

  /// Bottom sheet with dynamic question form
  void _showFeedbackSheet(
    BuildContext context, {
    required String ptmId,
    required String title,
    required List<Map<String, dynamic>> questions,
    required bool isPrePtm,
  }) {
    controller.initAnswers(questions);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return DraggableScrollableSheet(
          initialChildSize: 0.75,
          minChildSize: 0.5,
          maxChildSize: 0.92,
          builder: (_, scrollController) {
            return Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: Column(
                children: [
                  // Handle bar
                  Container(
                    margin: const EdgeInsets.only(top: 12),
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),

                  // Title
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                    child: Row(
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Spacer(),
                        IconButton(
                          onPressed: () => Navigator.pop(ctx),
                          icon: const Icon(Icons.close),
                        ),
                      ],
                    ),
                  ),

                  const Divider(height: 1),

                  // Questions list + remarks
                  Expanded(
                    child: Obx(() {
                      final _ = controller.currentAnswers.length;
                      final totalItems = questions.length + 1;
                      return ListView.separated(
                        controller: scrollController,
                        padding: const EdgeInsets.all(20),
                        itemCount: totalItems,
                        separatorBuilder: (_, _) =>
                            const SizedBox(height: 20),
                        itemBuilder: (_, index) {
                          if (index < questions.length) {
                            return _buildQuestionWidget(questions[index]);
                          }
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                "Additional Remarks (Optional)",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 10),
                              TextField(
                                maxLines: 3,
                                onChanged: (val) =>
                                    controller.remarksController.value = val,
                                decoration: InputDecoration(
                                  hintText: "Any additional remarks...",
                                  hintStyle:
                                      TextStyle(color: Colors.grey[400]),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 14, vertical: 12),
                                ),
                              ),
                            ],
                          );
                        },
                      );
                    }),
                  ),

                  // Submit button
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                        20, 8, 20, MediaQuery.of(ctx).padding.bottom + 16),
                    child: Obx(() => SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: ElevatedButton(
                            onPressed: controller.isSubmitting.value
                                ? null
                                : () async {
                                    bool success;
                                    if (isPrePtm) {
                                      success = await controller
                                          .submitPrePtmFeedback(
                                              ptmId, questions);
                                    } else {
                                      success = await controller
                                          .submitPostPtmFeedback(
                                              ptmId, questions);
                                    }
                                    if (success) {
                                      if (ctx.mounted) Navigator.pop(ctx);
                                      controller.loadPtm();
                                      AppSnackbar.show(isPrePtm
                                          ? "Pre-PTM feedback submitted"
                                          : "Post-PTM feedback submitted");
                                    }
                                  },
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  isPrePtm ? Colors.orange : Colors.teal,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: controller.isSubmitting.value
                                ? const SizedBox(
                                    width: 22,
                                    height: 22,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Colors.white,
                                    ),
                                  )
                                : const Text(
                                    "Submit",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                          ),
                        )),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  /// Build widget for a single question based on fieldType
  Widget _buildQuestionWidget(Map<String, dynamic> question) {
    final fieldId = question['fieldId'] as String;
    final fieldType = question['fieldType'] as String;
    final fieldText = question['fieldText'] as String? ?? '';
    final fieldOptions = List<String>.from(question['fieldOptions'] ?? []);
    final isRequired = fieldType == 'radio' || fieldType == 'checkbox';

    return Obx(() {
      final hasError = controller.fieldErrors[fieldId] == true;

      return Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: hasError ? Colors.red.shade300 : Colors.grey.shade200,
            width: hasError ? 1.5 : 1,
          ),
          color: hasError ? Colors.red.withValues(alpha: 0.03) : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    fieldText,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                if (isRequired)
                  const Text(
                    " *",
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
              ],
            ),
            if (hasError) ...[
              const SizedBox(height: 4),
              Text(
                "This field is required",
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.red.shade400,
                ),
              ),
            ],
            const SizedBox(height: 10),
            if (fieldType == 'radio')
              _buildRadioOptions(fieldId, fieldOptions),
            if (fieldType == 'checkbox')
              _buildCheckboxOptions(fieldId, fieldOptions),
            if (fieldType == 'text')
              _buildTextField(fieldId, isOptional: true),
          ],
        ),
      );
    });
  }

  Widget _buildRadioOptions(String fieldId, List<String> options) {
    return Obx(() {
      final selected = controller.currentAnswers[fieldId]?.toString() ?? '';
      return RadioGroup<String>(
        groupValue: selected,
        onChanged: (val) {
          if (val != null) controller.setRadioAnswer(fieldId, val);
        },
        child: Column(
          children: options.map((option) {
            return RadioListTile<String>(
              value: option,
              title: Text(option, style: const TextStyle(fontSize: 13)),
              contentPadding: EdgeInsets.zero,
              dense: true,
              visualDensity: VisualDensity.compact,
            );
          }).toList(),
        ),
      );
    });
  }

  Widget _buildCheckboxOptions(String fieldId, List<String> options) {
    return Obx(() {
      final selected =
          List<String>.from(controller.currentAnswers[fieldId] ?? []);
      return Column(
        children: options.map((option) {
          return CheckboxListTile(
            value: selected.contains(option),
            onChanged: (_) =>
                controller.toggleCheckboxOption(fieldId, option),
            title: Text(option, style: const TextStyle(fontSize: 13)),
            contentPadding: EdgeInsets.zero,
            dense: true,
            visualDensity: VisualDensity.compact,
            controlAffinity: ListTileControlAffinity.leading,
          );
        }).toList(),
      );
    });
  }

  Widget _buildTextField(String fieldId, {bool isOptional = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (isOptional)
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Text(
              "(Optional)",
              style: TextStyle(fontSize: 11, color: Colors.grey[500]),
            ),
          ),
        TextField(
          maxLines: 3,
          onChanged: (val) => controller.setTextAnswer(fieldId, val),
          decoration: InputDecoration(
            hintText: "Type your answer...",
            hintStyle: TextStyle(color: Colors.grey[400]),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          ),
        ),
      ],
    );
  }

  Widget _statusBadge(String status) {
    Color color;
    if (status == "SCHEDULED") {
      color = Colors.orange;
    } else if (status == "COMPLETED") {
      color = Colors.green;
    } else {
      color = Colors.grey;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.bold,
          fontSize: 11,
        ),
      ),
    );
  }
}
