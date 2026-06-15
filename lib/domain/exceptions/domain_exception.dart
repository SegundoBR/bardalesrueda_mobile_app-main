import '../../data/exceptions/data_error_type.dart';
import '../../data/exceptions/data_exception.dart';
import 'status_page_value.dart';

class DomainException implements Exception {
  final int statusCode;
  final String message;
  final StatusPage statusPage;

  const DomainException({
    required this.message,
    required this.statusPage,
    this.statusCode = 0,
  });

  factory DomainException.fromDataException(DataException e) {
    final safeMessage = e.backendMessage.trim().isNotEmpty
        ? e.backendMessage
        : e.message;

    return DomainException(
      statusCode: e.statusCode,
      message: safeMessage,
      statusPage: _mapToStatusPage(e),
    );
  }

  static StatusPage _mapToStatusPage(DataException e) {
    switch (e.type) {
      case DataErrorType.noInternet:
      case DataErrorType.timeout:
      case DataErrorType.cancelled:
        return StatusPage.noConnection;

      case DataErrorType.unauthorized:
      case DataErrorType.forbidden:
        return StatusPage.unauthorized;

      case DataErrorType.badRequest:
      case DataErrorType.validation:
      case DataErrorType.conflict:
      case DataErrorType.notFound:
      case DataErrorType.tooManyRequests:
        return StatusPage.backendError;

      case DataErrorType.server:
        return StatusPage.serverError;

      case DataErrorType.unexpected:
        return StatusPage.unknown;
    }
  }
}
