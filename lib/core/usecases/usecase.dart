import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../error/failures.dart';

abstract class UseCaseS<type, Params> {
  Future<Either<Failure, Type>> call(Params params);
}

class NoParams extends Equatable {
  @override
  List<Object> get props => [];
}

abstract interface class UseCase<SuccessType, Params> {
  Future<Either<BaseFailure, SuccessType>> call({required Params params});
}
