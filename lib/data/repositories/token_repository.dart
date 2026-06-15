import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class TokenRepository {
  final FlutterSecureStorage _storage;
  static final TokenRepository _instance = TokenRepository._internal();

  factory TokenRepository() {
    return _instance;
  }

  static const String _tokenKey = 'access_token';
  static const String _refreshTokenKey = 'refresh_token';
  static const String _themeKey = 'theme_mode';

  TokenRepository._internal({FlutterSecureStorage? storage})
    : _storage = storage ?? const FlutterSecureStorage();

  Future<void> setAccessToken(String token) async {
    await _safeWrite(_tokenKey, token.trim());
  }

  Future<String> getAccessToken() async {
    return _safeRead(_tokenKey);
  }

  Future<void> setRefreshToken(String token) async {
    await _safeWrite(_refreshTokenKey, token.trim());
  }

  Future<String> getRefreshToken() async {
    return _safeRead(_refreshTokenKey);
  }

  Future<void> setTheme(bool isDark) async {
    await _safeWrite(_themeKey, isDark ? '1' : '0');
  }

  Future<bool> getTheme() async {
    final value = await _safeRead(_themeKey);
    return value == '1';
  }

  Future<bool> logOut() async {
    await clearAuthTokens();
    return true;
  }

  Future<void> clearAuthTokens() async {
    try {
      await _storage.delete(key: _tokenKey);
      await _storage.delete(key: _refreshTokenKey);
    } catch (_) {
      // Token cleanup failures should never crash logout flow.
    }
  }

  Future<void> _safeWrite(String key, String value) async {
    try {
      await _storage.write(key: key, value: value);
    } catch (_) {
      // Storage write failures are swallowed to avoid hard crashes.
    }
  }

  Future<String> _safeRead(String key) async {
    try {
      final value = await _storage.read(key: key);
      return value ?? '';
    } catch (_) {
      return '';
    }
  }
}
