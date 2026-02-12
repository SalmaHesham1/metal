import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:metal/core/network/api_constants.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class DioFactory {
  DioFactory();

  /// Creates and configures a Dio instance with default settings.
  Future<Dio> getDio() async {
    Dio dio = Dio();
    await _setBaseOptions(dio);
    _setInterceptors(dio);

    return dio;
  }

  /// Sets base options for the Dio instance.
  Future<void> _setBaseOptions(Dio dio) async {
    final Map<String, String> headers = {
      ApiConstants.CONTENT_TYPE: ApiConstants.APPLICATION_JSON,
      ApiConstants.ACCEPT: ApiConstants.APPLICATION_JSON,
      ApiConstants.DEFAULT_LANGUAGE: "en",
      "User-Agent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64) FlutterApp/1.0",
    };

    dio.options = BaseOptions(
      baseUrl: ApiConstants.BASE_URL,
      receiveDataWhenStatusError: true,
      headers: headers,
      receiveTimeout: const Duration(seconds: 60),
      sendTimeout: const Duration(seconds: 30),
      connectTimeout: const Duration(seconds: 30),
      responseType: ResponseType.json,
      contentType: ApiConstants.APPLICATION_JSON,
    );
  }

  /// Adds interceptors to the Dio instance for dynamically adding the token.
  void _setInterceptors(Dio dio) {
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          // Dynamically add the Authorization token to headers
          return handler.next(options); // Continue with the request
        },
        onResponse: (response, handler) {
          return handler.next(response); // Continue with the response
        },
        onError: (DioException error, handler) {
          return handler.next(error); // Handle the error
        },
      ),
    );

    if (!kReleaseMode) {
      dio.interceptors.add(
        PrettyDioLogger(
          requestHeader: true,
          requestBody: true,
          responseHeader: true,
          responseBody: true,
          compact: true,
        ),
      );
    }
  }
}
