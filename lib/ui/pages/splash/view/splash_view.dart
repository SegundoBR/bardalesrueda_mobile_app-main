import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_app/ui/cubit/generic_cubit.dart';
import 'package:mobile_app/ui/pages/auth/login/view/login_view.dart';
import 'package:mobile_app/ui/pages/onboarding/view/onboarding_view.dart';

import '../../../../domain/exceptions/exceptions.dart';
import '../../../widgets/generic_layout.dart';
import '../widgets/splash_content.dart';
import 'accesibility_permission_view.dart';
import 'package:flutter_tts/flutter_tts.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  late GenericCubit genericCubit;
  final FlutterTts tts = FlutterTts();

  @override
  void initState() {
    super.initState();
    super.initState();

    _speakWelcomeMessage();

    genericCubit = context.read<GenericCubit>();
    genericCubit.getToken();
  }

  Future<void> _speakWelcomeMessage() async {
    await tts.setLanguage("es-ES");
    await tts.setSpeechRate(0.45);

    await tts.speak(
        "Espere un momento. Estamos preparando el contenido."
    );
  }

  @override
  Widget build(BuildContext context) {
    return GenericLayout(
      body: BlocListener<GenericCubit, GenericState>(
        listenWhen: (previous, current) =>
            previous.userStatus != current.userStatus,
        listener: (context, state) async {
          if (state.userStatus == StatusPage.success) {
            switch (state.tokenStatus) {
              case TokenStatus.tokenExists:
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => OnboardingView()),
                  (_) => false,
                );
                break;

              case TokenStatus.noTokenExists:
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const AccessibilityPermissionView(),),
                      (_) => false,
                );
                break;

              default:
                break;
            }
          }
          if (state.userStatus == StatusPage.error) {

            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                builder: (context) => LoginView(),
              ),
                  (_) => false,
            );
          }
        },
        child: SplashContent(),

      ),
    );
  }
}
