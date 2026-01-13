import 'package:talas_jarnama/features/profile/domain/entity/my_ad_entity.dart';
import 'package:talas_jarnama/features/profile/domain/repository/profile_repository.dart';

class GetMyAdsUseCase {
  final ProfileRepository repository;

  GetMyAdsUseCase(this.repository);

  Future<List<MyAdEntity>> call() {
    return repository.getMyAds();
  }
}
