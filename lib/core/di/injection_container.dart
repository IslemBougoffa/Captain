import 'package:connectivity_plus/connectivity_plus.dart' show Connectivity;
import 'package:dio/dio.dart' show Dio, BaseOptions, ResponseType;
import 'package:get_it/get_it.dart';
import 'package:Captain/core/constants/api_endpoints.dart';
import 'package:Captain/core/network/connection_checker.dart';
import 'package:Captain/core/services/api_services/api_services.dart';
import 'package:Captain/core/services/api_services/custom_interceptor.dart';
import 'package:Captain/core/services/permission_service/permission_service.dart' show PermissionService;
import 'package:Captain/feature/bottomnavigationbar/presentation/provider/bottombar_provider.dart';
import 'package:Captain/feature/chat/presentation/provider/chat_provider.dart';
import 'package:Captain/feature/home/data/data_sources/remote/home_remote_data_source.dart';
import 'package:Captain/feature/home/data/repository/home_repository_impl.dart';
import 'package:Captain/feature/home/domain/repository/home_repository.dart';
import 'package:Captain/feature/home/domain/usecase/get_current_position_usecase.dart';
import 'package:Captain/feature/home/domain/usecase/get_multiple_route_usecase.dart';
import 'package:Captain/feature/home/presentation/provider/home_provider.dart' show HomeProvider;
import 'package:Captain/feature/offers/presentation/provider/offers_provider.dart';
import 'package:Captain/feature/profile/presentation/provider/profile_provider.dart';
import 'package:Captain/feature/ride/presentation/provider/book_ride_provider.dart';
import 'package:Captain/feature/auth/presentation/provider/auth_provider.dart';

final getIt = GetIt.instance;

Future<void> init() async {
  // External dependencies
  _thirdPartyDependencyInjection();
  _servicesDependencyInjection();

  _authInjection();
  _bottomBarInjection();
  _profileInjection();
  _promosInjection();
  _homeInjection();
  _chatInjection();
  _rideInjection();
}

///3rd party
Future<void> _thirdPartyDependencyInjection() async {
  getIt.registerLazySingleton<Connectivity>(() => Connectivity());
  //
  getIt.registerLazySingleton<ConnectionChecker>(() => ConnectionCheckerImpl(connectivity: getIt<Connectivity>()));

  /// Register the Dio class with GetIt
  Dio dio = Dio(
    BaseOptions(
      baseUrl: ApiEndpoints.baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      responseType: ResponseType.json,
    ),
  )..interceptors.addAll([CustomInterceptor()]);
  getIt.registerLazySingleton<Dio>(() => dio);
}

///  Services

void _servicesDependencyInjection() {
  ///API Service
  getIt.registerLazySingleton(() => ApiServices(dio: getIt<Dio>()));

  ///permission service
  getIt.registerLazySingleton<PermissionService>(() => PermissionService());
}

void _authInjection() {
  getIt.registerLazySingleton(() => AuthenticationProvider());
}

void _profileInjection() {
  getIt.registerLazySingleton(() => ProfileProvider());
}

void _promosInjection() {
  getIt.registerLazySingleton(() => OffersProvider());
}

void _bottomBarInjection() {
  getIt.registerLazySingleton(() => BottomBarProvider());
}

void _homeInjection() {
  ///Data-Sources

  getIt.registerLazySingleton<HomeRemoteDataSource>(() => HomeRemoteDataSourceImpl(apiServices: getIt<ApiServices>()));

  ///Repositories
  getIt.registerLazySingleton<HomeRepository>(
    () => HomeRepositoryImpl(homeRemoteDataSource: getIt<HomeRemoteDataSource>(), connectionChecker: getIt<ConnectionChecker>()),
  );

  ///UseCases
  getIt.registerLazySingleton(() => GetCurrentLocationUseCase(homeRepository: getIt<HomeRepository>()));
  getIt.registerLazySingleton(() => GetMultipleRouteUsecase(homeRepository: getIt<HomeRepository>()));

  ///provider
  getIt.registerLazySingleton(
    () => HomeProvider(getCurrentLocationUsecase: getIt<GetCurrentLocationUseCase>(), getMultipleRouteUsecase: getIt<GetMultipleRouteUsecase>()),
  );
}

void _chatInjection() {
  getIt.registerLazySingleton(() => ChatProvider());
}

void _rideInjection() {
  getIt.registerLazySingleton(() => BookRideProvider());
}
