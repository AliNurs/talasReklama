import '../models/ad_dto.dart';

abstract class AdsRemoteDataSource {
  Future<List<AdDto>> getAds();
  Future<void> toggleFavoriteRemote(int adId, bool isFavorite);
}
