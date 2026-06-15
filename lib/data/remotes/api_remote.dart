// ignore_for_file: constant_identifier_names

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../api/api_dio.dart';
import '../exceptions/data_exception.dart';
import '../utils/api_error_mapper.dart';
import '../utils/response_parser.dart';

enum HttpMethod { GET, POST, PUT, PATCH, DELETE }

class ApiRemote {
  static Future<Either<DataException, T>> safeApiCall<T>({
    required String url,
    Dio? dio,
    required HttpMethod method,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? body,
    FormData? formData,
    Map<String, String>? headers,
    required T Function(Map<String, dynamic>) fromMap,
  }) async {
    try {
      final dioClient = dio ?? ApiDio().tokenDio;
      final hasFormData = formData != null;

      final response = await dioClient.request(
        url,
        queryParameters: queryParameters,
        data: formData ?? body,
        options: Options(
          method: method.name,
          headers: headers,
          contentType: hasFormData
              ? 'multipart/form-data'
              : Headers.jsonContentType,
        ),
      );

      final statusCode = response.statusCode ?? 0;
      if (statusCode == 204) {
        return Right(fromMap(<String, dynamic>{}));
      }

      final payload = ResponseParser.successPayload(response.data);
      if (payload.isEmpty && statusCode != 200 && statusCode != 201) {
        return Left(DataException.unexpected());
      }

      return Right(fromMap(payload));
    } on DioException catch (e) {
      return Left(ApiErrorMapper.fromDioException(e));
    } catch (e) {
      final message = e.toString();
      return Left(DataException.unexpected(backendMessage: message));
    }
  }
}
