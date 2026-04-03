import 'dart:async';

import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:reckit_flutter_task/core/config/logs.dart';
import 'package:reckit_flutter_task/core/routes/routes.dart';
import 'package:reckit_flutter_task/core/storage/storage_service.dart';
import 'package:synchronized/synchronized.dart';

import 'api_constants.dart';

const _apiDurationTimeout = 60;
const _languageHeader = 'Accept-Language';
const _authorizationHeader = 'Authorization';

class DioFactory {
  DioFactory._();

  static Dio? dio;

  static late final StorageService _storageService;

  static Future<Dio> getDio({
    String? baseUrl,
    StorageService? storageService,
  }) async {
    _storageService =
        storageService ??
        StorageService(); // Assuming StorageService is defined elsewhere
    const Duration timeOut = Duration(seconds: _apiDurationTimeout);

    if (dio == null) {
      dio = Dio();
      dio!
        ..options.connectTimeout = timeOut
        ..options.receiveTimeout = timeOut
        ..options.baseUrl = baseUrl ?? ApiConstants.apiBaseUrl;
      addDioInterceptor(storageService: _storageService);
      return dio!;
    } else {
      return dio!;
    }
  }

  static void addDioInterceptor({required StorageService storageService}) {
    // This interceptor can be used to set headers, handle responses, etc.
    dio?.interceptors.add(ApiServiceInterceptor(storageService));

    // PrettyDioLogger is used for logging requests and responses
    dio?.interceptors.add(
      PrettyDioLogger(
        requestBody: true,
        requestHeader: true,
        responseHeader: true,
      ),
    );
  }

  static Future<void> setToken() async {
    final token = await _storageService.getAccessToken();
    if (token == null) {
      return;
    }
    dio!.options.headers[_authorizationHeader] = 'Bearer $token';
    logPrint('Bearer Token Added ', name: 'Header Added');
  }

  static void removeToken() {
    dio!.options.headers.remove(_authorizationHeader);
    logPrint('Bearer Token Removed', name: 'Header Removed');
  }
}

class ApiServiceInterceptor extends QueuedInterceptorsWrapper {
  final StorageService storageService;

  ApiServiceInterceptor(this.storageService);

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // Set the content-type
    options.headers['Content-Type'] = 'application/json';
    options.headers['Accept'] = 'application/json';

    // Set the language
    final String? yourLanguage = await storageService.getLanguageCode();
    if (yourLanguage != null) {
      options.headers[_languageHeader] = yourLanguage;
    }

    // Set the authorization token
    final String? yourAuthToken = await storageService.getAccessToken();
    if (yourAuthToken != null) {
      options.headers[_authorizationHeader] = 'Bearer $yourAuthToken';
    }
    return handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    // Handle responses
    return handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    logPrint('onError: ${err.response?.statusCode}');

    if (err.response?.statusCode == 401) {
      logPrint('Hello from unauthorized user');

      if (rootNavigatorKey.currentContext != null) {
        await Future.wait([
          // storageService.clearUserData(),
          storageService.clearTokens(),
          storageService.clearIsLoggedIn(),
        ]);

        // rootNavigatorKey.currentContext!.go(WelcomeScreen.path);
      }
    }

    // Handle errors
    return handler.next(err);
  }
}

class TokenRefreshInterceptor extends QueuedInterceptorsWrapper {
  final Dio dio;
  final Lock _lock = Lock();
  final StorageService storageService;
  String? _accessToken;
  String? _refreshToken;

  TokenRefreshInterceptor(this.dio, this.storageService);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // Add the current access token to the request
    if (_accessToken != null) {
      options.headers[_authorizationHeader] = 'Bearer $_accessToken';
    }
    return handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401) {
      // Token has expired, refresh it
      try {
        await _lock.synchronized(() async {
          if (err.requestOptions.headers[_authorizationHeader] !=
              'Bearer $_accessToken') {
            // Token has already been refreshed by another request
            return handler.resolve(
              await dio.fetch(
                err.requestOptions
                  ..headers[_authorizationHeader] = 'Bearer $_accessToken',
              ),
            );
          }

          // Perform token refresh
          final newTokens = await refreshToken();
          _accessToken = newTokens['access_token'];
          _refreshToken = newTokens['refresh_token'];

          if (_accessToken != null || _refreshToken != null) {
            // await storageService.saveAccessToken(_accessToken!);
            // await storageService.saveRefreshToken(_refreshToken!);
          }

          // Retry the original request with the new token
          err.requestOptions.headers[_authorizationHeader] =
              'Bearer $_accessToken';
          return handler.resolve(await dio.fetch(err.requestOptions));
        });
      } catch (e) {
        // If refresh fails, propagate the error
        return handler.next(err);
      }
    }
    return handler.next(err);
  }

  Completer<Map<String, dynamic>>? _refreshTokenCompleter;

  Future<Map<String, dynamic>> refreshToken() async {
    if (_refreshTokenCompleter != null) return _refreshTokenCompleter!.future;

    final completer = _refreshTokenCompleter = Completer();

    try {
      final tokenResponse = await _getRefreshToken();
      completer.complete(tokenResponse);
      return tokenResponse;
    } catch (ex, stacktrace) {
      completer.completeError(ex, stacktrace);
      rethrow;
    }
  }

  Future<Map<String, dynamic>> _getRefreshToken() async {
    // do actual refresh token logic here
    return {'access_token': 'access_token', 'refresh_token': 'refresh_token'};
  }
}
