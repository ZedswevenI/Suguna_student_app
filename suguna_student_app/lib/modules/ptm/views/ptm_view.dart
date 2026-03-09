import 'package:flutter/material.dart';
import 'package:get/get.dart';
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
            return _buildPtmCard(ptm);
          },
        );
      }),
    );
  }

  Widget _buildPtmCard(Map<String, dynamic> ptm) {
    final status = ptm['status'] ?? '';
    final ptmId = ptm['ptmId'];

    final isCompleted = status == "COMPLETED";

    controller.feedbackControllers.putIfAbsent(
        ptmId, () => TextEditingController());

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// HEADER
          Row(
            mainAxisAlignment:
            MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  ptm['studentName'] ?? '',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
              _statusBadge(status),
            ],
          ),

          const SizedBox(height: 8),

          /// DATE & TIME
          Text(
            "Date: ${controller.formatDate(ptm['ptmDate'])}",
          ),
          Text(
            "Time: ${controller.formatTime(ptm['startTime'])} - ${controller.formatTime(ptm['endTime'])}",
          ),

          const SizedBox(height: 6),

          Text("Venue: ${ptm['venue'] ?? ''}"),
          Text("Mode: ${ptm['meetingMode']}"),

          const SizedBox(height: 12),

          /// CONTENT
          Text(
            ptm['content'] ?? '',
            style: const TextStyle(
                fontWeight: FontWeight.w500),
          ),

          const SizedBox(height: 12),

          /// COMPLETED REMARKS
          if (isCompleted &&
              ptm['staffRemarks'] != null)
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.1),
                borderRadius:
                BorderRadius.circular(12),
              ),
              child: Text(
                "Staff Remarks: ${ptm['staffRemarks']}",
              ),
            ),

          /// FEEDBACK SECTION
          if (isCompleted && ptm['prePtmFeedback'] == null) ...[
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () =>
                  _showFeedbackBottomSheet(navigatorKey.currentContext!,ptmId),
              child: const Text("Give Feedback"),
            ),
          ],

          /// SHOW SUBMITTED FEEDBACK
          if (isCompleted && ptm['prePtmFeedback'] != null)
            Container(
              margin: const EdgeInsets.only(top: 12),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.08),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                "Your Feedback: ${ptm['prePtmFeedback']}",
              ),
            ),
        ],
      ),
    );
  }

  void _showFeedbackBottomSheet(
      BuildContext context,
      String ptmId,
      ) {
    final TextEditingController feedbackController =
    TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24),
        ),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 24,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Submit Feedback",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),

              TextField(
                controller: feedbackController,
                maxLines: 4,
                decoration: const InputDecoration(
                  hintText: "Enter your feedback...",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text("Cancel"),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () async {
                        await controller.submitFeedback(
                          ptmId,
                          feedbackController.text,
                        );
                        Navigator.pop(context);
                      },
                      child: const Text("Submit"),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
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

    return Flexible(
      child: Container(
        padding:
        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: color.withOpacity(0.15),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          status,
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}