import 'package:flutter/material.dart';
import 'package:suguna_student_app/core/widgets/app_app_bar.dart';

class QuestionDetailView extends StatelessWidget {
  final String question;

  const QuestionDetailView({
    super.key,
    required this.question,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppAppBar(title: 'Question'),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(
          question,
          style: const TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
