import '../../domain/entities/onboarding_entity.dart';
import '../../domain/repositories/onboarding_repository.dart';
import '../datasources/onboarding_local_datasource.dart';

class OnboardingRepositoryImpl implements OnboardingRepository {
  final OnboardingLocalDataSource local;

  OnboardingRepositoryImpl(this.local);

  @override
  OnboardingEntity getStatus() {
    final status = local.getStatus();
    return OnboardingEntity(isCompleted: status);
  }

  @override
  Future<void> setCompleted() {
    return local.setCompleted();
  }
}
