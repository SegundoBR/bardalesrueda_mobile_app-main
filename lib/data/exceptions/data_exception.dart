import 'data_error_type.dart';

class DataException implements Exception {
  final int statusCode;
  final String message;
  final String backendMessage;
  final DataErrorType type;

  const DataException({
    required this.message,
    required this.type,
    this.statusCode = 0,
    this.backendMessage = '',
  });

  factory DataException.noInternet() {
    return const DataException(
      message: 'No internet connection',
      type: DataErrorType.noInternet,
    );
  }

  factory DataException.timeout() {
    return const DataException(message: 'Timeout', type: DataErrorType.timeout);
  }

  factory DataException.cancelled() {
    return const DataException(
      message: 'Request cancelled',
      type: DataErrorType.cancelled,
    );
  }

  factory DataException.unauthorized() {
    return const DataException(
      message: 'Unauthorized',
      type: DataErrorType.unauthorized,
      statusCode: 401,
    );
  }

  factory DataException.forbidden({String backendMessage = ''}) {
    return DataException(
      message: 'Unauthorized',
      backendMessage: backendMessage,
      type: DataErrorType.forbidden,
      statusCode: 403,
    );
  }

  factory DataException.notFound({String backendMessage = ''}) {
    return DataException(
      message: 'Unexpected error',
      backendMessage: backendMessage,
      type: DataErrorType.notFound,
      statusCode: 404,
    );
  }

  factory DataException.conflict({String backendMessage = ''}) {
    return DataException(
      message: 'Validation error',
      backendMessage: backendMessage,
      type: DataErrorType.conflict,
      statusCode: 409,
    );
  }

  factory DataException.validation({String backendMessage = ''}) {
    return DataException(
      message: 'Validation error',
      backendMessage: backendMessage,
      type: DataErrorType.validation,
      statusCode: 422,
    );
  }

  factory DataException.tooManyRequests({String backendMessage = ''}) {
    return DataException(
      message: 'Unexpected error',
      backendMessage: backendMessage,
      type: DataErrorType.tooManyRequests,
      statusCode: 429,
    );
  }

  factory DataException.badRequest({String backendMessage = ''}) {
    return DataException(
      message: 'Validation error',
      backendMessage: backendMessage,
      type: DataErrorType.badRequest,
      statusCode: 400,
    );
  }

  factory DataException.server({String backendMessage = ''}) {
    return DataException(
      statusCode: 500,
      message: 'Server error',
      backendMessage: backendMessage,
      type: DataErrorType.server,
    );
  }

  factory DataException.unexpected({String backendMessage = ''}) {
    return DataException(
      message: 'Unexpected error',
      backendMessage: backendMessage,
      type: DataErrorType.unexpected,
    );
  }

  factory DataException.fromStatusCode({
    required int statusCode,
    String backendMessage = '',
  }) {
    switch (statusCode) {
      case 400:
        return DataException.badRequest(backendMessage: backendMessage);
      case 401:
        return DataException.unauthorized();
      case 403:
        return DataException.forbidden(backendMessage: backendMessage);
      case 404:
        return DataException.notFound(backendMessage: backendMessage);
      case 409:
        return DataException.conflict(backendMessage: backendMessage);
      case 422:
        return DataException.validation(backendMessage: backendMessage);
      case 429:
        return DataException.tooManyRequests(backendMessage: backendMessage);
      default:
        if (statusCode >= 500) {
          return DataException.server(backendMessage: backendMessage);
        }
        return DataException.unexpected(backendMessage: backendMessage);
    }
  }
}
