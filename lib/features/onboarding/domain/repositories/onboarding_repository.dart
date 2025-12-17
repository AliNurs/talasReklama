import '../entities/onboarding_entity.dart';

abstract class OnboardingRepository {
  OnboardingEntity getStatus();
  Future<void> setCompleted();
}
