// ignore_for_file: public_member_api_docs, sort_constructors_first

import '../../../data/entities/responses/history/exam_attempt_response.dart';

class ExamAttemptModel {
  final String id;
  final String title;
  final String attemptType;
  final int score;
  final int totalQuestions;
  final double percentage;
  final bool completed;
  final String startedAt;
  final String? completedAt;

  ExamAttemptModel({
    required this.id,
    required this.title,
    required this.attemptType,
    required this.score,
    required this.totalQuestions,
    required this.percentage,
    required this.completed,
    required this.startedAt,
    this.completedAt,
  });

  factory ExamAttemptModel.fromJson(ExamAttemptResponse response) {
    return ExamAttemptModel(
      id: response.id,
      title: response.title,
      attemptType: response.attemptType,
      score: response.score,
      totalQuestions: response.totalQuestions,
      percentage: response.percentage,
      completed: response.completed,
      startedAt: response.startedAt,
      completedAt: response.completedAt,
    );
  }
}
