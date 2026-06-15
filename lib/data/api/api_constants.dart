import 'package:flutter/foundation.dart';


class ApiConstant {
  static const String apiPath = '/api';

  // Backend desplegado en Render
  static const String _baseUrl =
      'https://mathdv-backend.onrender.com';

  static String get url => '$_baseUrl$apiPath/';
}

/*
class ApiConstant {
  static const String apiPath = '/api';

  // ⚙️ URLs de debug por plataforma
  static const String _debugAndroidEmulatorBaseUrl = 'http://10.0.2.2:8000';
  static const String _debugWebBaseUrl = 'http://127.0.0.1:8000';
  static const String _debugLanBaseUrl = 'http://192.168.100.206:8000';

  // 🌐 URL de producción
  static const String _releaseBaseUrl =
      'https://fa2f-2800-200-f290-55e-c979-d3bd-f875-2a68.ngrok-free.app';

  static String get _debugBaseUrl {
    if (kIsWeb) {
      return _debugWebBaseUrl;
    }

    if (defaultTargetPlatform == TargetPlatform.android) {
      return _debugAndroidEmulatorBaseUrl;
    }

    return _debugLanBaseUrl;
  }

  /// BASE URL según modo de compilación
  static String get baseUrl => kReleaseMode ? _releaseBaseUrl : _debugBaseUrl;

  /// URL FINAL
  static String get url => '$baseUrl$apiPath/';
}
*/
//   // - Web (Chrome): usa urlLocal (127.0.0.1)
//   // - Android Emulator: usa urlDev (10.0.2.2)
//   // - Para cambiar a ngrok, usa: static String url = '$urlNgrok/api/v1/';
//   static String get url {
//     final selectedUrl = kIsWeb ? '$urlLocal/api/v1/' : '$urlDev/api/v1/';
//     // Log temporal para debug
//     print('🔍 API URL: $selectedUrl (kIsWeb: $kIsWeb)');
//     return selectedUrl;
//   }
// }
