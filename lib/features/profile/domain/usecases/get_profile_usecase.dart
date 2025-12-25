import 'package:talas_jarnama/features/profile/domain/entity/profile_entity.dart';
import 'package:talas_jarnama/features/profile/domain/repository/profile_repository.dart';

class GetProfileUseCase {
  final ProfileRepository repository;

  GetProfileUseCase(this.repository);

  Future<ProfileEntity> call() {
    return repository.getProfile();
  }
}
