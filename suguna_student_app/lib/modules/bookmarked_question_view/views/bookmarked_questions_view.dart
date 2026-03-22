import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:suguna_student_app/core/widgets/app_app_bar.dart';
import '../controllers/bookmarked_questions_controller.dart';
import 'question_detail_view.dart';

class BookmarkedQuestionsView
    extends GetView<BookmarkedQuestionsController> {
  const BookmarkedQuestionsView({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.loadQuestions();
    });
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      appBar: AppAppBar(title: 'Bookmarked Questions',),
      body:   Stack(
        children: [

          Obx(() {
            return  controller.topics.isNotEmpty ? ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: controller.topics.length,
              itemBuilder: (_, topicIndex) {
                final topic = controller.topics[topicIndex];
                return Obx(() {
                  final isExpanded =
                      controller.expandedTopic.value == topicIndex;
                  return _topicCard(
                    topic: topic,
                    isExpanded: isExpanded,
                    onTap: () => controller.toggleTopic(topicIndex),
                    topicIndex: topicIndex,
                  );
                });
              },
            ) : Center(
              child: Text("No bookmarked questions"),
            );
          }),

          // Loading overlay while images are being processed
          Obx(() => controller.isProcessingImages.value
              ? Container(
                  color: Colors.black26,
                  child: const Center(
                    child: CircularProgressIndicator(),
                  ),
                )
              : const SizedBox.shrink()),

        ],
      ),
    );
  }

  /// ============================
  /// TOPIC CARD
  /// ============================
  Widget _topicCard({
    required Topic topic,
    required bool isExpanded,
    required VoidCallback onTap,
    required int topicIndex,
  }) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        children: [
          ListTile(
            title: Text(
              topic.title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            trailing: Icon(
              isExpanded
                  ? Icons.keyboard_arrow_up
                  : Icons.keyboard_arrow_down,
            ),
            onTap: onTap,
          ),
          if (isExpanded)
            ..._buildSubTopics(topic, topicIndex),
        ],
      ),
    );
  }

  /// ============================
  /// SUB TOPICS
  /// ============================
  List<Widget> _buildSubTopics(Topic topic, int topicIndex) {
    return List.generate(topic.subTopics.length, (subIndex) {
      final sub = topic.subTopics[subIndex];

      return Obx(() {
        final expanded =
            controller.expandedSubTopic.value == subIndex;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: _subTopicCard(
            title: sub.title,
            isExpanded: expanded,
            onTap: () => controller.toggleSubTopic(subIndex),
            questions: sub.questions,
          ),
        );
      });
    });
  }

  /// ============================
  /// SUBTOPIC CARD
  /// ============================
  Widget _subTopicCard({
    required String title,
    required bool isExpanded,
    required VoidCallback onTap,
    required List<Question> questions,
  }) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FD),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          ListTile(
            title: Text(title),
            trailing: Icon(
              isExpanded
                  ? Icons.remove
                  : Icons.add,
            ),
            onTap: onTap,
          ),
          if (isExpanded)
            ...questions.map(_questionTile),
        ],
      ),
    );
  }

  /// ============================
  /// QUESTION TILE (MODERN + OPTIONS)
  /// ============================
  Widget _questionTile(Question question) {
    return InkWell(
      onTap: () => controller.navigateToQuestion(question),
      child: Container(
        margin:
        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Row(
          children: [
            const Icon(Icons.bookmark, color: Colors.blue),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                "Question ${question.number + 1}",
                style: const TextStyle(fontSize: 14),
              ),
            ),
            PopupMenuButton<String>(
              onSelected: (value) {
                if (value == 'view') {
                  controller.navigateToQuestion(question);
                } else if (value == 'remove') {
                  controller.removeBookmark(question.bookmarkId);
                } else if (value == 'share') {
                  // TODO: Implement share
                }
              },
              itemBuilder: (_) => const [
                PopupMenuItem(
                  value: 'view',
                  child: Text('View'),
                ),
                PopupMenuItem(
                  value: 'remove',
                  child: Text('Remove Bookmark'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
