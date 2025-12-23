import 'package:talas_jarnama/features/onboarding/domain/repositories/onboarding_repository.dart';

class SetOnboardingComplete {
  final OnboardingRepository repo;

  SetOnboardingComplete(this.repo);

  Future<void> call() {
    return repo.setCompleted();
  }
}
