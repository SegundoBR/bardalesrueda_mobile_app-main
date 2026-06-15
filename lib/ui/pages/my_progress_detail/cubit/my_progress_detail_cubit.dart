import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mobile_app/domain/exceptions/status_page_value.dart';
import 'package:mobile_app/domain/models/history/history_detail_model.dart';
import 'package:mobile_app/domain/repositories/questions_repository.dart';

part 'my_progress_detail_state.dart';

class MyProgressDetailCubit extends Cubit<MyProgressDetailState> {
  MyProgressDetailCubit(this._questionsRepository)
    : super(const MyProgressDetailState());

  final QuestionsRepository _questionsRepository;
  String? _lastAttemptId;

  Future<void> getAttemptDetail({required String attemptId}) async {
    _lastAttemptId = attemptId;
    emit(state.copyWith(status: StatusPage.loading));

    final response = await _questionsRepository.getHistoryDetail(
      attemptId: attemptId,
    );

    response.fold((l) => emit(state.copyWith(status: StatusPage.error)), (r) {
      emit(
        state.copyWith(
          status: r.answers.isEmpty ? StatusPage.empty : StatusPage.success,
          detail: r,
        ),
      );
    });
  }

  Future<void> retry() async {
    final attemptId = _lastAttemptId;
    if (attemptId == null || attemptId.isEmpty) {
      return;
    }
    await getAttemptDetail(attemptId: attemptId);
  }
}
