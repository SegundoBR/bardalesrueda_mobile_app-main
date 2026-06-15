// ignore_for_file: public_member_api_docs, sort_constructors_first

class ExamAttemptResponse {
  final String id;
  final String title;
  final String attemptType;
  final int score;
  final int totalQuestions;
  final double percentage;
  final bool completed;
  final String startedAt;
  final String? completedAt;

  ExamAttemptResponse({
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

  factory ExamAttemptResponse.fromJson(Map<String, dynamic> json) {
    return ExamAttemptResponse(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      attemptType: json['attempt_type'] as String? ?? '',
      score: json['score'] as int? ?? 0,
      totalQuestions: json['total_questions'] as int? ?? 0,
      percentage: (json['percentage'] as num?)?.toDouble() ?? 0.0,
      completed: json['completed'] as bool? ?? false,
      startedAt: json['started_at'] as String? ?? '',
      completedAt: json['completed_at'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'title': title,
      'attempt_type': attemptType,
      'score': score,
      'total_questions': totalQuestions,
      'percentage': percentage,
      'completed': completed,
      'started_at': startedAt,
      'completed_at': completedAt,
    };
  }
}
