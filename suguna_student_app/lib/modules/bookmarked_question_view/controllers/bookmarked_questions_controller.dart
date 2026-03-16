import 'dart:convert';

import 'package:get/get.dart';
import 'package:suguna_student_app/core/services/app_snackbar.dart';
import 'package:suguna_student_app/core/services/service_locator.dart';

import '../../../core/resources/app_strings.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/routes/route_config.dart';
import '../../../core/services/fiis_api_service.dart';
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
  var isProcessingImages = false.obs;
  late Question question;
  late List<String> options;

  var profileService = ServiceLocator.get<ProfileApiService>();
  var fiisService = ServiceLocator.get<FiisApiService>();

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

  /// Navigate to question detail — downloads images on tap, then navigates
  Future<void> navigateToQuestion(Question q) async {
    isProcessingImages.value = true;

    try {
      // Process questionHtml images
      String processedHtml = q.questionHtml ?? '';
      if (_extractImageUrls(processedHtml).isNotEmpty) {
        processedHtml = await _replaceImagesWithBase64(processedHtml);
      }

      // Process option images
      final processedOptions = <String>[];
      for (final opt in q.options) {
        if (_extractImageUrls(opt).isNotEmpty) {
          processedOptions.add(await _replaceImagesWithBase64(opt));
          print("Imaes ${processedOptions}");

        } else {
          processedOptions.add(opt);
        }
      }

      // Build processed question
      question = Question(
        questionId: q.questionId,
        number: q.number,
        text: processedHtml,
        questionHtml: processedHtml,
        type: q.type,
        options: processedOptions,
        minRange: q.minRange,
        maxRange: q.maxRange,
        bookmarkId: q.bookmarkId,
        correctAnswer: q.correctAnswer,
        correctAnswers: q.correctAnswers,
        correctMatchAnswers: q.correctMatchAnswers,
        correctNumericalAnswer: q.correctNumericalAnswer,
        positiveMarks: q.positiveMarks,
        negativeMarks: q.negativeMarks,
        selectedAnswer: q.selectedAnswer,
        selectedAnswers: q.selectedAnswers,
        matchAnswers: q.matchAnswers,
        numericalAnswer: q.numericalAnswer,
        textAnswer: q.textAnswer,
      );
      options = processedOptions;
    } catch (e) {
      // Fallback: use original question if image processing fails
      question = q;
      options = q.options;
      print("Image processing failed: $e");
    } finally {
      isProcessingImages.value = false;
    }

    // Navigate after images are ready
    RouteConfig.router.push(AppRoutes.questionDetailsView);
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

          final questionHtml = fixLatexDelimiters(
            qJson['questionHtml'] as String? ?? '',
          );

          final rawOptions = _parseOptions(
            qJson['questionOptions'] as List<dynamic>? ?? [],
          );
          final processedOptions = rawOptions
              .map((opt) => fixLatexDelimiters(opt))
              .toList();

          final question = Question(
            questionId: qJson['questionId'] as String? ?? '',
            number: 1,
            text: questionHtml,
            questionHtml: questionHtml,
            type: parsedType,
            options: processedOptions,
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
      r'\\\(', // \(
      r'\\\)', // \)
      r'\\frac', // \frac
      r'\\sqrt', // \sqrt
      r'\\alpha|\\beta|\\gamma|\\delta|\\Delta',
      r'\\begin\{.*?\}', // environments
      r'\\end\{.*?\}',
      r'class="latex"', // <span class="latex">
    ];

    return latexPatterns.any((pattern) => RegExp(pattern).hasMatch(text));
  }

  /// Convert $...$ inside <span class="latex"> to \(...\) for MathJax v3,
  /// and also handle standalone $$...$$ and $...$ delimiters.
  /// Handles unclosed $ by treating remaining content as LaTeX.
  String fixLatexDelimiters(String html) {
    // Convert <span class="latex">$$...$$</span> → \[...\]
    var result = html.replaceAllMapped(
      RegExp(r'<span\s+class="latex">\s*\$\$(.*?)\$\$\s*</span>', dotAll: true),
          (m) => '\\[${m.group(1)}\\]',
    );
    // Convert <span class="latex">$...$</span> → \(...\)
    result = result.replaceAllMapped(
      RegExp(r'<span\s+class="latex">\s*\$(.*?)\$\s*</span>', dotAll: true),
          (m) => '\\(${m.group(1)}\\)',
    );
    // Handle <span class="latex">$...</span> (unclosed $) → \(...\)
    result = result.replaceAllMapped(
      RegExp(r'<span\s+class="latex">\s*\$(.*?)\s*</span>', dotAll: true),
          (m) => '\\(${m.group(1)}\\)',
    );
    // Bare $$...$$ → \[...\]
    result = result.replaceAllMapped(
      RegExp(r'\$\$(.+?)\$\$', dotAll: true),
          (m) => '\\[${m.group(1)}\\]',
    );
    // Bare $...$ → \(...\)
    result = result.replaceAllMapped(
      RegExp(r'\$(.+?)\$'),
          (m) => '\\(${m.group(1)}\\)',
    );
    // Bare unclosed $ at start (e.g. "$–L(\alpha)..." with no closing $)
    result = result.replaceAllMapped(
      RegExp(r'^\$(.+)', dotAll: true),
          (m) => '\\(${m.group(1)}\\)',
    );
    return result;
  }

  /// Extract all image URLs from HTML
  List<String> _extractImageUrls(String html) {
    final regex = RegExp(r'<img[^>]+src="([^">]+)"');
    return regex.allMatches(html).map((m) => m.group(1)!).toList();
  }

  /// Download images via signed URL and replace with base64 in HTML
  Future<String> _replaceImagesWithBase64(String html) async {
    final urls = _extractImageUrls(html);

    for (final url in urls) {
      try {
        final signedResponse = await fiisService.downloadQuestionImage(url);
        print("DEBUG signedResponse keys: ${signedResponse.keys.toList()}");
        print("DEBUG signedResponse: $signedResponse");

        if (signedResponse['status'] != true) {
          print("DEBUG: status is not true, skipping");
          continue;
        }

        final signedUrl = signedResponse['url'];
        print("DEBUG signedUrl: $signedUrl");

        if (signedUrl == null) {
          print("DEBUG: signedUrl is null, skipping");
          continue;
        }

        final bytes = await fiisService.downloadImageBytes(signedUrl);
        print("DEBUG: downloaded ${bytes.length} bytes");

        final base64Str = base64Encode(bytes);
        print("DEBUG: base64 length: ${base64Str.length}");

        final extension = url.split('.').last.split('?').first;
        final mimeType = extension.contains('png') ? 'image/png' : 'image/jpeg';

        html = html.replaceAll(url, 'data:$mimeType;base64,$base64Str');
        print("DEBUG: replaced URL with base64 data URI");
      } catch (e) {
        print("Image convert failed: $e");
      }
    }

    return html;
  }

  /// Process images in raw API response before parsing
  Future<void> _processQuestionImages(List data) async {
    for (var item in data) {
      final question = item['questionId'];

      // Process questionHtml
      if (question['questionHtml'] != null) {
        question['questionHtml'] =
        await _replaceImagesWithBase64(question['questionHtml']);
      }

      // Process options
      if (question['questionOptions'] != null) {
        for (var option in question['questionOptions']) {
          if (option['textHtml'] != null) {
            option['textHtml'] =
            await _replaceImagesWithBase64(option['textHtml']);
          }
        }
      }
    }
  }

}
