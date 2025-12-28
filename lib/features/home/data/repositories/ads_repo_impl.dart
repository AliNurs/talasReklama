// import '../../domain/entities/ad_entity.dart';
// import '../../domain/repositories/ads_repository.dart';
// import '../datasource/ads_local_datasource.dart';

// class AdsRepositoryImpl implements AdsRepository {
//   final AdsLocalSource source;
//   AdsRepositoryImpl(this.source);

//   @override
//   Future<List<AdEntity>> getAds() => source.getAds();

//   @override
//   Future<List<AdEntity>> toggleFavorite(String adId) =>
//       source.toggleFavorite(adId);
// }

import '../../domain/entities/ad_entity.dart';
import '../../domain/repositories/ads_repository.dart';
import '../datasource/ads_local_datasource.dart';
import '../datasource/ads_remote_datasource.dart';

// class AdsRepositoryImpl implements AdsRepository {
//   final AdsRemoteDataSource remote;
//   final AdsLocalSource local;

//   AdsRepositoryImpl({required this.remote, required this.local});

//   @override
//   Future<List<AdEntity>> getAds() async {
//     final remoteAds = await remote.getAds();

//     // final favorites = await local.getFavoriteIds();

//     return remoteAds.map((dto) {
//       final entity = dto.toEntity();
//       return entity.copyWith(
//         // isFavorite: favorites.contains(entity.id),
//       );
//     }).toList();
//   }

//   @override
//   Future<List<AdEntity>> toggleFavorite(String adId) async {
//     await local.toggleFavorite(adId);
//     return getAds();
//   }
// }
class AdsRepositoryImpl implements AdsRepository {
  final AdsRemoteDataSource remote;
  final AdsLocalDataSource local;

  AdsRepositoryImpl({required this.remote, required this.local});

  @override
  Future<List<AdEntity>> getAds() async {
    final remoteAds = await remote.getAds();
    final favoriteIds = await local.getFavoriteIds();

    return remoteAds.map((dto) {
      final entity = dto.toEntity();
      return entity.copyWith(isFavorite: favoriteIds.contains(entity.id));
    }).toList();
  }

  @override
  Future<List<AdEntity>> toggleFavorite(String adId) async {
    await local.toggleFavorite(adId);
    return getAds(); // обновляем список
  }
}
