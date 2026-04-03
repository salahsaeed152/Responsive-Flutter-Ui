import 'package:reckit_flutter_task/core/network/api_result.dart';
import 'package:reckit_flutter_task/features/home/domain/entities/trip_entity.dart';
import 'package:reckit_flutter_task/features/home/domain/repositories/home_repository.dart';

import '../../../../core/network/response_data.dart';
import '../../../../core/utils/riverpod_framework.dart';
import '../../data/data_sources/remote_data_source.dart';
import '../../data/repos/home_repository_impl.dart';

/// Data source provider
final homeRemoteDataSourceProvider = Provider<HomeRemoteDataSource>((ref) {
  return HomeRemoteDataSourceImpl();
});

/// Repository provider
final homeRepositoryProvider = Provider<HomeRepository>((ref) {
  return HomeRepositoryImpl(
    homeRemoteDataSource: ref.read(homeRemoteDataSourceProvider),
  );
});

/// Use case provider
final getAllTripsUseCaseProvider = Provider<GetAllTripsUseCase>((ref) {
  return GetAllTripsUseCase(ref.read(homeRepositoryProvider));
});

class GetAllTripsUseCase {
  final HomeRepository homeRepository;

  GetAllTripsUseCase(this.homeRepository);

  Future<ApiResult<ResponseData<List<TripEntity>>>> execute() {
    return homeRepository.getAllTrips();
  }
}
