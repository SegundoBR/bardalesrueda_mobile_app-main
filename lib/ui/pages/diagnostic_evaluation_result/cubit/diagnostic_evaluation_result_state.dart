// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'diagnostic_evaluation_result_cubit.dart';

class DiagnosticEvaluationResultState extends Equatable {
  const DiagnosticEvaluationResultState({
    this.points = 0,
    this.totalQuestions = 0,
  });

  final double points;
  final int totalQuestions;

  double get percentage {
    if (totalQuestions == 0) {
      return 0;
    }
    return (points / totalQuestions) * 100;
  }

  @override
  List<Object> get props => [points, totalQuestions];

  DiagnosticEvaluationResultState copyWith({
    double? points,
    int? totalQuestions,
  }) {
    return DiagnosticEvaluationResultState(
      points: points ?? this.points,
      totalQuestions: totalQuestions ?? this.totalQuestions,
    );
  }
}
