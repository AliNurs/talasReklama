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
}
