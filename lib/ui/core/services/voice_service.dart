import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';

class VoiceService extends ChangeNotifier {
  final FlutterTts _tts = FlutterTts();

  bool _initialized = false;
  bool _isSpeaking = false;
  String? _lastSpokenText;

  bool get isSpeaking => _isSpeaking;
  String? get lastSpokenText => _lastSpokenText;

  Future<void> initialize() async {
    if (_initialized) {
      return;
    }

    try {
      await _tts.setLanguage('es-ES');
      await _tts.setSpeechRate(0.45);
      await _tts.setPitch(1.0);
      await _tts.setVolume(1.0);
      await _tts.awaitSpeakCompletion(true);

      _tts.setStartHandler(() {
        _setSpeaking(true);
      });

      _tts.setCompletionHandler(() {
        _setSpeaking(false);
      });

      _tts.setCancelHandler(() {
        _setSpeaking(false);
      });

      _tts.setErrorHandler((_) {
        _setSpeaking(false);
      });

      _initialized = true;
    } catch (_) {
      _initialized = false;
    }
  }

  Future<void> speak(String text) async {
    final normalized = text.trim();
    if (normalized.isEmpty) {
      return;
    }

    try {
      if (!_initialized) {
        await initialize();
      }

      await stop();
      _lastSpokenText = normalized;
      notifyListeners();

      _setSpeaking(true);
      await _tts.speak(normalized);
    } catch (_) {
      _setSpeaking(false);
    }
  }

  Future<void> stop() async {
    try {
      await _tts.stop();
    } catch (_) {
      // Ignore platform-level stop failures and keep app flow responsive.
    } finally {
      _setSpeaking(false);
    }
  }

  Future<void> pause() async {
    try {
      await _tts.pause();
    } catch (_) {
      // Some platforms may not fully support pause.
    } finally {
      _setSpeaking(false);
    }
  }

  Future<void> repeatLast() async {
    final previousText = _lastSpokenText;
    if (previousText == null || previousText.trim().isEmpty) {
      return;
    }

    await speak(previousText);
  }

  void _setSpeaking(bool value) {
    if (_isSpeaking == value) {
      return;
    }

    _isSpeaking = value;
    notifyListeners();
  }

  @override
  void dispose() {
    unawaited(stop());
    _tts.stop();
    super.dispose();
  }
}
