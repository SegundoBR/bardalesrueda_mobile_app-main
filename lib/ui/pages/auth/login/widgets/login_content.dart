import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:mobile_app/domain/exceptions/status_page_value.dart';
import 'package:mobile_app/presentation/theme/theme.dart';

import '../../../../core/services/voice_service.dart';
import '../cubit/login_cubit.dart';

class LoginContent extends StatefulWidget {
  const LoginContent({super.key});

  @override
  State<LoginContent> createState() => _LoginContentState();
}

class _LoginContentState extends State<LoginContent> {
  late final VoiceService _voiceService;

  @override
  void initState() {
    super.initState();

    _voiceService = VoiceService();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _voiceService.speak(
          'Hola. Presione dos veces la pantalla para iniciar sesión con su cuenta de Google.'
      );
    });
  }

  @override
  void dispose() {
    _voiceService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final styles = context.styles;

    return BlocBuilder<LoginCubit, LoginState>(
      builder: (context, state) {
        final isLoading = state.statusPage == StatusPage.loading;

        return GestureDetector(
          onDoubleTap: isLoading
              ? null
              : () => context.read<LoginCubit>().signInWithGoogle(),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Iconsax.microphone_2, size: 100, color: AppColors.primary),

                const SizedBox(height: 20),

                Text(
                  'Inicio de Sesion',
                  textAlign: TextAlign.center,
                  style: styles.titleLarge.copyWith(
                    fontSize: 28,
                    color: AppColors.textPrimary,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  isLoading
                      ? 'Iniciando sesion con Google...'
                      : 'Mantenga pulsado para iniciar sesión con su cuenta de Google',
                  textAlign: TextAlign.center,
                  style: styles.bodyMedium.copyWith(
                    fontSize: 15,
                    color: AppColors.textSecondary,
                  ),
                ),

                if (isLoading) ...[
                  const SizedBox(height: 20),
                  const CircularProgressIndicator(),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}



