// ignore_for_file: public_member_api_docs, sort_constructors_first
import '../../../data/entities/responses/questions/questions_response.dart';
import 'question_entity_model.dart';

class QuestionsModel {
  final List<QuestionEntityModel> questions;
  QuestionsModel({required this.questions});

  factory QuestionsModel.fromMap(QuestionsResponse response) {
    return QuestionsModel(
      questions: List<QuestionEntityModel>.from(
        response.questions.map<QuestionEntityModel>(
          (x) => QuestionEntityModel.fromMap(x),
        ),
      ),
    );
  }
}
