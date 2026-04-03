import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../utils/riverpod_framework.dart';
import 'api_constants.dart';
import 'dio_factory.dart';

part 'api_service.g.dart';

/// Dio instance provider
final dioProvider = FutureProvider<Dio>((ref) async {
  final Dio dio = await DioFactory.getDio();
  return dio;
});

/// Retrofit ApiService provider
final apiServiceProvider = FutureProvider<ApiService>((ref) async {
  final dio = await ref.watch(dioProvider.future);
  return ApiService(dio);
});

@RestApi(baseUrl: ApiConstants.apiBaseUrl)
abstract class ApiService {
  factory ApiService(Dio dio, {String baseUrl}) = _ApiService;
}
