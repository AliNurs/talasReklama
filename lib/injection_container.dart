import 'package:get_it/get_it.dart';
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
}
