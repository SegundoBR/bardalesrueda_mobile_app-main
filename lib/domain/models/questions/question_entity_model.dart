import '../../../data/entities/responses/questions/question_entity_response.dart';

class QuestionEntityModel {
  final String id;
  final String title;
  final String question;
  final String spokenInstruction;
  final String spokenQuestion;
  final String spokenFeedbackCorrect;
  final String spokenFeedbackIncorrect;
  final String leftOptionId;
  final String rightOptionId;
  final String leftOption;
  final String rightOption;

  QuestionEntityModel({
    required this.id,
    required this.title,
    required this.question,
    required this.spokenInstruction,
    required this.spokenQuestion,
    required this.spokenFeedbackCorrect,
    required this.spokenFeedbackIncorrect,
    required this.leftOptionId,
    required this.rightOptionId,
    required this.leftOption,
    required this.rightOption,
  });

  factory QuestionEntityModel.fromMap(QuestionEntityResponse response) {
    return QuestionEntityModel(
      id: response.id,
      title: response.title,
      question: response.question,
      spokenInstruction: response.spokenInstruction,
      spokenQuestion: response.spokenQuestion,
      spokenFeedbackCorrect: response.spokenFeedbackCorrect,
      spokenFeedbackIncorrect: response.spokenFeedbackIncorrect,
      leftOptionId: response.leftOptionId,
      rightOptionId: response.rightOptionId,
      leftOption: response.leftOption,
      rightOption: response.rightOption,
    );
  }
}
