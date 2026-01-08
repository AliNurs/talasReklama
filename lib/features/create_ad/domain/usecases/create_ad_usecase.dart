import '../entities/create_ad_entity.dart';
import '../repo/create_ad_repository.dart';

class CreateAdUseCase {
  final CreateAdRepository repository;

  CreateAdUseCase(this.repository);

  Future<void> call(CreateAdEntity entity) {
    return repository.createAd(entity);
  }
}
