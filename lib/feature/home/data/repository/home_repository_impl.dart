import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:Captain/core/constants/app_imports.dart';
import 'package:Captain/core/error/failures.dart';
import 'package:Captain/core/network/connection_checker.dart';
import 'package:Captain/feature/home/data/data_sources/remote/home_remote_data_source.dart';
import 'package:Captain/feature/home/domain/repository/home_repository.dart';

class HomeRepositoryImpl implements HomeRepository {
  final HomeRemoteDataSource homeRemoteDataSource;
  final ConnectionChecker connectionChecker;

  HomeRepositoryImpl({required this.connectionChecker, required this.homeRemoteDataSource});

  @override
  Future<Either<BaseFailure, Response>> getCurrentLocation({required Position position, required String googleKey}) async {
    try {
      if (!await (connectionChecker.isConnected)) {
        return Left(NetworkConnectionFailure(networkFailureMessage: AppString.noInternetConnection));
      }
      final response = await homeRemoteDataSource.getCurrentLocation(position: position, googleKey: googleKey);

      return Right(response);
    } on DioException catch (dioError) {
      return Left(ApiFailure(error: dioError, failureMessage: dioError.message ?? AppString.somethingWentWrong));
    } catch (e) {
      return Left(GeneralExceptionFailure(error: e, failureMessage: AppString.somethingWentWrong));
    }
  }
  @override
  Future<Either<BaseFailure, Response>> getMultipleRoutes({
    required LatLng pickUpPosition,
    required LatLng destinationPosition,
    required String googleKey,
  }) async {
    try {
      if (!await (connectionChecker.isConnected)) {
        return Left(NetworkConnectionFailure(networkFailureMessage: AppString.noInternetConnection));
      }
      final response = await homeRemoteDataSource.getMultipleRoutes(
        pickUpPosition: pickUpPosition,
        destinationPosition: destinationPosition,
        googleKey: googleKey,
      );

      return Right(response);
    } on DioException catch (dioError) {
      return Left(ApiFailure(error: dioError, failureMessage: dioError.message ?? AppString.somethingWentWrong));
    } catch (e) {
      return Left(GeneralExceptionFailure(error: e, failureMessage: AppString.somethingWentWrong));
    }
  }
}
