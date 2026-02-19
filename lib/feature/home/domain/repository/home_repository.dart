import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:Captain/core/error/failures.dart';

abstract interface class HomeRepository {
  Future<Either<BaseFailure, Response>> getCurrentLocation({required Position position, required String googleKey});

  Future<Either<BaseFailure, Response>> getMultipleRoutes({
    required LatLng pickUpPosition,
    required LatLng destinationPosition,
    required String googleKey,
  });
}
