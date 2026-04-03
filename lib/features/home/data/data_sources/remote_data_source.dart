import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:reckit_flutter_task/core/errors/exceptions.dart';
import 'package:reckit_flutter_task/core/network/response_data.dart';
import 'package:reckit_flutter_task/features/home/data/models/trip_model.dart';

abstract class HomeRemoteDataSource {
  Future<ResponseData<List<TripModel>>> getAllTrips();
}

class HomeRemoteDataSourceImpl extends HomeRemoteDataSource {
  HomeRemoteDataSourceImpl();

  @override
  Future<ResponseData<List<TripModel>>> getAllTrips() async {
    try {
      final jsonString = await rootBundle.loadString('assets/trips_mock.json');

      final Map<String, dynamic> decodedJson = json.decode(jsonString);
      final List<dynamic> tripsList = decodedJson['trips'];

      final trips = tripsList.map((e) => TripModel.fromJson(e)).toList();

      return ResponseData(
        data: trips,
        message: 'Data fetched successfully',
        status: true,
      );
    } catch (e) {
      throw ServerException();
    }
  }
}
