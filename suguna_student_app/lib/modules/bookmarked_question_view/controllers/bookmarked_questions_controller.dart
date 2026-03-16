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

enum QuestionType {
  mcqSingle,
  mcqMultiple,
  matchTheFollowing,
  numerical,
  subjective,
  trueFalse,
  singleDropdown,
  multiDropdown,
  textType,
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
  final int number;
  final double positiveMarks;
  final double negativeMarks;
  final String text;
  final String questionId;
  final QuestionType type;
  final List<String> options;
  final double? minRange;
  final double? maxRange;
  final String? questionHtml;

  // ✅ Correct Answer Storage
  final String? correctAnswer;
  final List<String>? correctAnswers;
  final Map<String, String>? correctMatchAnswers;
  final double? correctNumericalAnswer;

  // ✅ User Answers
  String? selectedAnswer;
  List<String>? selectedAnswers;
  Map<String, String>? matchAnswers;
  double? numericalAnswer;
  String? textAnswer,bookmarkId;


  Question({
    required this.number,
    required this.text,
    required this.type,
    required this.questionId,
    this.options = const [],
    this.minRange,
    this.maxRange,
    this.questionHtml,
    this.bookmarkId,
    this.correctAnswer,
    this.correctAnswers,
    this.correctMatchAnswers,
    this.correctNumericalAnswer,
    this.positiveMarks = 3,
    this.negativeMarks = 1,
    this.selectedAnswer,
    this.selectedAnswers,
    this.matchAnswers,
    this.numericalAnswer,
    this.textAnswer,
  });
}
class BookmarkedQuestionsController extends GetxController {
  var expandedTopic = (-1).obs;
  var expandedSubTopic = (-1).obs;
  var isLoading = false.obs;
  late Question question;
  late List<String> options;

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

  void removeBookmark(String? bookmarkId) async {
    try {
      await profileService.removeBookmark(bookmarkId!);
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

  static List<String> _parseOptions(List<dynamic> optionsJson) {
    return optionsJson
        .map((opt) {
      final optMap = opt as Map<String, dynamic>;
      return optMap['textHtml'] as String? ??
          optMap['text'] as String? ??
          '';
    })
        .where((text) => text.isNotEmpty)
        .toList();
  }

  void loadQuestions() async {
    isLoading.value = true;

    try {
      var response = await profileService.getBookmarks();

      if (response['status'] == true) {
        final List data = response['data'];

        Map<String, Map<String, List<Question>>> grouped = {};

        for (var item in data) {
          final qJson = item['questionId'];
          final subjectId = item['subjectId'] ?? 'General';
          final testId = item['testId'] ?? 'Test';
          final questionTypeFromApi =
              qJson['questionType'] as String? ?? 'mcq_single';
          final parsedType = _parseQuestionType(questionTypeFromApi);
          final question = Question(
            questionId: qJson['questionId'] as String? ?? '',
            number: 1,
            text: qJson['questionHtml'] as String? ?? '',
            questionHtml: qJson['questionHtml'] as String?,
            type: parsedType,
            options: _parseOptions(
              qJson['questionOptions'] as List<dynamic>? ?? [],
            ),
          );


          // final question = Question(
          //   id: questionData['_id'],
          //   bookmarkId: item['bookmarkId'],
          //   text: questionData['questionHtml'] ?? '',
          //   options: (questionData['questionOptions'] as List?)
          //       ?.map((opt) => QuestionOption(
          //     id: opt['key'] ?? '',
          //     text: opt['textHtml'] ?? '',
          //   ))
          //       .toList(),
          // );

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
    } catch (e,s) {
      AppSnackbar.show(e.toString(),type: SnackType.error);

    } finally {
      isLoading.value = false;
    }
  }

  static QuestionType _parseQuestionType(String apiType) {
    switch (apiType.toLowerCase()) {
      case 'mcq_single':
        return QuestionType.mcqSingle;
      case 'mcq_multiple':
        return QuestionType.mcqMultiple;
      case 'match_the_following':
      case 'maq':
      case 'matrix':
        return QuestionType.matchTheFollowing;
      case 'integer':
      case 'numerical':
        return QuestionType.numerical;
      case 'short_answer':
        return QuestionType.textType;
      case 'subjective':
        return QuestionType.subjective;
      case 'true_false':
      case 'boolean':
        return QuestionType.trueFalse;
      case 'single_dropdown':
      case 'dropdown':
        return QuestionType.singleDropdown;
      case 'multi_dropdown':
        return QuestionType.multiDropdown;
      default:
        return QuestionType.mcqSingle; // Default fallback
    }
  }

  bool isLatex(String text) {
    final latexPatterns = [
      r'\$.*?\$', // $...$
      r'\\\(', // \(
      r'\\\)', // \)
      r'\\frac', // \frac
      r'\\sqrt', // \sqrt
      r'\\alpha|\\beta|\\gamma|\\delta|\\Delta',
      r'\^', // superscript
      r'_', // subscript
      r'\\begin\{.*?\}', // environments
      r'\\end\{.*?\}',
    ];

    return latexPatterns.any((pattern) => RegExp(pattern).hasMatch(text));
  }

}
