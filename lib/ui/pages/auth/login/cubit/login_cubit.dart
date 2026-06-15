import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/services.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:mobile_app/domain/exceptions/exceptions.dart';
import 'package:mobile_app/domain/repositories/auth_repository.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit(
    this.authRepository, {
    FirebaseAuth? firebaseAuth,
    GoogleSignIn? googleSignIn,
  }) : _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance,
       _googleSignIn = googleSignIn ?? GoogleSignIn(),
       super(const LoginState());

  final AuthRepository authRepository;
  final FirebaseAuth _firebaseAuth;
  final GoogleSignIn _googleSignIn;

  Future<void> signInWithGoogle() async {
    emit(state.copyWith(statusPage: StatusPage.loading, message: ''));

    try {
      final googleUser = await _googleSignIn.signIn();

      if (googleUser == null) {
        emit(
          state.copyWith(
            statusPage: StatusPage.initial,
            message: 'Inicio de sesion cancelado.',
          ),
        );
        return;
      }

      final googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential = await _firebaseAuth.signInWithCredential(
        credential,
      );

      final idToken = await userCredential.user?.getIdToken();
      if (idToken == null || idToken.isEmpty) {
        emit(
          state.copyWith(
            statusPage: StatusPage.unknown,
            message: 'No se pudo obtener id_token de Firebase.',
          ),
        );
        return;
      }

      final result = await authRepository.loginWithGoogle(idToken: idToken);

      result.fold(
        (error) => emit(
          state.copyWith(statusPage: error.statusPage, message: error.message),
        ),
        (_) =>
            emit(state.copyWith(statusPage: StatusPage.success, message: '')),
      );
    } on PlatformException catch (e) {
      final raw = e.message ?? e.toString();
      final normalized = raw.toLowerCase();

      if (e.code == 'sign_in_failed' &&
          (normalized.contains('apiexception: 10') ||
              normalized.contains('developer_error'))) {
        emit(
          state.copyWith(
            statusPage: StatusPage.backendError,
            message:
                'Google Sign-In no esta configurado correctamente (SHA-1/OAuth). Revisa Firebase Console y google-services.json.',
          ),
        );
        return;
      }

      emit(state.copyWith(statusPage: StatusPage.unknown, message: raw));
    } catch (e) {
      emit(
        state.copyWith(statusPage: StatusPage.unknown, message: e.toString()),
      );
    }
  }
}
