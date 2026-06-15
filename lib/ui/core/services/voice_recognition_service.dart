import 'package:speech_to_text/speech_to_text.dart';

class VoiceRecognitionService {
  final SpeechToText _speech = SpeechToText();

  Future<bool> initialize() async {
    return await _speech.initialize(
      onStatus: (status) {
        print('Speech status: $status');
      },
      onError: (error) {
        print('Speech error: $error');
      },
    );
  }

  Future<void> listen(
      Function(String text) onResult,
      ) async {
    await _speech.listen(
      localeId: 'es_PE',
      listenMode: ListenMode.dictation,
      pauseFor: const Duration(seconds: 10),
      listenFor: const Duration(seconds: 30),
      onResult: (result) {
        onResult(
          result.recognizedWords.toLowerCase(),
        );
      },
    );
  }

  Future<void> stop() async {
    await _speech.stop();
  }
}