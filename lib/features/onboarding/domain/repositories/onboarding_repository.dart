import '../entities/onboarding_entity.dart';

abstract class OnboardingRepository {
  Future<OnboardingEntity> getStatus();
  Future<void> setCompleted();
}
