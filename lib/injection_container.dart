import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:talas_jarnama/features/auth/data/datasource/auth_local_datasource.dart';
import 'package:talas_jarnama/features/auth/data/datasource/auth_remote_datasource.dart';
import 'package:talas_jarnama/features/auth/data/datasource/send_code_remote_datasource.dart';
import 'package:talas_jarnama/features/auth/data/datasource/verify_code_remote_datasource.dart';
import 'package:talas_jarnama/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:talas_jarnama/features/auth/domain/repositories/auth_repository.dart';
import 'package:talas_jarnama/features/auth/domain/usecases/register_usecase.dart';
import 'package:talas_jarnama/features/auth/domain/usecases/send_code_usecase.dart';
import 'package:talas_jarnama/features/auth/domain/usecases/verify_code_usecase.dart';
import 'package:talas_jarnama/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:talas_jarnama/features/onboarding/data/datasources/onboarding_local_datasource.dart';
import 'package:talas_jarnama/features/onboarding/data/datasources/onboarding_local_datasource_impl.dart';
import 'package:talas_jarnama/features/onboarding/data/repositories/onboarding_repository_impl.dart';
import 'package:talas_jarnama/features/onboarding/domain/repositories/onboarding_repository.dart';
import 'package:talas_jarnama/features/onboarding/domain/usecases/get_onboarding_status.dart';
import 'package:talas_jarnama/features/onboarding/domain/usecases/set_onboarding_complete.dart';
import 'package:talas_jarnama/features/onboarding/presentation/%D1%81ubit/onboarding_cubit.dart';
import 'package:talas_jarnama/features/profile/data/datasource/profile_remote_datasource.dart';
import 'package:talas_jarnama/features/profile/data/repository_impl/profile_remote_datasource_impl.dart';
import 'package:talas_jarnama/features/profile/data/repository_impl/profile_repositpry_impl.dart';
import 'package:talas_jarnama/features/profile/domain/repository/profile_repository.dart';
import 'package:talas_jarnama/features/profile/domain/usecases/get_profile_usecase.dart';
import 'package:talas_jarnama/features/profile/presentation/bloc/profile_cubit.dart';

final sl = GetIt.instance;

Future<void> init() async {
  sl.registerFactory(
    () =>
        OnboardingCubit(sl<GetOnboardingStatus>(), sl<SetOnboardingComplete>()),
  );

  sl.registerLazySingleton(() => GetOnboardingStatus(sl()));
  sl.registerLazySingleton(() => SetOnboardingComplete(sl()));

  sl.registerLazySingleton<OnboardingRepository>(
    () => OnboardingRepositoryImpl(sl()),
  );

  sl.registerLazySingleton<OnboardingLocalDataSource>(
    () => OnboardingLocalDataSourceImpl(),
  );

<<<<<<< HEAD
  // Remote Datasource
  sl.registerLazySingleton<ProfileRemoteDatasource>(
    () => ProfileRemoteDatasourceImpl(),
  );

  // Repository
  sl.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(sl<ProfileRemoteDatasource>()),
  );

  // UseCase
  sl.registerLazySingleton(() => GetProfileUseCase(sl<ProfileRepository>()));

  // Cubit
  sl.registerFactory(() => ProfileCubit(sl<GetProfileUseCase>()));
=======
  sl.registerLazySingleton<SendCodeRemoteDatasource>(
    () => SendCodeRemoteDatasource(dio: sl<Dio>()),
  );
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      // Атын AuthRepositoryImpl деп колдонуңуз
      sendCodeRemote: sl(),
      verifyCodeRemote: sl(),
      authRemote: sl(),
      local: sl(),
    ),
  );
  sl.registerLazySingleton(
    () => SendCodeUsecase(repository: sl<AuthRepository>()),
  );
  sl.registerLazySingleton(
    () => VerifyCodeUsecase(repository: sl<AuthRepository>()),
  );
  sl.registerFactory(
    () => AuthCubit(
      sendCodeUsecase: sl<SendCodeUsecase>(),
      verifyCodeUsecase: sl<VerifyCodeUsecase>(),
      registerUsecase: sl<RegisterUsecase>(), // Кошулду
    ),
  );
 sl.registerLazySingleton<Dio>(
    () => Dio(BaseOptions(baseUrl: 'https://www.talasreklama.com/'))
      ..interceptors.add(
        LogInterceptor(
          requestBody: true,
          responseBody: true,
          requestHeader: true,
        ),
      ),
  );
  sl.registerLazySingleton<AuthRemoteDataSource>(
  () => AuthRemoteDataSource(dio: sl<Dio>()),
);

  sl.registerLazySingleton<VerifyCodeRemoteDatasource>(
    // Кошулду
    () => VerifyCodeRemoteDatasource(dio: sl<Dio>()),
  );
  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(),
  );

  sl.registerLazySingleton(() => RegisterUsecase(repository: sl()));
>>>>>>> 4e4063d3efd1413ef7e46008d44be9316c7fe338
}
