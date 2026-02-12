import 'package:flutter/material.dart';

class ApiConstants {
  static const String APPLICATION_JSON = "application/json";
  static const String CONTENT_TYPE = "content-type";
  static const String ACCEPT = "accept";
  static const String AUTHORIZATION = "authorization";
  static const String DEFAULT_LANGUAGE = "en";
  static const String TOKEN = "token";

  //url
  static const String BASE_URL = "https://api.gold-api.com/price/";
  static const String goldURL = "XAU";
  static const String silverURL = "XAG";

  static const String success = "success";
  static const String badRequestError = "bad request. try again later";
  static const String noContent = "success with not content";
  static const String forbiddenError = "forbidden request. try again later";
  static const String unauthorizedError = "user unauthorized; try again later";
  static const String notFoundError = "url not found; try again later";
  static const String conflictError = "conflict found; try again later";
  static const String internalServerError =
      "some thing went wrong; try again later";
  static const String unknownError = "some thing went wrong; try again later";
  static const String timeoutError = "time out; try again late";
  static const String defaultError = "some thing went wrong; try again later";
  static const String cacheError = "cache error; try again later";
  static const String noInternetError = "Please check your internet connection";
  static const String error = "Error";
}

class ResponseMessage {
  static String SUCCESS(BuildContext context) =>
      ApiConstants.success; // success with data
  static String NO_CONTENT(BuildContext context) =>
      ApiConstants.success; // success with no data (no content)
  static String BAD_REQUEST(BuildContext context) =>
      ApiConstants.badRequestError; // failure, API rejected request
  static String UNAUTORISED(BuildContext context) =>
      ApiConstants.unauthorizedError; // failure, user is not authorised
  static String FORBIDDEN(BuildContext context) =>
      ApiConstants.forbiddenError; //  failure, API rejected request
  static String INTERNAL_SERVER_ERROR(BuildContext context) =>
      ApiConstants.internalServerError; // failure, crash in server side
  static String NOT_FOUND(BuildContext context) =>
      ApiConstants.notFoundError; // failure, crash in server side

  // local status code
  static String CONNECT_TIMEOUT(BuildContext context) =>
      ApiConstants.timeoutError;

  static String CANCEL(BuildContext context) => ApiConstants.defaultError;

  static String RECIEVE_TIMEOUT(BuildContext context) =>
      ApiConstants.timeoutError;

  static String SEND_TIMEOUT(BuildContext context) => ApiConstants.timeoutError;

  static String CACHE_ERROR(BuildContext context) => ApiConstants.cacheError;

  static String NO_INTERNET_CONNECTION(BuildContext context) =>
      ApiConstants.noInternetError;

  static String DEFAULT(BuildContext context) => ApiConstants.defaultError;
}
