// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:mobile_app/domain/services/auth_service.dart';

// part 'auth_state.dart';

// class AuthCubit extends Cubit<AuthState> {
//   final AuthService _authService;

//   AuthCubit(this._authService) : super(const AuthState.initial()) {
//     _initAuthStateListener();
//   }

//   void _initAuthStateListener() {
//     _authService.authStateChanges.listen((User? user) {
//       if (user != null) {
//         emit(AuthState.authenticated(user));
//       } else {
//         emit(const AuthState.unauthenticated());
//       }
//     });
//   }

//   /// Iniciar sesión con Google
//   Future<void> signInWithGoogle() async {
//     emit(const AuthState.loading());
//     try {
//       final result = await _authService.signInWithGoogle();
//       if (result != null) {
//         emit(AuthState.authenticated(result.user!));
//       } else {
//         emit(const AuthState.unauthenticated());
//       }
//     } catch (e) {
//       emit(AuthState.error(e.toString()));
//     }
//   }

//   /// Registrarse con correo y contraseña
//   Future<void> signUpWithEmail({
//     required String email,
//     required String password,
//   }) async {
//     emit(const AuthState.loading());
//     try {
//       final result = await _authService.signUpWithEmail(
//         email: email,
//         password: password,
//       );
//       emit(AuthState.authenticated(result.user!));
//     } catch (e) {
//       emit(AuthState.error(e.toString()));
//     }
//   }

//   /// Iniciar sesión con correo y contraseña
//   Future<void> signInWithEmail({
//     required String email,
//     required String password,
//   }) async {
//     emit(const AuthState.loading());
//     try {
//       final result = await _authService.signInWithEmail(
//         email: email,
//         password: password,
//       );
//       emit(AuthState.authenticated(result.user!));
//     } catch (e) {
//       emit(AuthState.error(e.toString()));
//     }
//   }

//   /// Cerrar sesión
//   Future<void> signOut() async {
//     try {
//       await _authService.signOut();
//       emit(const AuthState.unauthenticated());
//     } catch (e) {
//       emit(AuthState.error(e.toString()));
//     }
//   }

//   /// Reestablecer contraseña
//   Future<void> resetPassword({required String email}) async {
//     emit(const AuthState.loading());
//     try {
//       await _authService.resetPassword(email: email);
//       emit(const AuthState.passwordReset());
//     } catch (e) {
//       emit(AuthState.error(e.toString()));
//     }
//   }

//   /// Actualizar perfil del usuario
//   Future<void> updateUserProfile({
//     String? displayName,
//     String? photoURL,
//   }) async {
//     try {
//       await _authService.updateUserProfile(
//         displayName: displayName,
//         photoURL: photoURL,
//       );
//       if (_authService.currentUser != null) {
//         emit(AuthState.authenticated(_authService.currentUser!));
//       }
//     } catch (e) {
//       emit(AuthState.error(e.toString()));
//     }
//   }
// }
