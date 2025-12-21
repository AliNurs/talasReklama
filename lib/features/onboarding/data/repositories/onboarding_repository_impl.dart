import '../../domain/entities/onboarding_entity.dart';
import '../../domain/repositories/onboarding_repository.dart';
import '../datasources/onboarding_local_datasource.dart';

class OnboardingRepositoryImpl implements OnboardingRepository {
  final OnboardingLocalDataSource local;

  OnboardingRepositoryImpl(this.local);

  @override
  Future<OnboardingEntity> getStatus() async {
    final completed = await local.isCompleted();
    return OnboardingEntity(isCompleted: completed);
  }

  @override
  Future<void> setCompleted() async {
    await local.setCompleted();
  }
}
