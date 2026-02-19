import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final String message;

  const Failure(this.message);

  @override
  List<Object> get props => [message];
}

abstract interface class BaseFailure implements Exception {
  final Exception? exception;
  final String? failureMessage;

  BaseFailure({this.exception, this.failureMessage});
}

class ApiFailure extends BaseFailure {
  DioException? error;

  ApiFailure({this.error, required super.failureMessage}) : super(exception: error);
}

class NetworkConnectionFailure extends BaseFailure {
  NetworkConnectionFailure({required String networkFailureMessage}) : super(failureMessage: networkFailureMessage);
}

class GeneralExceptionFailure extends BaseFailure {
  GeneralExceptionFailure({required dynamic error, String? failureMessage});
}
