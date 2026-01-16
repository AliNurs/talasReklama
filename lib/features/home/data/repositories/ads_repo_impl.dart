import '../../domain/entities/ad_entity.dart';
import '../../domain/repositories/ads_repository.dart';
import '../datasource/ads_local_datasource.dart';
import '../datasource/ads_remote_datasource.dart';

class AdsRepositoryImpl implements AdsRepository {
  final AdsRemoteDataSource remote;
  final AdsLocalDataSource local;

  AdsRepositoryImpl({required this.remote, required this.local});

  @override
  Future<List<AdEntity>> getAds() async {
    final remoteAds = await remote.getAds();

    return remoteAds.map((dto) => dto.toEntity()).toList();
  }

  @override
  Future<void> toggleFavorite(int adId, bool isFavorite) async {
    await local.toggleFavorite(adId);

    try {
      await remote.toggleFavoriteRemote(adId, isFavorite);
    } catch (_) {
      await local.toggleFavorite(adId);
      rethrow;
    }
  }
}
