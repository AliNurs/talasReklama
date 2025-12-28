import '../entities/ad_entity.dart';
import '../repositories/ads_repository.dart';

// class GetAds {
//   final AdsRepository repo;
//   GetAds(this.repo);

//   Future<List<AdEntity>> call() => repo.getAds();
// }

class GetAds {
  final AdsRepository repository;

  GetAds(this.repository);

  Future<List<AdEntity>> call() {
    return repository.getAds();
  }
}
