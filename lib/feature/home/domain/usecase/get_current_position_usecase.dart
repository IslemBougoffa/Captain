import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:Captain/core/error/failures.dart';
import 'package:Captain/core/usecases/usecase.dart';
import 'package:Captain/feature/home/domain/repository/home_repository.dart';

import '../../../../core/constants/app_imports.dart';

class GetCurrentLocationUseCase implements UseCase<Response, GetCurrentLocationParams> {
  final HomeRepository homeRepository;

  GetCurrentLocationUseCase({required this.homeRepository});

  @override
  Future<Either<BaseFailure, Response>> call({required GetCurrentLocationParams params}) async {
    return await homeRepository.getCurrentLocation(position: params.positioned, googleKey: params.googleKey);
  }
}

class GetCurrentLocationParams extends Equatable {
  final Position positioned;
  final String googleKey;

  const GetCurrentLocationParams({required this.positioned, required this.googleKey});

  @override
  List<Object?> get props => [positioned, googleKey];
}
