import 'package:dio/dio.dart';
import 'package:Captain/core/constants/app_string.dart';

class MyDioException implements Exception {
  static late String errorMessage;

  static Future<String> myDioError(DioException dioError) async {
    switch (dioError.type) {
      case DioExceptionType.cancel:
        return errorMessage = 'Request to the server was cancelled.';

      case DioExceptionType.connectionTimeout:
        return errorMessage = 'Connection timed out.';

      case DioExceptionType.receiveTimeout:
        return errorMessage = 'Receiving timeout occurred.';

      case DioExceptionType.sendTimeout:
        return errorMessage = 'Request send timeout.';
      case DioExceptionType.connectionError:
        return errorMessage = AppString.noInternetConnection;

      case DioExceptionType.badResponse:
        return errorMessage = await _handleStatusCode(dioError);

      case DioExceptionType.unknown:
        return errorMessage = 'Unexpected error occurred.';

      default:
        return errorMessage = AppString.somethingWentWrong;
    }
  }

  static Future<String> _handleStatusCode(DioException dioError) async {
    /// Handle 401 (Unauthorized)
    if (dioError.response?.statusCode == 401) {
      // if (rootNavigatorKey.currentContext != null) {
      //   // rootNavigatorKey.currentContext!.goNamed(Routes.chooseYourProfile.name);
      // }
      return 'Session expired. Please login again.';
    }

    final responseData = dioError.response?.data;
    if (responseData != null && responseData is Map<String, dynamic>) {
      if (responseData.containsKey('message')) {
        return responseData['message'];
      } else {
        return _handleStatusCodeWise(dioError.response?.statusCode);
      }
    } else {
      /// Fallback to default messages based on status code
      return _handleStatusCodeWise(dioError.response?.statusCode);
    }
  }

  static String _handleStatusCodeWise(int? statusCode) {
    switch (statusCode) {
      case 400:
        return 'Bad request.';
      case 403:
        return 'Invalid Credentials.';
      case 404:
        return 'The requested resource does not exist.';
      case 405:
        return 'Method not allowed. Please check the Allow header for the allowed HTTP methods.';
      case 415:
        return 'Unsupported media type. The requested content type or version number is invalid.';
      case 422:
        return 'Data validation failed.';
      case 429:
        return 'Too many requests.';
      // case 500:
      //   return 'Internal server error.';
      case 500:
        return 'Something went wrong.';
      default:
        return AppString.somethingWentWrong;
    }
  }

  @override
  String toString() => errorMessage;
}
