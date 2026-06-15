class EndPointsConstants {
  static const String health = 'health/';
  static const String admin = 'admin/';

  static const String googleAuth = 'account/auth/google/';
  static const String userProfile = 'account/profile/';
  static const String tokenRefresh = 'tokenRefresh/';

  // Exam endpoints
  static const String topics = 'exam/topics/';
  static const String examList = 'exam/list/';
  static const String questions = 'exam/questions/';
  static const String recommendedActivities = 'exam/recommended-activities/';
  static const String examQuestions = 'exam/{exam_id}/questions/';
  static const String submitAnswer = 'exam/submit-answer/';
  static const String submitBatch = 'exam/submit-batch/';
  static const String recommendations = 'exam/recommendations/';
  static const String history = 'exam/history/';
  static const String historyDetail = 'exam/history/{attempt_id}/';
  static const String examResult = 'exam/result/';
}
