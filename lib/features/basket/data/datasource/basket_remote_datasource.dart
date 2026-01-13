import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:talas_jarnama/features/basket/data/models/basket_dto.dart';

abstract class BasketRemoteDataSource {
  Future<List<BasketDto>> getBasket();
  Future<void> addToBasket(int adId);
  Future<void> removeFromBasket(int adId);
}

class BasketRemoteDataSourceImpl implements BasketRemoteDataSource {
  final Dio dio;

  BasketRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<BasketDto>> getBasket() async {
    final response = await dio.get('/api/basket/');
    log("BasketRemoteDataSourceImpl response: ${response.data}");
    final List list = response.data as List;
    return list.map((e) => BasketDto.fromJson(e)).toList();
  }

  @override
  Future<void> addToBasket(int adId) async {
    await dio.post('/api/basket/add/', data: {'announcement_id': adId});
  }

  @override
  Future<void> removeFromBasket(int adId) async {
    // User requested: /api/basket/{announcement_id}/remove/ with body { "announcement_id": 23 }
    // Note: The URL parameter is {announcement_id}, not {basket_id}.
    await dio.delete(
      '/api/basket/$adId/remove/',
      data: {'announcement_id': adId},
    );
  }
}
