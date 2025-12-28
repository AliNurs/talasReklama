import '../entities/ad_entity.dart';
import '../repositories/ads_repository.dart';

// class ToggleFavorite {
//   final AdsRepository repo;
//   ToggleFavorite(this.repo);

//   Future<List<AdEntity>> call(String adId) => repo.toggleFavorite(adId);
// }
class ToggleFavorite {
  final AdsRepository repository;

  ToggleFavorite(this.repository);

  Future<List<AdEntity>> call(String adId) {
    return repository.toggleFavorite(adId);
  }
}
