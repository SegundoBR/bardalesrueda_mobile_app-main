class QuestionEntityResponse {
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

  QuestionEntityResponse({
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

  factory QuestionEntityResponse.fromMap(Map<String, dynamic> map) {
    final options = (map['options'] as List).cast<Map<String, dynamic>>();

    final leftOption = options
        .firstWhere((option) => option['position'] == 'LEFT')['label']
        .toString();
    final leftOptionId = options
        .firstWhere((option) => option['position'] == 'LEFT')['id']
        .toString();

    final rightOption = options
        .firstWhere((option) => option['position'] == 'RIGHT')['label']
        .toString();
    final rightOptionId = options
        .firstWhere((option) => option['position'] == 'RIGHT')['id']
        .toString();

    return QuestionEntityResponse(
      id: map['id'].toString(),
      title: map['title'].toString(),
      question: map['question_text'].toString(),
      spokenInstruction: map['spoken_instruction'].toString(),
      spokenQuestion: map['spoken_question'].toString(),
      spokenFeedbackCorrect: map['spoken_feedback_correct'].toString(),
      spokenFeedbackIncorrect: map['spoken_feedback_incorrect'].toString(),
      leftOptionId: leftOptionId,
      rightOptionId: rightOptionId,
      leftOption: leftOption,
      rightOption: rightOption,
    );
  }
}
