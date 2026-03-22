import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:suguna_student_app/core/widgets/app_app_bar.dart';
import '../controllers/ptm_controller.dart';

class PtmDetailsView extends GetView<PtmController> {
  const PtmDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F9),
      appBar: const AppAppBar(title: "PTM Details"),
      body: Obx(() {
        if (controller.ptmData.isEmpty) {
          return const Center(child: Text("No data"));
        }
        final ptm =
            controller.ptmData[controller.selectedPtmIndex.value];
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildInfoCard(ptm),
              const SizedBox(height: 16),
              if (ptm['staffRemarks'] != null) ...[
                _buildStaffRemarks(ptm),
                const SizedBox(height: 16),
              ],
              _buildFeedbackSection(
                title: "Pre-PTM Feedback",
                questions: _parseQuestions(ptm['prePtmQuestions']),
                remarks: ptm['prePtmRemarks'],
                submittedAt: ptm['prePtmSubmittedAt'],
                color: Colors.blue,
              ),
              const SizedBox(height: 16),
              if (controller.isPostPtmEnabled(ptm))
                _buildFeedbackSection(
                  title: "Post-PTM Feedback",
                  questions: _parseQuestions(ptm['postPtmQuestions']),
                  remarks: ptm['postPtmRemarks'],
                  submittedAt: ptm['postPtmSubmittedAt'],
                  color: Colors.teal,
                ),
            ],
          ),
        );
      }),
    );
  }

  /// PTM info card
  Widget _buildInfoCard(Map<String, dynamic> ptm) {
    final status = ptm['status'] ?? '';

    return Container(
      padding: const EdgeInsets.all(18),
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
          Row(
            children: [
              Expanded(
                child: Text(
                  ptm['studentName'] ?? '',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                  ),
                ),
              ),
              _statusBadge(status),
            ],
          ),
          const SizedBox(height: 14),

          _infoRow(Icons.calendar_today, "Date",
              controller.formatDate(ptm['ptmDate'])),
          const SizedBox(height: 8),
          _infoRow(Icons.access_time, "Time",
              "${controller.formatTime(ptm['startTime'])} - ${controller.formatTime(ptm['endTime'])}"),
          const SizedBox(height: 8),
          _infoRow(
              Icons.location_on_outlined, "Venue", ptm['venue'] ?? '-'),
          const SizedBox(height: 8),
          _infoRow(Icons.videocam_outlined, "Mode",
              ptm['meetingMode'] ?? '-'),
          if (ptm['durationMins'] != null) ...[
            const SizedBox(height: 8),
            _infoRow(Icons.timer_outlined, "Duration",
                "${ptm['durationMins']} mins"),
          ],

          if (ptm['content'] != null &&
              ptm['content'].toString().isNotEmpty) ...[
            const SizedBox(height: 14),
            const Divider(height: 1),
            const SizedBox(height: 14),
            Text(
              ptm['content'],
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Colors.grey[600]),
        const SizedBox(width: 8),
        Text(
          "$label: ",
          style: TextStyle(
            fontSize: 13,
            color: Colors.grey[600],
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  /// Staff remarks section
  Widget _buildStaffRemarks(Map<String, dynamic> ptm) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.green.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.green.withValues(alpha: 0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.rate_review, size: 18, color: Colors.green),
              const SizedBox(width: 6),
              const Text(
                "Staff Remarks",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Colors.green,
                  fontSize: 14,
                ),
              ),
              const Spacer(),
              if (ptm['staffFeedbackSubmittedAt'] != null)
                Text(
                  _formatTimestamp(ptm['staffFeedbackSubmittedAt']),
                  style: TextStyle(fontSize: 11, color: Colors.grey[500]),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            ptm['staffRemarks'] ?? '',
            style: const TextStyle(fontSize: 14),
          ),
        ],
      ),
    );
  }

  /// Feedback section — shows submitted answers or "Not submitted" state
  Widget _buildFeedbackSection({
    required String title,
    required List<Map<String, dynamic>> questions,
    required dynamic remarks,
    required dynamic submittedAt,
    required Color color,
  }) {
    if (questions.isEmpty) return const SizedBox.shrink();

    final isSubmitted = submittedAt != null;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isSubmitted
              ? color.withValues(alpha: 0.3)
              : Colors.grey.shade200,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Header
          Row(
            children: [
              Icon(
                isSubmitted ? Icons.check_circle : Icons.pending_outlined,
                size: 18,
                color: isSubmitted ? color : Colors.grey,
              ),
              const SizedBox(width: 6),
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: isSubmitted ? color : Colors.grey[700],
                  fontSize: 15,
                ),
              ),
              const Spacer(),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: isSubmitted
                      ? color.withValues(alpha: 0.1)
                      : Colors.grey.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  isSubmitted ? "Submitted" : "Pending",
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: isSubmitted ? color : Colors.grey,
                  ),
                ),
              ),
            ],
          ),

          if (isSubmitted) ...[
            if (submittedAt is int) ...[
              const SizedBox(height: 4),
              Text(
                _formatTimestamp(submittedAt),
                style: TextStyle(fontSize: 11, color: Colors.grey[500]),
              ),
            ],

            const SizedBox(height: 14),

            /// Answers
            ...questions.map((q) {
              final fieldValue = q['fieldValue'];
              String displayValue;
              if (fieldValue is List) {
                displayValue = fieldValue.join(', ');
              } else if (fieldValue != null &&
                  fieldValue.toString().isNotEmpty) {
                displayValue = fieldValue.toString();
              } else {
                displayValue = '-';
              }

              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      q['fieldText'] ?? '',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey[700],
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.grey.withValues(alpha: 0.06),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        displayValue,
                        style: const TextStyle(fontSize: 13),
                      ),
                    ),
                  ],
                ),
              );
            }),

            /// Remarks
            if (remarks != null && remarks.toString().isNotEmpty) ...[
              const Divider(height: 1),
              const SizedBox(height: 10),
              Text(
                "Remarks",
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey[700],
                ),
              ),
              const SizedBox(height: 4),
              Text(
                remarks.toString(),
                style: const TextStyle(fontSize: 13),
              ),
            ],
          ] else ...[
            const SizedBox(height: 12),
            Text(
              "Feedback has not been submitted yet.",
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey[500],
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ],
      ),
    );
  }

  String _formatTimestamp(dynamic millis) {
    if (millis == null) return '';
    final date = DateTime.fromMillisecondsSinceEpoch(millis is int ? millis : 0);
    return "${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year} ${date.hour}:${date.minute.toString().padLeft(2, '0')}";
  }

  List<Map<String, dynamic>> _parseQuestions(dynamic raw) {
    if (raw == null) return [];
    if (raw is List) {
      return raw.map((e) => Map<String, dynamic>.from(e)).toList();
    }
    return [];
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
