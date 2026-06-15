// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'reinforcement_cubit.dart';

class ReinforcementState extends Equatable {
  final List<ReinforcementExamItem> exams;
  final StatusPage status;

  const ReinforcementState({
    this.status = StatusPage.initial,
    this.exams = const [],
  });

  @override
  List<Object?> get props => [status, exams];

  ReinforcementState copyWith({
    StatusPage? status,
    List<ReinforcementExamItem>? exams,
  }) {
    return ReinforcementState(
      status: status ?? this.status,
      exams: exams ?? this.exams,
    );
  }
}
