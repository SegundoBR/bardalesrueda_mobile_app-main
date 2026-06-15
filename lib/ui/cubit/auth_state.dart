// part of 'auth_cubit.dart';

// abstract class AuthState {
//   const AuthState();

//   const factory AuthState.initial() = _Initial;
//   const factory AuthState.loading() = _Loading;
//   const factory AuthState.authenticated(User user) = _Authenticated;
//   const factory AuthState.unauthenticated() = _Unauthenticated;
//   const factory AuthState.passwordReset() = _PasswordReset;
//   const factory AuthState.error(String message) = _Error;
// }

// class _Initial extends AuthState {
//   const _Initial();
// }

// class _Loading extends AuthState {
//   const _Loading();
// }

// class _Authenticated extends AuthState {
//   final User user;

//   const _Authenticated(this.user);
// }

// class _Unauthenticated extends AuthState {
//   const _Unauthenticated();
// }

// class _PasswordReset extends AuthState {
//   const _PasswordReset();
// }

// class _Error extends AuthState {
//   final String message;

//   const _Error(this.message);
// }
