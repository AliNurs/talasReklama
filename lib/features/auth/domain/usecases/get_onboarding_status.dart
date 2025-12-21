import 'package:talas_jarnama/features/onboarding/domain/repositories/onboarding_repository.dart';

import '../../../onboarding/domain/entities/onboarding_entity.dart';


class GetOnboardingStatus {
  final OnboardingRepository repo;

  GetOnboardingStatus(this.repo);

  Future<OnboardingEntity> call() {
    return repo.getStatus();
  }
}
