import 'package:dio/dio.dart';

import '../repositories/token_repository.dart';
import '../utils/logger.dart';

class AppInterceptors extends Interceptor {
  final TokenRepository _tokenRepository = TokenRepository();

  AppInterceptors();

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final startedAt = DateTime.now().millisecondsSinceEpoch;
    options.extra['request_started_at'] = startedAt;

    final requiresAuth = options.extra['requiresAuth'] != false;
    if (requiresAuth) {
      final accessToken = await _tokenRepository.getAccessToken();
      if (accessToken.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $accessToken';
      }
    }

    AppLogger.request(options);
    return handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    final startedAt =
        response.requestOptions.extra['request_started_at'] as int?;
    final elapsedMs = startedAt == null
        ? 0
        : DateTime.now().millisecondsSinceEpoch - startedAt;
    AppLogger.response(response, elapsedMs);
    return handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final startedAt = err.requestOptions.extra['request_started_at'] as int?;
    final elapsedMs = startedAt == null
        ? 0
        : DateTime.now().millisecondsSinceEpoch - startedAt;
    AppLogger.error(err, elapsedMs);

    return handler.next(err);
  }
}
