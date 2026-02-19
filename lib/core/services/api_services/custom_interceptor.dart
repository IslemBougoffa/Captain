import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:logger/logger.dart';
import 'package:Captain/core/constants/app_string.dart';


import 'dio_exception.dart';

class CustomInterceptor extends Interceptor {

  CustomInterceptor();

  static late String errorMessage;

  Logger logger = Logger();

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    String myErrorMsg = "";

    if (err.error is SocketException) {
      myErrorMsg = AppString.noInternetConnection;
    } else {
      myErrorMsg = await MyDioException.myDioError(err);
    }

    DioException myErr = err.copyWith(message: myErrorMsg, response: err.response);

    logger.e("API_Error => ${myErr.response?.statusCode}  ${myErr.requestOptions.uri.toString()}", error: myErr);
    logger.e("API_Error_response => ${myErr.response}");

    if (myErr.response?.statusCode == 401) {
      try {
        // storageService.clearStorage();
        // await getIt<GoogleSignIn>().signOut();
        // rootNavigatorKey.currentContext!.goNamed(Routes.loginScreen.name);
      } catch (e) {
        // Failed to refresh token
        return super.onError(myErr, handler);
      }
    }

    return super.onError(myErr, handler);
  }

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final requestPath = options.baseUrl;
    final path = options.path;
    if (options.data is! FormData) {
      logger.i("${options.method} onRequest => $requestPath$path  \nRequest Body=> ${jsonEncode(options.data)}");
    }
    return super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    logger.i('URL: ${jsonEncode(response.data)}, onResponse: ${response.statusCode}, Data: ${jsonEncode(response.data)}');

    return super.onResponse(response, handler);
  }
}
