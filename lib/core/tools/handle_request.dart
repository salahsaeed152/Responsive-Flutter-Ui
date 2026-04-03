import 'package:flutter/foundation.dart';
import 'package:reckit_flutter_task/core/config/logs.dart';
import 'package:reckit_flutter_task/core/errors/error_handler.dart';
import 'package:reckit_flutter_task/core/network/api_result.dart';

Future<ApiResult<T>> handelApiRequest<T>({
  required Future<T> Function() onRequest,
}) async {
  try {
    final response = await onRequest.call();
    return ApiResult.success(response);
  } catch (error) {
    if (kDebugMode) {
      logPrint(error.toString());
    }
    return ApiResult.failure(ErrorHandler.handle(error));
  }
}
