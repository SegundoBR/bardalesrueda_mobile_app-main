// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'login_cubit.dart';

class LoginState extends Equatable {
  const LoginState({this.statusPage = StatusPage.initial, this.message = ''});

  final StatusPage statusPage;
  final String message;

  @override
  List<Object?> get props => [statusPage, message];

  LoginState copyWith({StatusPage? statusPage, String? message}) {
    return LoginState(
      statusPage: statusPage ?? this.statusPage,
      message: message ?? this.message,
    );
  }
}
