import '../models/ad_dto.dart';

abstract class AdsRemoteDataSource {
  Future<List<AdDto>> getAds();
}
