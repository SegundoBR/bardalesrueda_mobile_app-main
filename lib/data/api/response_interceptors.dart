import 'dart:async';

import 'package:dio/dio.dart';

import '../repositories/token_repository.dart';
import '../utils/json_safe_parser.dart';
import '../utils/response_parser.dart';
import 'end_points_constants.dart';

class ResponseInterceptors extends Interceptor {
  final Dio dio;
  final TokenRepository _tokenRepository = TokenRepository();
  late final Dio _refreshDio;

  Completer<String?>? _refreshCompleter;

  ResponseInterceptors(this.dio) {
    _refreshDio = Dio(
      BaseOptions(
        baseUrl: dio.options.baseUrl,
        headers: {
          Headers.contentTypeHeader: Headers.jsonContentType,
          Headers.acceptHeader: Headers.jsonContentType,
        },
      ),
    );
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    final statusCode = err.response?.statusCode;
    final originalRequest = err.requestOptions;
    final retryCount = (originalRequest.extra['retryCount'] as int?) ?? 0;

    if (statusCode != 401 ||
        retryCount > 0 ||
        _shouldSkipRefresh(originalRequest)) {
      return handler.next(err);
    }

    final newAccessToken = await _refreshAccessToken();
    if (newAccessToken == null || newAccessToken.isEmpty) {
      await _tokenRepository.logOut();
      return handler.next(err);
    }

    try {
      final retriedResponse = await _retryRequest(
        originalRequest,
        newAccessToken,
      );
      return handler.resolve(retriedResponse);
    } on DioException catch (retryError) {
      return handler.next(retryError);
    } catch (_) {
      return handler.next(err);
    }
  }

  bool _shouldSkipRefresh(RequestOptions request) {
    if (request.extra['skipAuthRefresh'] == true) {
      return true;
    }

    if (request.path.contains('auth/login/') ||
        request.path.contains('auth/register/') ||
        request.path.contains(EndPointsConstants.tokenRefresh) ||
        request.path.contains(EndPointsConstants.googleAuth)) {
      return true;
    }

    return false;
  }

  Future<String?> _refreshAccessToken() async {
    if (_refreshCompleter != null) {
      return _refreshCompleter!.future;
    }

    _refreshCompleter = Completer<String?>();

    try {
      final refreshToken = await _tokenRepository.getRefreshToken();
      if (refreshToken.isEmpty) {
        _refreshCompleter!.complete(null);
        return _refreshCompleter!.future;
      }

      final response = await _refreshDio.post(
        EndPointsConstants.tokenRefresh,
        data: {'refresh': refreshToken},
        options: Options(
          extra: {'skipAuthRefresh': true, 'requiresAuth': false},
        ),
      );

      final payload = ResponseParser.successPayload(response.data);
      final newAccessToken = JsonSafeParser.asString(payload['access_token']);
      final newRefreshToken = JsonSafeParser.asString(
        payload['refresh_token'],
        fallback: refreshToken,
      );

      if (newAccessToken.isEmpty) {
        _refreshCompleter!.complete(null);
        return _refreshCompleter!.future;
      }

      await _tokenRepository.setAccessToken(newAccessToken);
      await _tokenRepository.setRefreshToken(newRefreshToken);

      _refreshCompleter!.complete(newAccessToken);
      return _refreshCompleter!.future;
    } catch (_) {
      _refreshCompleter!.complete(null);
      return _refreshCompleter!.future;
    } finally {
      _refreshCompleter = null;
    }
  }

  Future<Response<dynamic>> _retryRequest(
    RequestOptions request,
    String newAccessToken,
  ) {
    final headers = Map<String, dynamic>.from(request.headers);
    headers['Authorization'] = 'Bearer $newAccessToken';

    return dio.request<dynamic>(
      request.path,
      data: request.data,
      queryParameters: request.queryParameters,
      options: Options(
        method: request.method,
        headers: headers,
        responseType: request.responseType,
        contentType: request.contentType,
        followRedirects: request.followRedirects,
        receiveDataWhenStatusError: request.receiveDataWhenStatusError,
        validateStatus: request.validateStatus,
        extra: {...request.extra, 'retryCount': 1},
      ),
      cancelToken: request.cancelToken,
      onReceiveProgress: request.onReceiveProgress,
      onSendProgress: request.onSendProgress,
    );
  }
}
