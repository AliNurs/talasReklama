import 'package:dio/dio.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:talas_jarnama/core/network/api_constants.dart';
import 'package:talas_jarnama/core/network/auth_interceptor.dart';
import 'package:talas_jarnama/core/services/image_compres_service.dart';
import 'package:talas_jarnama/core/services/push/notification_service.dart';
import 'package:talas_jarnama/core/services/push/push_service.dart';
import 'package:talas_jarnama/features/auth/data/datasource/device/device_remote_datasource.dart';
import 'package:talas_jarnama/features/auth/data/datasource/login/login_remote_datasource.dart';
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
import 'package:talas_jarnama/features/basket/data/datasource/basket_remote_datasource.dart';
import 'package:talas_jarnama/features/basket/data/repositories/basket_repository.dart';
import 'package:talas_jarnama/features/basket/presentation/cubit/basket_cubit.dart';
// CreateAd Feature imports
import 'package:talas_jarnama/features/create_ad/data/datasource/create_ad_remote_datasource.dart';
import 'package:talas_jarnama/features/create_ad/data/datasource/create_ad_remote_datasource_impl.dart';
import 'package:talas_jarnama/features/create_ad/data/repositories/create_ad_repository_impl.dart';
import 'package:talas_jarnama/features/create_ad/domain/repo/create_ad_repository.dart';
import 'package:talas_jarnama/features/create_ad/domain/usecases/create_ad_usecase.dart';
import 'package:talas_jarnama/features/create_ad/presentation/cubit/create_ad_cubit.dart';
// Details Feature imports
import 'package:talas_jarnama/features/details/data/datasource/details_remote_datasource.dart';
import 'package:talas_jarnama/features/details/data/datasource/details_remote_datasource_impl.dart';
import 'package:talas_jarnama/features/details/data/repositories/details_repository_impl.dart';
import 'package:talas_jarnama/features/details/domain/repositories/details_repository.dart';
import 'package:talas_jarnama/features/details/domain/usecases/get_ad_details.dart';
import 'package:talas_jarnama/features/details/presentation/bloc/details_bloc.dart';
// Home Feature imports
import 'package:talas_jarnama/features/home/data/datasource/ads_local_datasource.dart';
import 'package:talas_jarnama/features/home/data/datasource/ads_remote_datasource.dart';
import 'package:talas_jarnama/features/home/data/datasource/ads_remote_datasource_impl.dart';
import 'package:talas_jarnama/features/home/data/repositories/ads_repo_impl.dart';
import 'package:talas_jarnama/features/home/domain/repositories/ads_repository.dart';
import 'package:talas_jarnama/features/home/domain/usecases/get_ads.dart';
import 'package:talas_jarnama/features/home/domain/usecases/toggle_favorite.dart';
import 'package:talas_jarnama/features/home/presentation/bloc/ads_bloc.dart';
import 'package:talas_jarnama/features/onboarding/data/datasources/onboarding_local_datasource.dart';
import 'package:talas_jarnama/features/onboarding/data/datasources/onboarding_local_datasource_impl.dart';
import 'package:talas_jarnama/features/onboarding/data/repositories/onboarding_repository_impl.dart';
import 'package:talas_jarnama/features/onboarding/domain/repositories/onboarding_repository.dart';
import 'package:talas_jarnama/features/onboarding/domain/usecases/get_onboarding_status.dart';
import 'package:talas_jarnama/features/onboarding/domain/usecases/set_onboarding_complete.dart';
import 'package:talas_jarnama/features/onboarding/presentation/%D1%81ubit/onboarding_cubit.dart';
import 'package:talas_jarnama/features/profile/data/datasource/profile_remote_datasource.dart';
import 'package:talas_jarnama/features/profile/data/repository_impl/profile_repositpry_impl.dart';
import 'package:talas_jarnama/features/profile/domain/repository/profile_repository.dart';
import 'package:talas_jarnama/features/profile/domain/usecases/get_my_ads_usecase.dart';
import 'package:talas_jarnama/features/profile/domain/usecases/get_profile_usecase.dart';
import 'package:talas_jarnama/features/profile/domain/usecases/remove_ad_usecase.dart';
import 'package:talas_jarnama/features/profile/domain/usecases/update_profile_usecase.dart';
import 'package:talas_jarnama/features/profile/presentation/bloc/my_ads_cubit.dart';
import 'package:talas_jarnama/features/profile/presentation/bloc/profile_cubit.dart';
import 'package:talas_jarnama/features/profile/presentation/bloc/update_profile_cubit.dart';
// Search Feature imports
import 'package:talas_jarnama/features/search/data/datasource/search_remote_datasource.dart';
import 'package:talas_jarnama/features/search/data/repositories/search_repository_impl.dart';
import 'package:talas_jarnama/features/search/domain/repositories/search_repository.dart';
import 'package:talas_jarnama/features/search/domain/usecases/get_categories_usecase.dart';
import 'package:talas_jarnama/features/search/domain/usecases/search_ads_usecase.dart';
import 'package:talas_jarnama/features/search/presentation/cubit/search_cubit.dart';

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
  sl.registerLazySingleton<Dio>(() {
    final dio = Dio(
      BaseOptions(
        // baseUrl: ApiConstants.baseUrl,
        baseUrl: ApiConstant.baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
      ),
    );

    // Добавляем AuthInterceptor для автоматической отправки токена и обновления
    dio.interceptors.add(
      AuthInterceptor(
        localDataSource: sl<AuthLocalDataSource>(),
        baseUrl: ApiConstant.baseUrl,
      ),
    );

    if (kDebugMode) {
      dio.interceptors.add(
        LogInterceptor(requestBody: true, responseBody: true),
      );
    }

    return dio;
  });

  // sl.registerLazySingleton<Dio>(() {
  //   return Dio(
  //     BaseOptions(
  //       baseUrl: ApiConstants.baseUrl,
  //       connectTimeout: const Duration(seconds: 30),
  //       receiveTimeout: const Duration(seconds: 30),
  //     ),
  //   );
  // }, instanceName: 'refreshDio');

  // sl.registerLazySingleton<Dio>(() {
  //   final dio = Dio(
  //     BaseOptions(
  //       baseUrl: ApiConstants.baseUrl,
  //       connectTimeout: const Duration(seconds: 30),
  //       receiveTimeout: const Duration(seconds: 30),
  //     ),
  //   );

  //   dio.interceptors.add(
  //     AuthInterceptor(
  //       localDataSource: sl<AuthLocalDataSource>(),
  //       refreshDio: sl<Dio>(instanceName: 'refreshDio'),
  //     ),
  //   );

  //   if (kDebugMode) {
  //     dio.interceptors.add(
  //       LogInterceptor(requestBody: true, responseBody: true),
  //     );
  //   }

  //   return dio;
  // });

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
  );
  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(),
  );
  sl.registerLazySingleton<ResetPasswordRemoteDataSource>(
    () => ResetPasswordRemoteDataSourceImpl(dio: sl()),
  );
  sl.registerLazySingleton<DeviceRemoteDataSource>(
    () => DeviceRemoteDataSourceImpl(dio: sl()),
  );

  // ================= Auth Device Repository =================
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
  // ================= Auth Device Usecases =================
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
  // ================= Auth Device Cubit =================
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
  sl.registerFactory<DeviceCubit>(
    () => DeviceCubit(
      registerDeviceUseCase: sl(),
      unregisterDeviceUseCase: sl(),
      pushService: sl(),
    ),
  );

  // =========Profile===============
  sl.registerLazySingleton<ProfileRemoteDatasource>(
    () => ProfileRemoteDatasourceImpl(dio: sl()),
  );

  sl.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(sl<ProfileRemoteDatasource>()),
  );

  sl.registerLazySingleton(() => GetProfileUseCase(sl<ProfileRepository>()));
  sl.registerLazySingleton(() => GetMyAdsUseCase(sl<ProfileRepository>()));
  sl.registerLazySingleton(
    () => UpdateProfileUsecase(repository: sl<ProfileRepository>()),
  );
  sl.registerLazySingleton(() => RemoveAdUseCase(sl<ProfileRepository>()));

  sl.registerFactory(() => ProfileCubit(sl<GetProfileUseCase>()));
  sl.registerFactory(
    () => MyAdsCubit(sl<GetMyAdsUseCase>(), sl<RemoveAdUseCase>()),
  );
  sl.registerFactory(
    () => UpdateProfileCubit(updateProfileUsecase: sl<UpdateProfileUsecase>()),
  );
  // ================= Push & Notification Services  =================

  sl.registerLazySingleton<PushService>(() => PushService.instance);
  sl.registerLazySingleton<NotificationService>(
    () => NotificationService.instance,
  );

  sl.registerLazySingleton<FirebaseMessaging>(() => FirebaseMessaging.instance);

  sl.registerLazySingleton<ImageCompressService>(() => ImageCompressService());

  // ================= Basket Feature =================
  sl.registerLazySingleton<BasketRemoteDataSource>(
    () => BasketRemoteDataSourceImpl(dio: sl()),
  );

  sl.registerLazySingleton<BasketRepository>(
    () => BasketRepositoryImpl(remoteDataSource: sl()),
  );

  sl.registerFactory(() => BasketCubit(repository: sl()));

  // ================= Home Feature =================
  // DataSources
  sl.registerLazySingleton<AdsLocalDataSource>(() => AdsLocalDataSourceImpl());

  sl.registerLazySingleton<AdsRemoteDataSource>(
    () => AdsRemoteDataSourceImpl(
      dio: sl<Dio>(),
      localDataSource: sl<AuthLocalDataSource>(),
    ),
  );

  // Repository
  sl.registerLazySingleton<AdsRepository>(
    () => AdsRepositoryImpl(
      remote: sl<AdsRemoteDataSource>(),
      local: sl<AdsLocalDataSource>(),
    ),
  );

  // UseCases
  sl.registerLazySingleton(() => GetAds(sl<AdsRepository>()));
  sl.registerLazySingleton(() => ToggleFavorite(sl<AdsRepository>()));

  // BLoC
  sl.registerFactory(
    () => AdsBloc(getAds: sl<GetAds>(), toggleFavorite: sl<ToggleFavorite>()),
  );

  // ================= CreateAd Feature =================
  // DataSource
  sl.registerLazySingleton<CreateAdRemoteDataSource>(
    () => CreateAdRemoteDataSourceImpl(
      dio: sl<Dio>(),
      localDataSource: sl<AuthLocalDataSource>(),
      imageCompressService: sl<ImageCompressService>(),
    ),
  );

  // Repository
  sl.registerLazySingleton<CreateAdRepository>(
    () => CreateAdRepositoryImpl(remoteDataSource: sl()),
  );

  // UseCase
  sl.registerLazySingleton(() => CreateAdUseCase(sl<CreateAdRepository>()));

  // Cubit
  sl.registerFactory(
    () => CreateAdCubit(
      createAdUseCase: sl<CreateAdUseCase>(),
      getCategoriesUseCase: sl<GetCategoriesUseCase>(),
    ),
  );

  // ================= Details Feature =================
  // DataSource
  sl.registerLazySingleton<DetailsRemoteDataSource>(
    () => DetailsRemoteDataSourceImpl(dio: sl<Dio>()),
  );

  // Repository
  sl.registerLazySingleton<DetailsRepository>(
    () => DetailsRepositoryImpl(remoteDataSource: sl()),
  );

  // UseCase
  sl.registerLazySingleton(() => GetAdDetails(sl<DetailsRepository>()));

  // BLoC
  sl.registerFactory(() => DetailsBloc(getAdDetails: sl<GetAdDetails>()));

  // ================= Search Feature =================
  // DataSources
  sl.registerLazySingleton<SearchRemoteDataSource>(
    () => SearchRemoteDataSourceImpl(dio: sl<Dio>()),
  );

  // Repository
  sl.registerLazySingleton<SearchRepository>(
    () => SearchRepositoryImpl(remoteDataSource: sl()),
  );

  // UseCases
  sl.registerLazySingleton(() => SearchAdsUseCase(sl()));
  sl.registerLazySingleton(() => GetCategoriesUseCase(sl()));

  // Cubit
  sl.registerFactory(
    () => SearchCubit(searchAdsUseCase: sl(), getCategoriesUseCase: sl()),
  );
}
