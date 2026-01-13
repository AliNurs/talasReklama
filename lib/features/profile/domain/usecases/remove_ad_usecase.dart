import 'package:talas_jarnama/features/profile/domain/repository/profile_repository.dart';

class RemoveAdUseCase {
  final ProfileRepository repository;

  RemoveAdUseCase(this.repository);

  Future<void> call(int id) {
    return repository.removeAd(id);
  }
}
