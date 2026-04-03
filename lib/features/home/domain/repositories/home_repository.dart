import 'package:reckit_flutter_task/core/network/api_result.dart';
import 'package:reckit_flutter_task/core/network/response_data.dart';
import 'package:reckit_flutter_task/features/home/domain/entities/trip_entity.dart';

abstract class HomeRepository {
  Future<ApiResult<ResponseData<List<TripEntity>>>> getAllTrips();
}
