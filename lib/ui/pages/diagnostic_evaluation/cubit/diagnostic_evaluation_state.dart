// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'diagnostic_evaluation_cubit.dart';

class DiagnosticEvaluationState extends Equatable {
  const DiagnosticEvaluationState({
    this.status = StatusPage.loading,
    this.questions = const [],
  });

  final StatusPage status;
  final List<QuestionEntityModel> questions;

  @override
  List<Object> get props => [questions, status];

  DiagnosticEvaluationState copyWith({
    StatusPage? status,
    List<QuestionEntityModel>? questions,
  }) {
    return DiagnosticEvaluationState(
      status: status ?? this.status,
      questions: questions ?? this.questions,
    );
  }
}
