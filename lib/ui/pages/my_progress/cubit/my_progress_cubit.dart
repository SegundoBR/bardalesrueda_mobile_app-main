import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mobile_app/domain/exceptions/status_page_value.dart';
import 'package:mobile_app/domain/repositories/questions_repository.dart';

import '../../../../domain/models/history/exam_attempt_model.dart';

part 'my_progress_state.dart';

class MyProgressCubit extends Cubit<MyProgressState> {
  MyProgressCubit(this.questionsRepository) : super(const MyProgressState());

  final QuestionsRepository questionsRepository;

  Future<void> getHistory() async {
    emit(state.copyWith(status: StatusPage.loading));

    final response = await questionsRepository.getHistory();

    response.fold(
      (l) {
        emit(state.copyWith(status: StatusPage.error));
      },
      (r) {
        emit(
          state.copyWith(
            status: r.history.isEmpty ? StatusPage.empty : StatusPage.success,
            history: r.history,
          ),
        );
      },
    );
  }
}
