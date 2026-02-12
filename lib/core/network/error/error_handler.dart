import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:metal/core/network/api_constants.dart';
import 'package:metal/core/network/error/error_model.dart';

class ErrorHandler implements Exception {
  late ApiErrorModel apiErrorModel;

  ErrorHandler.handle(dynamic error, BuildContext context) {
    if (error is DioException) {
      // Dio error from response or request
      apiErrorModel = _handleError(error, context);
    } else {
      // Default error
      apiErrorModel = DataSource.DEFAULT.getFailure(context);
    }
  }
}

ApiErrorModel _handleError(DioException error, BuildContext context) {
  switch (error.type) {
    case DioExceptionType.connectionTimeout:
      return DataSource.CONNECT_TIMEOUT.getFailure(context);
    case DioExceptionType.sendTimeout:
      return DataSource.SEND_TIMEOUT.getFailure(context);
    case DioExceptionType.receiveTimeout:
      return DataSource.RECIEVE_TIMEOUT.getFailure(context);
    case DioExceptionType.badResponse:
      final response = error.response;
      if (response != null && response.statusCode != null) {
        final data = response.data;

        // لو الـ data Map
        if (data is Map<String, dynamic>) {
          return ApiErrorModel(
            code: response.statusCode!,
            message: data["message"] ?? "Unknown server error",
          );
        }
        // لو الـ data String (HTML أو نص)
        else if (data is String) {
          return ApiErrorModel(
            code: response.statusCode!,
            message:
                "Server Error: ${response.statusCode} - ${response.statusMessage ?? data}",
          );
        }
        // أي نوع تاني أو null
        else {
          return ApiErrorModel(
            code: response.statusCode!,
            message: "Unknown server error",
          );
        }
      } else {
        return DataSource.DEFAULT.getFailure(context);
      }
    case DioExceptionType.cancel:
      return DataSource.CANCEL.getFailure(context);
    default:
      return DataSource.DEFAULT.getFailure(context);
  }
}

// ----------------- DataSource Enum & Extension -----------------

enum DataSource {
  SUCCESS,
  NO_CONTENT,
  BAD_REQUEST,
  FORBIDDEN,
  UNAUTORISED,
  NOT_FOUND,
  INTERNAL_SERVER_ERROR,
  CONNECT_TIMEOUT,
  CANCEL,
  RECIEVE_TIMEOUT,
  SEND_TIMEOUT,
  CACHE_ERROR,
  NO_INTERNET_CONNECTION,
  DEFAULT,
}

extension DataSourceExtension on DataSource {
  ApiErrorModel getFailure(BuildContext context) {
    switch (this) {
      case DataSource.SUCCESS:
        return ApiErrorModel(
          code: ResponseCode.SUCCESS,
          message: ResponseMessage.SUCCESS(context),
        );
      case DataSource.NO_CONTENT:
        return ApiErrorModel(
          code: ResponseCode.NO_CONTENT,
          message: ResponseMessage.NO_CONTENT(context),
        );
      case DataSource.BAD_REQUEST:
        return ApiErrorModel(
          code: ResponseCode.BAD_REQUEST,
          message: ResponseMessage.BAD_REQUEST(context),
        );
      case DataSource.FORBIDDEN:
        return ApiErrorModel(
          code: ResponseCode.FORBIDDEN,
          message: ResponseMessage.FORBIDDEN(context),
        );
      case DataSource.UNAUTORISED:
        return ApiErrorModel(
          code: ResponseCode.UNAUTORISED,
          message: ResponseMessage.UNAUTORISED(context),
        );
      case DataSource.NOT_FOUND:
        return ApiErrorModel(
          code: ResponseCode.NOT_FOUND,
          message: ResponseMessage.NOT_FOUND(context),
        );
      case DataSource.INTERNAL_SERVER_ERROR:
        return ApiErrorModel(
          code: ResponseCode.INTERNAL_SERVER_ERROR,
          message: ResponseMessage.INTERNAL_SERVER_ERROR(context),
        );
      case DataSource.CONNECT_TIMEOUT:
        return ApiErrorModel(
          code: ResponseCode.CONNECT_TIMEOUT,
          message: ResponseMessage.CONNECT_TIMEOUT(context),
        );
      case DataSource.CANCEL:
        return ApiErrorModel(
          code: ResponseCode.CANCEL,
          message: ResponseMessage.CANCEL(context),
        );
      case DataSource.RECIEVE_TIMEOUT:
        return ApiErrorModel(
          code: ResponseCode.RECIEVE_TIMEOUT,
          message: ResponseMessage.RECIEVE_TIMEOUT(context),
        );
      case DataSource.SEND_TIMEOUT:
        return ApiErrorModel(
          code: ResponseCode.SEND_TIMEOUT,
          message: ResponseMessage.SEND_TIMEOUT(context),
        );
      case DataSource.CACHE_ERROR:
        return ApiErrorModel(
          code: ResponseCode.CACHE_ERROR,
          message: ResponseMessage.CACHE_ERROR(context),
        );
      case DataSource.NO_INTERNET_CONNECTION:
        return ApiErrorModel(
          code: ResponseCode.NO_INTERNET_CONNECTION,
          message: ResponseMessage.NO_INTERNET_CONNECTION(context),
        );
      case DataSource.DEFAULT:
        return ApiErrorModel(
          code: ResponseCode.DEFAULT,
          message: ResponseMessage.DEFAULT(context),
        );
    }
  }
}

// ----------------- Response Codes -----------------

class ResponseCode {
  static const int SUCCESS = 200;
  static const int NO_CONTENT = 201;
  static const int BAD_REQUEST = 400;
  static const int UNAUTORISED = 401;
  static const int FORBIDDEN = 403;
  static const int INTERNAL_SERVER_ERROR = 500;
  static const int NOT_FOUND = 404;

  // Local codes
  static const int CONNECT_TIMEOUT = -1;
  static const int CANCEL = -2;
  static const int RECIEVE_TIMEOUT = -3;
  static const int SEND_TIMEOUT = -4;
  static const int CACHE_ERROR = -5;
  static const int NO_INTERNET_CONNECTION = -6;
  static const int DEFAULT = -7;
}

// ----------------- ApiInternalStatus -----------------

class ApiInternalStatus {
  static const int SUCCESS = 200;
  static const int FAILURE = 400;
}
