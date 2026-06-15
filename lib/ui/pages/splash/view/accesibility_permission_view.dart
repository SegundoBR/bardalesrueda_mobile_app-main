
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter/cupertino.dart';
import 'package:mobile_app/ui/pages/splash/view/splash_view.dart';
import 'package:mobile_app/ui/pages/auth/login/view/login_view.dart';

class AccessibilityPermissionView extends StatefulWidget {
  const AccessibilityPermissionView({super.key});

  @override
  State<AccessibilityPermissionView> createState() =>
      _AccessibilityPermissionViewState();
}

class _AccessibilityPermissionViewState
    extends State<AccessibilityPermissionView> {

  final FlutterTts tts = FlutterTts();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _speakInstruction();
    });
  }

  Future<void> _speakInstruction() async {
    await tts.setLanguage("es-ES");
    await tts.setSpeechRate(0.45);

    await tts.speak(
        "Para utilizar el reconocimiento de voz es necesario habilitar el micrófono. "
            "Toque dos veces cualquier parte de la pantalla para continuar."
    );

    await tts.speak(
        "Se abrirá una ventana de permisos. "
            "Seleccione permitir mientras la aplicación está en uso. "
            "Luego podrá responder los ejercicios usando su voz."
    );
  }

  Future<void> requestMicrophonePermission() async {

    final status = await Permission.microphone.request();

    if (!mounted) return;

    if (status.isGranted) {

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const LoginView(),
        ),
      );

    } else {

      await tts.speak(
          "Debe permitir el acceso al micrófono para utilizar los comandos de voz."
      );

    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onDoubleTap: requestMicrophonePermission,
        child: const Center(
          child: Text(
            "Toque dos veces para habilitar el micrófono",
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}



