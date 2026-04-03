import 'dart:io';

import 'package:dio/dio.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:reckit_flutter_task/core/errors/exceptions.dart';

import '../config/logs.dart';

class ErrorHandler implements Exception {
  late ServerException failure;

  ErrorHandler.handle(dynamic error) {
    if (error is DioException) {
      logPrint('error is DioException');

      failure = _handelDioError(error);
    } else if (error is SocketException) {
      logPrint('error is SocketException');

      failure = DataSource.noInternetConnection.getApiErrorModel();
    } else if (error is FirebaseException) {
      logPrint('error is FirebaseException');

      failure = ServerException(
        message: error.message ?? DataSource.defaultError.name,
      );
    } else if (error is Response) {
      logPrint('error is Response');
      if (error.statusCode != null) {
        ErrorHandler.fromStatusCode(error.statusCode!);
      } else {
        failure = DataSource.defaultError.getApiErrorModel();
      }
    } else {
      failure = DataSource.defaultError.getApiErrorModel();
    }
  }

  ErrorHandler.fromStatusCode(int statusCode) {
    if (statusCode >= 500 && statusCode < 599) {
      failure = DataSource.internalServerError.getApiErrorModel();
    } else if (statusCode == 400) {
      failure = DataSource.badRequest.getApiErrorModel();
    } else if (statusCode == 404) {
      failure = DataSource.notFound.getApiErrorModel();
    } else if (statusCode == 403) {
      failure = DataSource.forbidden.getApiErrorModel();
    } else if (statusCode == 401) {
      failure = DataSource.authorized.getApiErrorModel();
    } else if (statusCode == 409) {
      failure = DataSource.conflict.getApiErrorModel();
    } else if (statusCode == 408) {
      failure = DataSource.connectTimeout.getApiErrorModel();
    } else if (statusCode == 422) {
      failure = DataSource.unprocessableContent.getApiErrorModel();
    } else {
      failure = DataSource.defaultError.getApiErrorModel();
    }
  }
}

ServerException _handelDioError(DioException dioError) {
  switch (dioError.type) {
    case DioExceptionType.sendTimeout:
      return DataSource.sendTimeout.getApiErrorModel();
    case DioExceptionType.receiveTimeout:
      return DataSource.receiveTimeout.getApiErrorModel();
    case DioExceptionType.unknown:
      logPrint('dioError: $dioError');

      if (dioError.response != null &&
          dioError.response!.statusCode != null &&
          dioError.response!.statusMessage != null) {
        return ServerException(
          message:
              dioError.response!.statusMessage ??
              ResponsesMessages.defaultError,
          code: dioError.response!.statusCode ?? ResponsesCode.defaultError,
        );
      } else {
        return DataSource.defaultError.getApiErrorModel();
      }
    case DioExceptionType.cancel:
      if (dioError.response != null &&
          dioError.response!.statusCode != null &&
          dioError.response!.statusMessage != null) {
        return ServerException(
          message:
              dioError.response!.statusMessage ??
              ResponsesMessages.defaultError,
          code: dioError.response!.statusCode ?? ResponsesCode.defaultError,
        );
      } else {
        return DataSource.defaultError.getApiErrorModel();
      }
    case DioExceptionType.connectionTimeout:
      return DataSource.connectTimeout.getApiErrorModel();
    case DioExceptionType.badCertificate:
      if (dioError.response != null &&
          dioError.response!.statusCode != null &&
          dioError.response!.statusMessage != null) {
        return ServerException(
          message:
              dioError.response!.statusMessage ??
              ResponsesMessages.defaultError,
          code: dioError.response!.statusCode ?? ResponsesCode.defaultError,
        );
      } else {
        return DataSource.defaultError.getApiErrorModel();
      }

    case DioExceptionType.badResponse:
      if (dioError.response != null) {
        final data = dioError.response!.data;
        String message = '';

        if (data != null && data is Map) {
          message = data['message'] ?? data['msg'];
        } else {
          message =
              dioError.response!.statusMessage ??
              ResponsesMessages.defaultError;
        }

        return ServerException(
          message: message,
          code: dioError.response!.statusCode ?? ResponsesCode.defaultError,
        );
      }
      if (dioError.response!.statusCode != null &&
          dioError.response!.statusMessage != null) {
        return ServerException(
          message:
              dioError.response!.statusMessage ??
              ResponsesMessages.defaultError,
          code: dioError.response!.statusCode ?? ResponsesCode.defaultError,
        );
      } else {
        return DataSource.defaultError.getApiErrorModel();
      }

    case DioExceptionType.connectionError:
      if (dioError.response != null &&
          dioError.response!.statusCode != null &&
          dioError.response!.statusMessage != null) {
        return ServerException(
          message:
              dioError.response!.statusMessage ??
              ResponsesMessages.defaultError,
          code: dioError.response!.statusCode ?? ResponsesCode.defaultError,
        );
      } else {
        return DataSource.defaultError.getApiErrorModel();
      }
  }
}

enum DataSource {
  success,
  successNoContent,
  badRequest,
  forbidden,
  authorized,
  notFound,
  internalServerError,
  connectTimeout,
  conflict,
  unprocessableContent,
  receiveTimeout,
  sendTimeout,
  cacheError,
  noInternetConnection,
  defaultError,
}

abstract class ResponsesCode {
  static const int success = 200; // success with data
  static const int successCreated = 201; // success created
  static const int successNoContent = 204; // success no content
  static const int badRequest = 400; // failure, API rejected request
  static const int authorized = 401; // failure, user is not authorized
  static const int forbidden = 403; // failure, API rejected request
  static const int methodNotAllowed = 405; // failure, API rejected request
  static const int notFound = 404; // failure, not found
  static const int unauthorized = 404; // failure, not found
  static const int conflict = 409; // failure, conflict
  static const int requestTimeout = 408; // failure, requestTimeout
  static const int unprocessableContent = 422; // failure, requestTimeout
  static const int internalServerError = 500; // failure, crash in server side
  static const int badGateway = 502; // failure, crash in server side

  // local status code
  static const int connectTimeout = -1;
  static const int receiveTimeout = -3;
  static const int sendTimeout = -4;
  static const int cacheError = -5;
  static const int noInternetConnection = -6;
  static const int defaultError = 1;
}

abstract class ResponsesMessages {
  static const String success = 'Success';
  static const String successNoContent = 'success with not content';
  static const String badRequest = 'Bad Request. try again later';
  static const String authorized = 'User Unauthorized, try again later';
  static const String forbidden = 'Forbidden Request. try again later';
  static const String internalServerError =
      'some thing went wrong, try again later';
  static const String notFound = 'url not found, try again later';
  static const String conflict = 'conflict found, try again later';
  static const String unprocessableContent =
      'unprocessable content, try again later';

  // local status code
  static const String connectTimeout = 'time out, try again later';
  static const String receiveTimeout = 'time out, try again later';
  static const String sendTimeout = 'time out, try again later';
  static const String cacheError = 'cache error, try again later';
  static const String noInternetConnection =
      'Please check your internet connection';
  static const String defaultError = 'Something went wrong, try again later';
}

extension DataSourceExtension on DataSource {
  ServerException getApiErrorModel() {
    switch (this) {
      case DataSource.success:
        return ServerException(
          message: ResponsesMessages.success,
          code: ResponsesCode.success,
        );
      case DataSource.successNoContent:
        return ServerException(
          message: ResponsesMessages.successNoContent,
          code: ResponsesCode.successNoContent,
        );
      case DataSource.badRequest:
        return ServerException(
          message: ResponsesMessages.badRequest,
          code: ResponsesCode.badRequest,
        );
      case DataSource.forbidden:
        return ServerException(
          message: ResponsesMessages.forbidden,
          code: ResponsesCode.forbidden,
        );
      case DataSource.authorized:
        return ServerException(
          message: ResponsesMessages.authorized,
          code: ResponsesCode.authorized,
        );
      case DataSource.notFound:
        return ServerException(
          message: ResponsesMessages.notFound,
          code: ResponsesCode.notFound,
        );
      case DataSource.internalServerError:
        return ServerException(
          message: ResponsesMessages.internalServerError,
          code: ResponsesCode.internalServerError,
        );
      case DataSource.connectTimeout:
        return ServerException(
          message: ResponsesMessages.connectTimeout,
          code: ResponsesCode.connectTimeout,
        );
      case DataSource.conflict:
        return ServerException(
          message: ResponsesMessages.conflict,
          code: ResponsesCode.conflict,
        );
      case DataSource.unprocessableContent:
        return ServerException(
          message: ResponsesMessages.unprocessableContent,
          code: ResponsesCode.unprocessableContent,
        );
      case DataSource.receiveTimeout:
        return ServerException(
          message: ResponsesMessages.receiveTimeout,
          code: ResponsesCode.receiveTimeout,
        );
      case DataSource.sendTimeout:
        return ServerException(
          message: ResponsesMessages.sendTimeout,
          code: ResponsesCode.sendTimeout,
        );
      case DataSource.cacheError:
        return ServerException(
          message: ResponsesMessages.cacheError,
          code: ResponsesCode.cacheError,
        );
      case DataSource.noInternetConnection:
        return ServerException(
          message: ResponsesMessages.noInternetConnection,
          code: ResponsesCode.noInternetConnection,
        );
      case DataSource.defaultError:
        return ServerException(
          message: ResponsesMessages.defaultError,
          code: ResponsesCode.defaultError,
        );
    }
  }
}
