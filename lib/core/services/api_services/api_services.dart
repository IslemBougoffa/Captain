import 'dart:async';

import 'package:dio/dio.dart';

class ApiServices {
  final Dio dio;

  ApiServices({required this.dio});

  Future<Response> get({
    required String endPoint,
    Map<String, dynamic>? query,
    Map<String, dynamic>? headers,
    bool useAuthentication = true,
    Object? data,
    bool isAdmin = false,
  }) async {
    query?.removeWhere((key, value) => value == null || value == '' || value == "");

    return dio.get(endPoint, queryParameters: query, data: data);
  }
}
