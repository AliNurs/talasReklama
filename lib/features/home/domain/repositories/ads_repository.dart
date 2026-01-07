import '../entities/ad_entity.dart';

abstract class AdsRepository {
  Future<List<AdEntity>> getAds();

  Future<void> toggleFavorite(int adId, bool isFavorite);
}
