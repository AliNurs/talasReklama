import 'dart:developer';

import 'package:dio/dio.dart';

import '../models/ad_dto.dart';
import 'ads_remote_datasource.dart';

class AdsRemoteDataSourceImpl implements AdsRemoteDataSource {
  final Dio dio;

  AdsRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<AdDto>> getAds() async {
    final response = await dio.get('api/ads/');

    final List<dynamic> list = response.data as List<dynamic>;
    // log("List from server: $list");

    final List<AdDto> data = list
        .map((e) => AdDto.fromJson(e as Map<String, dynamic>))
        .toList();

    return data;
  }

  Future<void> toggleFavoriteRemote(int adId, bool isFavorite) async {
    log("AdsRemoteDataSourceImpl adId: $adId, isFavorite: $isFavorite");
    if (isFavorite) {
      await dio.post('api/basket/add/$adId');
    } else {
      await dio.delete('api/basket/$adId/remove/');
    }
  }
}
