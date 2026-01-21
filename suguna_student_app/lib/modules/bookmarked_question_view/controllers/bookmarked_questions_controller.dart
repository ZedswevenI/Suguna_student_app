import 'package:get/get.dart';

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
  final List<QuestionOption>? options;

  Question({required this.id, required this.text,this.options});
}

class BookmarkedQuestionsController extends GetxController {
  var expandedTopic = (-1).obs;
  var expandedSubTopic = (-1).obs;

  late Question question;
  late List<QuestionOption> options;


  final topics = <Topic>[
    Topic(
      title: 'Mathematics',
      subTopics: [
        SubTopic(
          title: 'Algebra',
          questions: [
            Question(
              id: 'q1',
              text: 'What is a linear equation?',
              options: [
                QuestionOption(id: 'a', text: 'An equation with one variable'),
                QuestionOption(id: 'b', text: 'An equation with power 2'),
                QuestionOption(id: 'c', text: 'An equation with two variables'),
                QuestionOption(id: 'd', text: 'An equation with no variables'),
              ]
            ),
            Question(
              id: 'q2',
              text: 'Solve x² − 4 = 0',
              options: [
                QuestionOption(id: 'a', text: 'An equation with one variable'),
                QuestionOption(id: 'b', text: 'An equation with power 2'),
                QuestionOption(id: 'c', text: 'An equation with two variables'),
                QuestionOption(id: 'd', text: 'An equation with no variables'),
              ]
            ),
          ],
        ),
      ],
    ),
    Topic(
      title: 'Physics',
      subTopics: [
        SubTopic(
          title: 'Motion',
          questions: [
            Question(
              id: 'q3',
              text: 'Define velocity',
              options: [
                QuestionOption(id: 'a', text: 'An equation with one variable'),
                QuestionOption(id: 'b', text: 'An equation with power 2'),
                QuestionOption(id: 'c', text: 'An equation with two variables'),
                QuestionOption(id: 'd', text: 'An equation with no variables'),
              ]
            ),
          ],
        ),
      ],
    ),
  ];

  void toggleTopic(int index) {
    expandedTopic.value =
    expandedTopic.value == index ? -1 : index;
    expandedSubTopic.value = -1;
  }

  void toggleSubTopic(int index) {
    expandedSubTopic.value =
    expandedSubTopic.value == index ? -1 : index;
  }

  void removeBookmark(String questionId) {
    for (var topic in topics) {
      for (var sub in topic.subTopics) {
        sub.questions.removeWhere((q) => q.id == questionId);
      }
    }
    update();
  }
}
