import 'package:dio/dio.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get_it/get_it.dart';
import 'package:talas_jarnama/features/auth/data/datasource/device/device_remote_datasource.dart';
import 'package:talas_jarnama/features/auth/data/datasource/login/login_datasource.dart';
import 'package:talas_jarnama/features/auth/data/datasource/login/reset_password_remote_datasource.dart';
import 'package:talas_jarnama/features/auth/data/datasource/register/auth_local_datasource.dart';
import 'package:talas_jarnama/features/auth/data/datasource/register/auth_remote_datasource.dart';
import 'package:talas_jarnama/features/auth/data/datasource/register/send_code_remote_datasource.dart';
import 'package:talas_jarnama/features/auth/data/datasource/register/verify_code_remote_datasource.dart';
import 'package:talas_jarnama/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:talas_jarnama/features/auth/data/repositories/device/device_repository_impl.dart';
import 'package:talas_jarnama/features/auth/domain/repositories/auth_repository.dart';
import 'package:talas_jarnama/features/auth/domain/repositories/device/device_repository.dart';
import 'package:talas_jarnama/features/auth/domain/usecases/device/register_device_usecase.dart';
import 'package:talas_jarnama/features/auth/domain/usecases/device/unregister_device_usecase.dart';
import 'package:talas_jarnama/features/auth/domain/usecases/login/login_usecase.dart';
import 'package:talas_jarnama/features/auth/domain/usecases/login/reset_password_usecase.dart';
import 'package:talas_jarnama/features/auth/domain/usecases/register/register_usecase.dart';
import 'package:talas_jarnama/features/auth/domain/usecases/register/send_code_usecase.dart';
import 'package:talas_jarnama/features/auth/domain/usecases/register/verify_code_usecase.dart';
import 'package:talas_jarnama/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:talas_jarnama/features/auth/presentation/cubit/device_cubit.dart';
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
  // ================= Onboarding =================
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

  // ================= Dio =================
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

  // ================= Auth DataSources =================
  sl.registerLazySingleton<SendCodeRemoteDatasource>(
    () => SendCodeRemoteDatasource(dio: sl<Dio>()),
  );
  sl.registerLazySingleton<VerifyCodeRemoteDatasource>(
    () => VerifyCodeRemoteDatasource(dio: sl<Dio>()),
  );
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSource(dio: sl<Dio>()),
  );
  sl.registerLazySingleton<LoginRemoteDataSource>(
    () => LoginRemoteDataSourceImpl(dio: sl<Dio>()),
  ); // concrete
  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(),
  );
  sl.registerLazySingleton<ResetPasswordRemoteDataSource>(
    () => ResetPasswordRemoteDataSourceImpl(dio: sl()),
  );
  sl.registerLazySingleton<DeviceRemoteDataSource>(
    () => DeviceRemoteDataSourceImpl(dio: sl()),
  );

  // ================= Auth Repository =================
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      sendCodeRemote: sl(),
      verifyCodeRemote: sl(),
      authRemote: sl(),
      local: sl(),
      remote: sl(),
      resetPasswordRemote: sl(),
    ),
  );
  sl.registerLazySingleton<DeviceRepository>(
    () => DeviceRepositoryImpl(remoteDataSource: sl()),
  );
  // ================= Auth Usecases =================
  sl.registerLazySingleton(
    () => SendCodeUsecase(repository: sl<AuthRepository>()),
  );
  sl.registerLazySingleton(
    () => VerifyCodeUsecase(repository: sl<AuthRepository>()),
  );
  sl.registerLazySingleton(
    () => RegisterUsecase(repository: sl<AuthRepository>()),
  );
  sl.registerLazySingleton(
    () => LoginUsecase(repository: sl<AuthRepository>()),
  );
  sl.registerLazySingleton(() => ResetPasswordUsecase(repository: sl()));
  sl.registerLazySingleton(() => RegisterDeviceUseCase(sl()));
  sl.registerLazySingleton(() => UnregisterDeviceUseCase(sl()));
  // ================= Auth Cubit =================
  sl.registerFactory(
    () => AuthCubit(
      sendCodeUsecase: sl(),
      verifyCodeUsecase: sl(),
      registerUsecase: sl(),
      loginUsecase: sl(),
      resetPasswordUsecase: sl(),
      deviceCubit: sl(),
    ),
  );
  sl.registerFactory(
    () => DeviceCubit(
      registerDevice: sl(),
      unregisterDevice: sl(),
      messaging: FirebaseMessaging.instance,
    ),
  );

  // =========Profile===============
  sl.registerLazySingleton<ProfileRemoteDatasource>(
    () => ProfileRemoteDatasourceImpl(),
  );

  sl.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(sl<ProfileRemoteDatasource>()),
  );

  sl.registerLazySingleton(() => GetProfileUseCase(sl<ProfileRepository>()));

  sl.registerFactory(() => ProfileCubit(sl<GetProfileUseCase>()));
}
