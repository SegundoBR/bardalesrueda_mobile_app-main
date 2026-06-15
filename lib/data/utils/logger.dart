import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class AppLogger {
  static void request(RequestOptions options) {
    if (!kDebugMode) {
      return;
    }

    debugPrint(
      '[API][REQUEST] ${options.method} ${options.baseUrl}${options.path} '
      'query=${options.queryParameters} headers=${options.headers} body=${options.data}',
    );
  }

  static void response(Response<dynamic> response, int elapsedMs) {
    if (!kDebugMode) {
      return;
    }

    final request = response.requestOptions;
    debugPrint(
      '[API][RESPONSE] ${request.method} ${request.baseUrl}${request.path} '
      'status=${response.statusCode} time=${elapsedMs}ms data=${response.data}',
    );
  }

  static void error(DioException error, int elapsedMs) {
    if (!kDebugMode) {
      return;
    }

    final request = error.requestOptions;
    debugPrint(
      '[API][ERROR] ${request.method} ${request.baseUrl}${request.path} '
      'status=${error.response?.statusCode} type=${error.type} '
      'time=${elapsedMs}ms message=${error.message} data=${error.response?.data}',
    );
  }
}
