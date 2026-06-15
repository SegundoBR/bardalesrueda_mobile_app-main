import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_app/domain/repositories/auth_repository.dart';
import 'package:mobile_app/domain/repositories/user_repository.dart';
import 'package:mobile_app/ui/core/services/voice_service.dart';
import 'package:mobile_app/ui/pages/splash/view/splash_view.dart';
import 'package:provider/provider.dart';

import 'domain/repositories/questions_repository.dart';
import 'domain/services/auth_service.dart';
import 'firebase_options.dart';
import 'presentation/theme/app_theme.dart';
import 'ui/cubit/generic_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );

    print('Firebase OK');
  } catch (e) {
    print('Error Firebase: $e');
  }

  try {
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
  } catch (e) {
    print('Error Orientación: $e');
  }

  runApp(const MobileApp());
}

/*"""

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // ------------------------------
  // 📌 Estilo de la barra de estado
  // ------------------------------
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.white,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light,
      systemNavigationBarColor: Colors.black,
      systemNavigationBarIconBrightness: Brightness.light,
      systemNavigationBarDividerColor: Colors.black,
      systemNavigationBarContrastEnforced: true,
      systemStatusBarContrastEnforced: true,
    ),
  );

  runApp(const MobileApp());
}
"""*/
class MobileApp extends StatelessWidget {
  const MobileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<VoiceService>(
      create: (context) {
        final voiceService = VoiceService();
        unawaited(voiceService.initialize());
        return voiceService;
      },
      child: MultiRepositoryProvider(
        providers: [
          RepositoryProvider(create: (context) => QuestionsRepository()),
          RepositoryProvider(create: (context) => AuthService()),
          RepositoryProvider(create: (context) => AuthRepository()),
          RepositoryProvider(create: (context) => UserRepository()),
        ],
        child: MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (context) => GenericCubit(context.read<UserRepository>()),
            ),
          ],
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'MathDV',
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.lightTheme,
            themeMode: ThemeMode.light,
            locale: const Locale('es'),
            home: const SplashView(),
          ),
        ),
      ),
    );
  }
}
