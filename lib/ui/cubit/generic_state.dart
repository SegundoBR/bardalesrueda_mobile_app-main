// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'generic_cubit.dart';

enum TokenStatus { initial, noTokenExists, tokenExists, tokenLogout }

class GenericState extends Equatable {
  const GenericState({
    this.user,
    this.tokenStatus = TokenStatus.initial,
    this.userStatus = StatusPage.loading,
  });

  final UserEntityModel? user;
  final TokenStatus tokenStatus;
  final StatusPage userStatus;

  @override
  List<Object?> get props => [user, tokenStatus, userStatus];

  GenericState copyWith({
    UserEntityModel? user,
    TokenStatus? tokenStatus,
    StatusPage? userStatus,
  }) {
    return GenericState(
      user: user ?? this.user,
      tokenStatus: tokenStatus ?? this.tokenStatus,
      userStatus: userStatus ?? this.userStatus,
    );
  }
}
