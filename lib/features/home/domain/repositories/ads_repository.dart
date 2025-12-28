import '../entities/ad_entity.dart';

abstract class AdsRepository {
  Future<List<AdEntity>> getAds();
  Future<List<AdEntity>> toggleFavorite(String adId);
}
