// ignore_for_file: public_member_api_docs, sort_constructors_first

import '../../../data/entities/responses/history/history_detail_response.dart';

class HistoryDetailAnswerModel {
  final String id;
  final String questionId;
  final String questionTitle;
  final String questionText;
  final String selectedOptionId;
  final String selectedOptionLabel;
  final String? correctOptionId;
  final String correctOptionLabel;
  final bool isCorrect;
  final String answeredAt;

  const HistoryDetailAnswerModel({
    required this.id,
    required this.questionId,
    required this.questionTitle,
    required this.questionText,
    required this.selectedOptionId,
    required this.selectedOptionLabel,
    required this.correctOptionId,
    required this.correctOptionLabel,
    required this.isCorrect,
    required this.answeredAt,
  });

  factory HistoryDetailAnswerModel.fromResponse(
    HistoryDetailAnswerResponse response,
  ) {
    return HistoryDetailAnswerModel(
      id: response.id,
      questionId: response.questionId,
      questionTitle: response.questionTitle,
      questionText: response.questionText,
      selectedOptionId: response.selectedOptionId,
      selectedOptionLabel: response.selectedOptionLabel,
      correctOptionId: response.correctOptionId,
      correctOptionLabel: response.correctOptionLabel,
      isCorrect: response.isCorrect,
      answeredAt: response.answeredAt,
    );
  }
}

class HistoryDetailModel {
  final String id;
  final String examId;
  final String examTitle;
  final String topicName;
  final String title;
  final String attemptType;
  final int score;
  final int totalQuestions;
  final double percentage;
  final bool completed;
  final String startedAt;
  final String? completedAt;
  final List<HistoryDetailAnswerModel> answers;

  const HistoryDetailModel({
    required this.id,
    required this.examId,
    required this.examTitle,
    required this.topicName,
    required this.title,
    required this.attemptType,
    required this.score,
    required this.totalQuestions,
    required this.percentage,
    required this.completed,
    required this.startedAt,
    required this.completedAt,
    required this.answers,
  });

  factory HistoryDetailModel.fromResponse(HistoryDetailResponse response) {
    return HistoryDetailModel(
      id: response.id,
      examId: response.examId,
      examTitle: response.examTitle,
      topicName: response.topicName,
      title: response.title,
      attemptType: response.attemptType,
      score: response.score,
      totalQuestions: response.totalQuestions,
      percentage: response.percentage,
      completed: response.completed,
      startedAt: response.startedAt,
      completedAt: response.completedAt,
      answers: response.answers
          .map(HistoryDetailAnswerModel.fromResponse)
          .toList(),
    );
  }
}
