import 'package:get/get.dart';
import 'package:suguna_student_app/core/services/app_snackbar.dart';
import 'package:suguna_student_app/core/services/service_locator.dart';

import '../../../core/resources/app_strings.dart';
import '../../../core/services/profile_api_service.dart';

class Topic {
  final String title;
  final List<SubTopic> subTopics;

  Topic({required this.title, required this.subTopics});
}

class SubTopic {
  final String title;
  final List<Question> questions;

  SubTopic({required this.title, required this.questions});
}

class QuestionOption {
  final String id;
  final String text;

  QuestionOption({
    required this.id,
    required this.text,
  });
}

class Question {
  final String id;
  final String text;
  final String bookmarkId;
  final List<QuestionOption>? options;

  Question({
    required this.id,
    required this.text,
    required this.bookmarkId,
    this.options,
  });
}
class BookmarkedQuestionsController extends GetxController {
  var expandedTopic = (-1).obs;
  var expandedSubTopic = (-1).obs;
  var isLoading = false.obs;
  late Question question;
  late List<QuestionOption> options;

  var profileService = ServiceLocator.get<ProfileApiService>();

  @override
  void onReady() {
    loadQuestions();
    super.onReady();
  }

  var topics = <Topic>[].obs;

  void toggleTopic(int index) {
    expandedTopic.value =
    expandedTopic.value == index ? -1 : index;
    expandedSubTopic.value = -1;
  }

  void toggleSubTopic(int index) {
    expandedSubTopic.value =
    expandedSubTopic.value == index ? -1 : index;
  }

  void removeBookmark(String bookmarkId) async {
    try {
      await profileService.removeBookmark(bookmarkId);
      for (var topic in topics) {
        for (var sub in topic.subTopics) {
          sub.questions.removeWhere((q) => q.bookmarkId == bookmarkId);
        }
      }
      topics.refresh();
    } catch (e) {
      AppSnackbar.show(e.toString(),type: SnackType.error);
    }
  }

  void loadQuestions() async {
    isLoading.value = true;

    try {
      var response = await profileService.getBookmarks();

      if (response['status'] == true) {
        final List data = response['data'];

        Map<String, Map<String, List<Question>>> grouped = {};

        for (var item in data) {
          final questionData = item['questionId'];
          final subjectId = item['subjectId'] ?? 'General';
          final testId = questionData['testId'] ?? 'Test';

          final question = Question(
            id: questionData['_id'],
            bookmarkId: item['bookmarkId'],
            text: questionData['questionHtml'] ?? '',
            options: (questionData['questionOptions'] as List?)
                ?.map((opt) => QuestionOption(
              id: opt['key'],
              text: opt['textHtml'] ?? '',
            ))
                .toList(),
          );

          grouped.putIfAbsent(subjectId, () => {});
          grouped[subjectId]!.putIfAbsent(testId, () => []);
          grouped[subjectId]![testId]!.add(question);
        }

        topics.value = grouped.entries.map((subjectEntry) {
          return Topic(
            title: subjectEntry.key,
            subTopics: subjectEntry.value.entries.map((testEntry) {
              return SubTopic(
                title: testEntry.key,
                questions: testEntry.value,
              );
            }).toList(),
          );
        }).toList();
      }
    } catch (e) {
      Get.snackbar(AppStrings.error, e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
