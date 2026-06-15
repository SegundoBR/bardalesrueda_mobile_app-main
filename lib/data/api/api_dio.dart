import 'package:dio/dio.dart';

import 'api_constants.dart';
import 'api_interceptors.dart';
import 'response_interceptors.dart';

class ApiDio {
  late final Dio dio;
  late final Dio tokenDio;
  late final Dio dioFormData;

  /// Language set in Español
  static String currentLanguage = 'es';
  static String version = '1.0.0';
  static String timezone = DateTime.now().timeZoneName;

  static void changeCurrentLanguage(String language, String newVersion) {
    currentLanguage = language;
    version = newVersion;
  }

  ApiDio._internal() {
    dio = _createDio();
    tokenDio = dio;
    dioFormData = _createDioFormData();
  }

  static ApiDio? _instance;

  factory ApiDio() {
    _instance ??= ApiDio._internal();
    return _instance!;
  }

  /// ----------------------------
  ///     DIO CONFIG creators
  /// ----------------------------

  static Dio _baseConfig({Map<String, dynamic>? extraHeaders}) {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiConstant.url,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        sendTimeout: const Duration(seconds: 30),
        headers: {
          Headers.contentTypeHeader: Headers.jsonContentType,
          Headers.acceptHeader: Headers.jsonContentType,
          'Accept-Language': currentLanguage,
          'Time-Zone': timezone,
          'App-Version': version,
          ...?extraHeaders,
        },
      ),
    );

    dio.interceptors.addAll([AppInterceptors(), ResponseInterceptors(dio)]);

    return dio;
  }

  static Dio _createDio() {
    return _baseConfig();
  }

  static Dio _createDioFormData() {
    return _baseConfig(
      extraHeaders: {Headers.contentTypeHeader: 'multipart/form-data'},
    );
  }
}
