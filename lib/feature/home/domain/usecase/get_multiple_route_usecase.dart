import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:Captain/core/error/failures.dart';
import 'package:Captain/core/usecases/usecase.dart';
import 'package:Captain/feature/home/domain/repository/home_repository.dart';

class GetMultipleRouteUsecase implements UseCase<Response, GetMultipleRouteParams> {
  final HomeRepository homeRepository;

  GetMultipleRouteUsecase({required this.homeRepository});

  @override
  Future<Either<BaseFailure, Response>> call({required params}) {
    return homeRepository.getMultipleRoutes(
      pickUpPosition: params.pickUpPosition,
      destinationPosition: params.destinationPosition,
      googleKey: params.googleKey,
    );
  }
}

class GetMultipleRouteParams extends Equatable {
  final LatLng pickUpPosition;
  final LatLng destinationPosition;
  final String googleKey;

  const GetMultipleRouteParams({required this.pickUpPosition, required this.destinationPosition, required this.googleKey});

  @override
  // TODO: implement props
  List<Object?> get props => [pickUpPosition, destinationPosition, googleKey];
}
