import 'package:dartz/dartz.dart';
import 'package:mobile_app/data/entities/responses/questions/exam_result_response.dart';
import 'package:mobile_app/domain/models/questions/questions_model.dart';

import '../../data/remotes/questions_remote.dart';
import '../exceptions/domain_exception.dart';
import '../models/history/history_detail_model.dart';
import '../models/history/history_model.dart';
import 'api_repository.dart';

class QuestionsRepository {
  /*final _remote = QuestionsRemote();

  Future<Either<DomainException, Map<String, dynamic>>> getTopics() async {
    return ApiRepository.execute(
      remoteCall: () => _remote.getTopics(),
      mapper: (data) async => data,
    );
  }*/
  final _remote = QuestionsRemote();

  // ... Versión nueva

  Future<Either<DomainException, Map<String, dynamic>>> getRecommendedActivities() async {
  return ApiRepository.execute(
  remoteCall: () => _remote.getRecommendedActivities(),
  mapper: (data) async => data,
  );
  }


  Future<Either<DomainException, Map<String, dynamic>>> getExamList() async {
    return ApiRepository.execute(
      remoteCall: () => _remote.getExamList(),
      mapper: (data) async => data,
    );
  }

  Future<Either<DomainException, QuestionsModel>> getQuestions() async {
    return ApiRepository.execute(
      remoteCall: () => _remote.getQuestions(),
      mapper: (data) async => QuestionsModel.fromMap(data),
    );
  }

  Future<Either<DomainException, QuestionsModel>> getExamQuestions({
    required String examId,
  }) async {
    return ApiRepository.execute(
      remoteCall: () => _remote.getExamQuestions(examId: examId),
      mapper: (data) async => QuestionsModel.fromMap(data),
    );
  }

  Future<Either<DomainException, bool>> submitAnswer({
    required String questionId,
    required String selectedOptionId,
    String? examId,
  }) async {
    return ApiRepository.execute(
      remoteCall: () => _remote.submitAnswer(
        questionId: questionId,
        selectedOptionId: selectedOptionId,
        examId: examId,
      ),
      mapper: (data) async => data,
    );
  }

  Future<Either<DomainException, ExamResultResponse>> getExamResult() async {
    return ApiRepository.execute(
      remoteCall: () => _remote.getExamResult(),
      mapper: (data) async => data,
    );
  }

  Future<Either<DomainException, ExamResultResponse>> submitBatch({
    String? examId,
    required List<Map<String, String>> answers,
  }) async {
    return ApiRepository.execute(
      remoteCall: () => _remote.submitBatch(examId: examId, answers: answers),
      mapper: (data) async => data,
    );
  }

  Future<Either<DomainException, Map<String, dynamic>>>
  getRecommendations() async {
    return ApiRepository.execute(
      remoteCall: () => _remote.getRecommendations(),
      mapper: (data) async => data,
    );
  }

  Future<Either<DomainException, HistoryModel>> getHistory() async {
    return ApiRepository.execute(
      remoteCall: () => _remote.getHistory(),
      mapper: (data) async => HistoryModel.fromJson(data),
    );
  }

  Future<Either<DomainException, HistoryDetailModel>> getHistoryDetail({
    required String attemptId,
  }) async {
    return ApiRepository.execute(
      remoteCall: () => _remote.getHistoryDetail(attemptId: attemptId),
      mapper: (data) async => HistoryDetailModel.fromResponse(data),
    );
  }
}
