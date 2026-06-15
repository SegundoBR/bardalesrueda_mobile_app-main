// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'my_progress_cubit.dart';

class MyProgressState extends Equatable {
  final StatusPage status;
  final List<ExamAttemptModel> history;

  const MyProgressState({
    this.status = StatusPage.initial,
    this.history = const [],
  });

  @override
  List<Object?> get props => [status, history];

  MyProgressState copyWith({
    StatusPage? status,
    List<ExamAttemptModel>? history,
  }) {
    return MyProgressState(
      status: status ?? this.status,
      history: history ?? this.history,
    );
  }
}
