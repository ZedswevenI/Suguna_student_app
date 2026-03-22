import 'package:get/get.dart';
import 'package:suguna_student_app/core/services/app_snackbar.dart';
import 'package:suguna_student_app/core/services/fiis_api_service.dart';
import 'package:suguna_student_app/core/services/service_locator.dart';

class PtmController extends GetxController {
  var isLoading = false.obs;
  var isSubmitting = false.obs;
  var ptmData = <Map<String, dynamic>>[].obs;

  /// Key = fieldId, Value = answer (String for text/radio, List<String> for checkbox)
  var currentAnswers = <String, dynamic>{}.obs;

  /// Key = fieldId, Value = true if field has validation error
  var fieldErrors = <String, bool>{}.obs;

  /// Remarks text for the current feedback form
  var remarksController = ''.obs;

  /// Index of the selected PTM for details view
  var selectedPtmIndex = 0.obs;

  var fisApiService = ServiceLocator.get<FiisApiService>();

  @override
  void onInit() {
    super.onInit();
    loadPtm();
  }

  Future<void> loadPtm() async {
    isLoading.value = true;
    try {
      var response = await fisApiService.listPtm();

      if (response['status'] == true) {
        ptmData.value = List<Map<String, dynamic>>.from(response['data']);
      }
    } catch (e) {
      AppSnackbar.show(e.toString(), type: SnackType.error);
    } finally {
      isLoading.value = false;
    }
  }

  /// Initialize answers map from a questions list
  void initAnswers(List<Map<String, dynamic>> questions) {
    currentAnswers.clear();
    fieldErrors.clear();
    remarksController.value = '';
    for (final q in questions) {
      final fieldId = q['fieldId'] as String;
      final fieldType = q['fieldType'] as String;
      final existingValue = q['fieldValue'];

      if (existingValue != null) {
        currentAnswers[fieldId] = existingValue;
      } else if (fieldType == 'checkbox') {
        currentAnswers[fieldId] = <String>[];
      } else {
        currentAnswers[fieldId] = '';
      }
    }
  }

  /// Set answer for a radio field
  void setRadioAnswer(String fieldId, String value) {
    currentAnswers[fieldId] = value;
    _clearError(fieldId);
    currentAnswers.refresh();
  }

  /// Toggle a checkbox option
  void toggleCheckboxOption(String fieldId, String option) {
    final list = List<String>.from(currentAnswers[fieldId] ?? []);
    if (list.contains(option)) {
      list.remove(option);
    } else {
      list.add(option);
    }
    currentAnswers[fieldId] = list;
    if (list.isNotEmpty) _clearError(fieldId);
    currentAnswers.refresh();
  }

  /// Set answer for a text field
  void setTextAnswer(String fieldId, String value) {
    currentAnswers[fieldId] = value;
    if (value.trim().isNotEmpty) _clearError(fieldId);
  }

  /// Clear error for a field
  void _clearError(String fieldId) {
    if (fieldErrors.containsKey(fieldId)) {
      fieldErrors.remove(fieldId);
      fieldErrors.refresh();
    }
  }

  /// Check if a field is required (radio & checkbox are required, text is optional)
  bool _isRequired(Map<String, dynamic> question) {
    final fieldType = question['fieldType'] as String;
    return fieldType == 'radio' || fieldType == 'checkbox';
  }

  /// Validate required fields and populate fieldErrors
  bool validateAnswers(List<Map<String, dynamic>> questions) {
    fieldErrors.clear();
    bool isValid = true;

    for (final q in questions) {
      if (!_isRequired(q)) continue;

      final fieldId = q['fieldId'] as String;
      final fieldType = q['fieldType'] as String;
      final answer = currentAnswers[fieldId];

      bool hasError = false;
      if (fieldType == 'checkbox') {
        hasError = answer == null || (answer as List).isEmpty;
      } else if (fieldType == 'radio') {
        hasError = answer == null || answer.toString().trim().isEmpty;
      }

      if (hasError) {
        fieldErrors[fieldId] = true;
        isValid = false;
      }
    }

    fieldErrors.refresh();
    return isValid;
  }

  /// Build the answers payload with only fieldId, fieldText, fieldValue
  List<Map<String, dynamic>> buildAnswersPayload(
      List<Map<String, dynamic>> questions) {
    return questions.map((q) {
      final answer = currentAnswers[q['fieldId']];
      return {
        'fieldId': q['fieldId'],
        'fieldText': q['fieldText'],
        'fieldValue':
            (answer is String && answer.trim().isEmpty) ? null : answer,
      };
    }).toList();
  }

  /// Submit pre-PTM feedback
  Future<bool> submitPrePtmFeedback(
      String ptmId, List<Map<String, dynamic>> questions) async {
    if (!validateAnswers(questions)) {
      return false;
    }
    isSubmitting.value = true;
    try {
      final answers = buildAnswersPayload(questions);
      await fisApiService.submitPrePtmFeedback({
        "ptmId": ptmId,
        "prePtmRemarks": remarksController.value.trim().isEmpty
            ? null
            : remarksController.value.trim(),
        "answers": answers,
      });
      return true;
    } catch (e) {
      AppSnackbar.show(e.toString(), type: SnackType.error);
      return false;
    } finally {
      isSubmitting.value = false;
    }
  }

  /// Submit post-PTM feedback
  Future<bool> submitPostPtmFeedback(
      String ptmId, List<Map<String, dynamic>> questions) async {
    if (!validateAnswers(questions)) {
      return false;
    }
    isSubmitting.value = true;
    try {
      final answers = buildAnswersPayload(questions);
      await fisApiService.submitPostPtmFeedback({
        "ptmId": ptmId,
        "postPtmRemarks": remarksController.value.trim().isEmpty
            ? null
            : remarksController.value.trim(),
        "answers": answers,
      });
      return true;
    } catch (e) {
      AppSnackbar.show(e.toString(), type: SnackType.error);
      return false;
    } finally {
      isSubmitting.value = false;
    }
  }

  bool isPrePtmSubmitted(Map<String, dynamic> ptm) {
    return ptm['prePtmSubmittedAt'] != null;
  }

  bool isPostPtmSubmitted(Map<String, dynamic> ptm) {
    return ptm['postPtmSubmittedAt'] != null;
  }

  bool isPostPtmEnabled(Map<String, dynamic> ptm) {
    return ptm['enablePostPtmFeedback'] == true;
  }

  String formatDate(int millis) {
    final date = DateTime.fromMillisecondsSinceEpoch(millis);
    return "${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}";
  }

  String formatTime(int millis) {
    final date = DateTime.fromMillisecondsSinceEpoch(millis);
    return "${date.hour}:${date.minute.toString().padLeft(2, '0')}";
  }
}
