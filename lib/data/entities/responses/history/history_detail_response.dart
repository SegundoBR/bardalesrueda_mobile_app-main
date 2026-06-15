// ignore_for_file: public_member_api_docs, sort_constructors_first

class HistoryDetailAnswerResponse {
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

  const HistoryDetailAnswerResponse({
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

  factory HistoryDetailAnswerResponse.fromJson(Map<String, dynamic> json) {
    return HistoryDetailAnswerResponse(
      id: json['id']?.toString() ?? '',
      questionId: json['question_id']?.toString() ?? '',
      questionTitle: json['question_title']?.toString() ?? '',
      questionText: json['question_text']?.toString() ?? '',
      selectedOptionId: json['selected_option_id']?.toString() ?? '',
      selectedOptionLabel: json['selected_option_label']?.toString() ?? '',
      correctOptionId: json['correct_option_id']?.toString(),
      correctOptionLabel: json['correct_option_label']?.toString() ?? '',
      isCorrect: json['is_correct'] == true,
      answeredAt: json['answered_at']?.toString() ?? '',
    );
  }
}

class HistoryDetailResponse {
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
  final List<HistoryDetailAnswerResponse> answers;

  const HistoryDetailResponse({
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

  factory HistoryDetailResponse.fromJson(Map<String, dynamic> json) {
    final answersRaw = (json['answers'] as List?) ?? const [];
    final parsedAnswers = answersRaw
        .whereType<Map<String, dynamic>>()
        .map(HistoryDetailAnswerResponse.fromJson)
        .toList();

    return HistoryDetailResponse(
      id: json['id']?.toString() ?? '',
      examId: json['exam_id']?.toString() ?? '',
      examTitle: json['exam_title']?.toString() ?? '',
      topicName: json['topic_name']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      attemptType: json['attempt_type']?.toString() ?? '',
      score: (json['score'] as num?)?.toInt() ?? 0,
      totalQuestions: (json['total_questions'] as num?)?.toInt() ?? 0,
      percentage: (json['percentage'] as num?)?.toDouble() ?? 0.0,
      completed: json['completed'] == true,
      startedAt: json['started_at']?.toString() ?? '',
      completedAt: json['completed_at']?.toString(),
      answers: parsedAnswers,
    );
  }
}
