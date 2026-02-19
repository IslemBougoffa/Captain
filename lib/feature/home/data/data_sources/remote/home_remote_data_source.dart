import 'package:dio/dio.dart';
import 'package:Captain/core/constants/api_endpoints.dart';
import 'package:Captain/core/constants/app_imports.dart';
import 'package:Captain/core/error/failures.dart';
import 'package:Captain/core/services/api_services/api_services.dart';

abstract interface class HomeRemoteDataSource {
  Future<Response> getCurrentLocation({required Position position, required String googleKey});

  Future<Response> getMultipleRoutes({required LatLng pickUpPosition, required LatLng destinationPosition, required String googleKey});
}

class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  final ApiServices apiServices;

  HomeRemoteDataSourceImpl({required this.apiServices});

  @override
  Future<Response> getCurrentLocation({required Position position, required String googleKey}) async {
    try {
      var reqData = {"latlng": '${position.latitude},${position.longitude}', "key": googleKey};
      final response = await apiServices.get(endPoint: ApiEndpoints.googleApi, query: reqData);
      if (response.data != null) {
        if (response.statusCode == 200) {
          return response;
        }
      }

      throw ApiFailure(failureMessage: AppString.somethingWentWrong);
    } on DioException {
      rethrow;
    } catch (e) {
      rethrow;
    }
  }


  @override
  Future<Response> getMultipleRoutes({required LatLng pickUpPosition, required LatLng destinationPosition, required String googleKey}) async {
    try {
      final query = {
        'origin': '${pickUpPosition.latitude},${pickUpPosition.longitude}',
        'destination': '${destinationPosition.latitude},${destinationPosition.longitude}',
        'alternatives': 'true',
        'mode': 'driving',
        'key': googleKey,
      };
      final response = await apiServices.get(endPoint: ApiEndpoints.googleDirectionApi, query: query);

      if (response.data != null) {
        if (response.statusCode == 200) {
          return response;
        }
      }
      throw ApiFailure(failureMessage: AppString.somethingWentWrong);
    } on DioException {
      rethrow;
    } catch (e) {
      rethrow;
    }
  }
}
