import 'dart:developer';

import 'package:dio/dio.dart';

import '../../../auth/data/datasource/register/auth_local_datasource.dart';
import '../models/ad_dto.dart';
import 'ads_remote_datasource.dart';

class AdsRemoteDataSourceImpl implements AdsRemoteDataSource {
  final Dio dio;
  final AuthLocalDataSource localDataSource;

  AdsRemoteDataSourceImpl({required this.dio, required this.localDataSource});

  @override
  Future<List<AdDto>> getAds() async {
    final token = await localDataSource.getToken();
    log("AdsRemoteDataSourceImpl token: $token");
    final endpoint = (token != null && token.isNotEmpty)
        ? '/api/ads/logined/'
        : '/api/ads/';

    log(
      '📡 Fetching ads from: $endpoint (token: ${token != null ? "✅" : "❌"})',
    );

    final response = await dio.get(endpoint);

    final List<dynamic> list = response.data as List<dynamic>;

    final List<AdDto> data = list.map((e) {
      // log("MainPage LOG ${e}");
      return AdDto.fromJson(e as Map<String, dynamic>);
    }).toList();

    return data;
  }

  Future<void> toggleFavoriteRemote(int adId, bool isFavorite) async {
    log("AdsRemoteDataSourceImpl adId: $adId, isFavorite: $isFavorite");

    if (isFavorite) {
      await dio.post('/api/basket/add/', data: {'announcement_id': adId});
    } else {
      await dio.delete(
        '/api/basket/$adId/remove/',
        data: {'announcement_id': adId},
      );
    }
  }
}
