// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'my_progress_detail_cubit.dart';

class MyProgressDetailState extends Equatable {
  final StatusPage status;
  final HistoryDetailModel? detail;

  const MyProgressDetailState({this.status = StatusPage.initial, this.detail});

  @override
  List<Object?> get props => [status, detail];

  MyProgressDetailState copyWith({
    StatusPage? status,
    HistoryDetailModel? detail,
  }) {
    return MyProgressDetailState(
      status: status ?? this.status,
      detail: detail ?? this.detail,
    );
  }
}
