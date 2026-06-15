import 'package:dartz/dartz.dart';
import 'package:mobile_app/data/api/api.dart';
import 'package:mobile_app/data/entities/responses/questions/exam_result_response.dart';
import 'package:mobile_app/data/entities/responses/questions/questions_response.dart';
import 'package:mobile_app/data/entities/responses/questions/submit_answer_response.dart';
import 'package:mobile_app/data/exceptions/data_exception.dart';

import '../entities/responses/history/history_detail_response.dart';
import '../entities/responses/history/history_response.dart';
import '../implements/questions_implement.dart';
import 'api_remote.dart';



class QuestionsRemote extends QuestionsImplement {
  @override
  Future<Either<DataException, Map<String, dynamic>>> getTopics() {
    return ApiRemote.safeApiCall<Map<String, dynamic>>(
      url: EndPointsConstants.topics,
      method: HttpMethod.GET,
      fromMap: (map) => map,
    );
  }

  @override
  Future<Either<DataException, Map<String, dynamic>>> getRecommendedActivities() {
    return ApiRemote.safeApiCall<Map<String, dynamic>>(
      url: EndPointsConstants.recommendedActivities,
      method: HttpMethod.GET,
      fromMap: (map) => map,
    );
  }




  @override
  Future<Either<DataException, Map<String, dynamic>>> getExamList() {
    return ApiRemote.safeApiCall<Map<String, dynamic>>(
      url: EndPointsConstants.examList,
      method: HttpMethod.GET,
      fromMap: (map) => map,
    );
  }

  @override
  Future<Either<DataException, QuestionsResponse>> getQuestions() {
    return ApiRemote.safeApiCall<QuestionsResponse>(
      url: EndPointsConstants.questions,
      method: HttpMethod.GET,
      fromMap: QuestionsResponse.fromMap,
    );
  }

  @override
  Future<Either<DataException, QuestionsResponse>> getExamQuestions({
    required String examId,
  }) {
    return ApiRemote.safeApiCall<QuestionsResponse>(
      url: EndPointsConstants.examQuestions.replaceAll('{exam_id}', examId),
      method: HttpMethod.GET,
      fromMap: QuestionsResponse.fromMap,
    );
  }

  @override
  Future<Either<DataException, bool>> submitAnswer({
    required String questionId,
    required String selectedOptionId,
    String? examId,
  }) async {
    final body = <String, dynamic>{
      'question_id': questionId,
      'selected_option_id': selectedOptionId,
    };
    if (examId != null) {
      body['exam_id'] = examId;
    }

    final response = await ApiRemote.safeApiCall<SubmitAnswerResponse>(
      url: EndPointsConstants.submitAnswer,
      method: HttpMethod.POST,
      body: body,
      fromMap: SubmitAnswerResponse.fromMap,
    );
    return response.fold(
      (error) => Left(error),
      (data) => Right(data.isCorrect),
    );
  }

  @override
  Future<Either<DataException, ExamResultResponse>> getExamResult() {
    return ApiRemote.safeApiCall<ExamResultResponse>(
      url: EndPointsConstants.examResult,
      method: HttpMethod.GET,
      fromMap: ExamResultResponse.fromMap,
    );
  }

  @override
  Future<Either<DataException, ExamResultResponse>> submitBatch({
    String? examId,
    required List<Map<String, String>> answers,
  }) {
    final body = <String, dynamic>{'answers': answers};
    if (examId != null) {
      body['exam_id'] = examId;
    }

    return ApiRemote.safeApiCall<ExamResultResponse>(
      url: EndPointsConstants.submitBatch,
      method: HttpMethod.POST,
      body: body,
      fromMap: ExamResultResponse.fromMap,
    );
  }

  @override
  Future<Either<DataException, Map<String, dynamic>>> getRecommendations() {
    return ApiRemote.safeApiCall<Map<String, dynamic>>(
      url: EndPointsConstants.recommendations,
      method: HttpMethod.GET,
      fromMap: (map) => map,
    );
  }

  @override
  Future<Either<DataException, HistoryResponse>> getHistory() {
    return ApiRemote.safeApiCall<HistoryResponse>(
      url: EndPointsConstants.history,
      method: HttpMethod.GET,
      fromMap: HistoryResponse.fromJson,
    );
  }

  @override
  Future<Either<DataException, HistoryDetailResponse>> getHistoryDetail({
    required String attemptId,
  }) {
    return ApiRemote.safeApiCall<HistoryDetailResponse>(
      url: EndPointsConstants.historyDetail.replaceAll(
        '{attempt_id}',
        attemptId,
      ),
      method: HttpMethod.GET,
      fromMap: HistoryDetailResponse.fromJson,
    );
  }
}
