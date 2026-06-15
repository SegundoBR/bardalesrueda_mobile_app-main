// ignore_for_file: public_member_api_docs, sort_constructors_first
import '../../../data/entities/responses/history/history_response.dart';
import 'exam_attempt_model.dart';

class HistoryModel {
  final List<ExamAttemptModel> history;

  HistoryModel({required this.history});

  factory HistoryModel.fromJson(HistoryResponse response) {
    return HistoryModel(
      history: response.history
          .map((e) => ExamAttemptModel.fromJson(e))
          .toList(),
    );
  }
}
