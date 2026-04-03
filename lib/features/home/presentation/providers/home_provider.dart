import 'package:reckit_flutter_task/core/network/api_result.dart';
import 'package:reckit_flutter_task/core/network/response_data.dart';
import 'package:reckit_flutter_task/core/utils/fp_framework.dart';
import 'package:reckit_flutter_task/core/utils/riverpod_framework.dart';
import 'package:reckit_flutter_task/features/home/domain/entities/trip_entity.dart';
import 'package:reckit_flutter_task/features/home/domain/use_cases/get_home_data.dart';

part 'home_provider.g.dart';

@riverpod
class HomeProvider extends _$HomeProvider {
  @override
  FutureOr<Option<ResponseData<List<TripEntity>>>> build() => const None();

  Future<void> getAllTrips() async {
    state = const AsyncLoading();

    final getAllTripsUseCase = ref.read(getAllTripsUseCaseProvider);

    state = await AsyncValue.guard(() async {
      await Future.delayed(const Duration(seconds: 1));
      final result = await getAllTripsUseCase.execute();

      return switch (result) {
        Success(data: final response) => Some(response),
        Failure(errorHandler: final error) => throw error,
      };
    });
  }
}
