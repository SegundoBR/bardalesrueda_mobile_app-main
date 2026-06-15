import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mobile_app/domain/exceptions/status_page_value.dart';
import 'package:mobile_app/domain/models/questions/question_entity_model.dart';
import 'package:mobile_app/domain/repositories/questions_repository.dart';

part 'diagnostic_evaluation_state.dart';

class DiagnosticEvaluationCubit extends Cubit<DiagnosticEvaluationState> {
  DiagnosticEvaluationCubit(this.questionsRepository)
    : super(DiagnosticEvaluationState());

  final QuestionsRepository questionsRepository;

  void getQuestions({String? examId}) async {
    emit(state.copyWith(status: StatusPage.loading));

    final response = examId == null
        ? await questionsRepository.getQuestions()
        : await questionsRepository.getExamQuestions(examId: examId);

    response.fold(
      (l) {
        emit(state.copyWith(status: StatusPage.error));
      },
      (r) {
        emit(
          state.copyWith(status: StatusPage.success, questions: r.questions),
        );
      },
    );
  }
}
