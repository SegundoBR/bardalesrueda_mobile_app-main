import 'dart:io';

import 'package:dio/dio.dart';

import '../exceptions/data_exception.dart';
import 'response_parser.dart';

class ApiErrorMapper {
  static DataException fromDioException(DioException error) {
    if (error.type == DioExceptionType.cancel) {
      return DataException.cancelled();
    }

    if (_isTimeout(error)) {
      return DataException.timeout();
    }

    if (_isNoConnection(error)) {
      return DataException.noInternet();
    }

    final statusCode = error.response?.statusCode ?? 0;
    if (statusCode > 0) {
      final backendMessage = ResponseParser.backendMessage(
        error.response?.data,
      );
      return DataException.fromStatusCode(
        statusCode: statusCode,
        backendMessage: backendMessage,
      );
    }

    return DataException.unexpected(
      backendMessage: ResponseParser.backendMessage(error.response?.data),
    );
  }

  static bool _isTimeout(DioException error) {
    return error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.receiveTimeout ||
        error.type == DioExceptionType.sendTimeout;
  }

  static bool _isNoConnection(DioException error) {
    if (error.type == DioExceptionType.connectionError) {
      return true;
    }

    return error.error is SocketException;
  }
}
