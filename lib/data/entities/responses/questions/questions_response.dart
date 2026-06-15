// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'question_entity_response.dart';

class QuestionsResponse {
  final List<QuestionEntityResponse> questions;
  QuestionsResponse({required this.questions});

  factory QuestionsResponse.fromMap(Map<String, dynamic> map) {
    return QuestionsResponse(
      questions: List<QuestionEntityResponse>.from(
        ((map['questions'] ?? []) as List).map<QuestionEntityResponse>(
          (x) => QuestionEntityResponse.fromMap(x),
        ),
      ),
    );
  }
}
