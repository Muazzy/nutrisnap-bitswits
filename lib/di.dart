import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:getx_clean_architecture/core/api/api_helper.dart';
import 'package:getx_clean_architecture/core/storage/local_storage_helper.dart';
import 'package:getx_clean_architecture/core/theme/text_styling.dart';
import 'package:getx_clean_architecture/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:getx_clean_architecture/features/auth/domain/repositories/auth_repository.dart';
import 'package:getx_clean_architecture/features/auth/domain/usecases/login_usecase.dart';
import 'package:getx_clean_architecture/features/auth/presentation/controllers/auth_controller.dart';
import 'package:getx_clean_architecture/features/home/data/repositories/home_repository_impl.dart';
import 'package:getx_clean_architecture/features/home/domain/repositories/home_repository.dart';
import 'package:getx_clean_architecture/features/home/domain/usecases/get_home_data_usecase.dart';
import 'package:getx_clean_architecture/features/home/presentation/controllers/home_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

final getIt = GetIt.instance;

Future<void> initDependency() async {
  // Initialize SharedPreferences first (synchronously register the instance)
  final sharedPreferences = await SharedPreferences.getInstance();
  getIt.registerLazySingleton<SharedPreferences>(() => sharedPreferences);

  // LocalStorageHelper (depends on SharedPreferences)
  getIt.registerLazySingleton<LocalStorageHelper>(
    () => LocalStorageHelper(getIt<SharedPreferences>()),
  );

  // ApiHelper and Dio
  getIt.registerLazySingleton<Dio>(() => Dio());
  getIt.registerLazySingleton<ApiHelper>(() => ApiHelper(getIt<Dio>()));

  // Auth Dependencies
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(helper: getIt<ApiHelper>()),
  );

  getIt.registerLazySingleton<LoginUseCase>(
    () => LoginUseCase(getIt<AuthRepository>()),
  );

  getIt.registerFactory<AuthController>(
    () => AuthController(loginUseCase: getIt<LoginUseCase>()),
  );

  // Home Dependencies
  getIt.registerLazySingleton<HomeRepository>(
    () => HomeRepositoryImpl(helper: getIt<ApiHelper>()),
  );

  getIt.registerLazySingleton<GetHomeDataUseCase>(
    () => GetHomeDataUseCase(getIt<HomeRepository>()),
  );

  getIt.registerFactory<HomeController>(
    () => HomeController(getHomeDataUseCase: getIt<GetHomeDataUseCase>()),
  );

  // TextStyle
  getIt.registerLazySingleton(
    () => TextStyleCustom(),
  );
}
