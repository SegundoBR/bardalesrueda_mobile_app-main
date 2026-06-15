import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'diagnostic_evaluation_result_state.dart';

class DiagnosticEvaluationResultCubit
    extends Cubit<DiagnosticEvaluationResultState> {
  DiagnosticEvaluationResultCubit()
    : super(const DiagnosticEvaluationResultState());

  void setResult({required int score, required int totalQuestions}) {
    emit(
      state.copyWith(points: score.toDouble(), totalQuestions: totalQuestions),
    );
  }
}
