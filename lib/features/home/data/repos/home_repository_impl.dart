import 'dart:io';

import 'package:reckit_flutter_task/core/errors/error_handler.dart';
import 'package:reckit_flutter_task/core/network/api_result.dart';
import 'package:reckit_flutter_task/core/network/response_data.dart';
import 'package:reckit_flutter_task/features/home/data/data_sources/remote_data_source.dart';
import 'package:reckit_flutter_task/features/home/domain/entities/trip_entity.dart';
import 'package:reckit_flutter_task/features/home/domain/repositories/home_repository.dart';

import '../../../../core/infrastructure/error/app_exception.dart';

class HomeRepositoryImpl extends HomeRepository {
  final HomeRemoteDataSource homeRemoteDataSource;

  HomeRepositoryImpl({required this.homeRemoteDataSource});

  @override
  Future<ApiResult<ResponseData<List<TripEntity>>>> getAllTrips() async {
    try {
      final result = await homeRemoteDataSource.getAllTrips();

      final entities = result.data
          ?.map((tripModel) => tripModel.toEntity())
          .toList();

      return ApiResult.success(
        ResponseData<List<TripEntity>>(
          data: entities,
          message: result.message,
          status: result.status,
        ),
      );
    } on ServerException {
      return ApiResult.failure(ErrorHandler.handle('An error has occurred'));
    } on SocketException {
      return ApiResult.failure(
        ErrorHandler.handle('Failed to connect to the network'),
      );
    }
  }
}
