class ExamResultResponse {
  final int score;
  final int totalQuestions;
  final double percentage;
  final bool completed;

  const ExamResultResponse({
    required this.score,
    required this.totalQuestions,
    required this.percentage,
    required this.completed,
  });

  factory ExamResultResponse.fromMap(Map<String, dynamic> map) {
    return ExamResultResponse(
      score: (map['score'] as num?)?.toInt() ?? 0,
      totalQuestions: (map['total_questions'] as num?)?.toInt() ?? 0,
      percentage: (map['percentage'] as num?)?.toDouble() ?? 0,
      completed: map['completed'] == true,
    );
  }
}
