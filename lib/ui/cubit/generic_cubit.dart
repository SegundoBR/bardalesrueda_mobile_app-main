import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mobile_app/domain/repositories/user_repository.dart';

import '../../data/repositories/repositories.dart';
import '../../domain/exceptions/status_page_value.dart';
import '../../domain/models/user/user_entity_model.dart';

part 'generic_state.dart';

class GenericCubit extends Cubit<GenericState> {
  GenericCubit(this.userRepository) : super(GenericState());

  final UserRepository userRepository;

  void getToken() async {
    emit(const GenericState());

    final userId = await TokenRepository().getAccessToken();

    if (userId.isEmpty) {
      await Future.delayed(const Duration(seconds: 3));
      emit(
        state.copyWith(
          tokenStatus: TokenStatus.noTokenExists,
          userStatus: StatusPage.success,
        ),
      );
    } else {
      emit(state.copyWith(tokenStatus: TokenStatus.tokenExists));
      await Future.delayed(const Duration(seconds: 3));
      getProfile();
    }
  }

  void getProfile() async {

    final response = await userRepository.getProfile();

    response.fold(
          (l) async {

        await TokenRepository().logOut();

        emit(
          state.copyWith(
            tokenStatus: TokenStatus.noTokenExists,
            userStatus: StatusPage.success,
          ),
        );
      },
          (r) {

        emit(
          state.copyWith(
            tokenStatus: TokenStatus.tokenExists,
            userStatus: StatusPage.success,
            user: r.user,
          ),
        );
      },
    );
  }
}
