// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:mobile_app/data/entities/responses/history/exam_attempt_response.dart';

class HistoryResponse {
  final List<ExamAttemptResponse> history;

  HistoryResponse({required this.history});

  factory HistoryResponse.fromJson(Map<String, dynamic> json) {
    final historyList = ((json['history'] ?? []) as List)
        .cast<Map<String, dynamic>>()
        .map((item) => ExamAttemptResponse.fromJson(item))
        .toList();

    return HistoryResponse(history: historyList);
  }
}
