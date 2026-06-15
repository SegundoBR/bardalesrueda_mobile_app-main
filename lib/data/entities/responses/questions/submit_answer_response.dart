class SubmitAnswerResponse {
  final bool isCorrect;

  SubmitAnswerResponse({required this.isCorrect});

  factory SubmitAnswerResponse.fromMap(Map<String, dynamic> map) {
    return SubmitAnswerResponse(isCorrect: map['is_correct'] == true);
  }
}
