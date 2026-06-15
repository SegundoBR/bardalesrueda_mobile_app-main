import 'package:dartz/dartz.dart';

import '../entities/responses/history/history_detail_response.dart';
import '../entities/responses/history/history_response.dart';
import '../entities/responses/questions/exam_result_response.dart';
import '../entities/responses/questions/questions_response.dart';
import '../exceptions/exceptions.dart';

abstract class QuestionsImplement {
  Future<Either<DataException, Map<String, dynamic>>> getTopics();

  Future<Either<DataException, Map<String, dynamic>>> getExamList();

  Future<Either<DataException, QuestionsResponse>> getQuestions();

  Future<Either<DataException, QuestionsResponse>> getExamQuestions({
    required String examId,
  });

  Future<Either<DataException, bool>> submitAnswer({
    required String questionId,
    required String selectedOptionId,
    String? examId,
  });

  Future<Either<DataException, ExamResultResponse>> submitBatch({
    String? examId,
    required List<Map<String, String>> answers,
  });

  Future<Either<DataException, Map<String, dynamic>>> getRecommendations();

  Future<Either<DataException, HistoryResponse>> getHistory();

  Future<Either<DataException, HistoryDetailResponse>> getHistoryDetail({
    required String attemptId,
  });

  Future<Either<DataException, ExamResultResponse>> getExamResult();
}
