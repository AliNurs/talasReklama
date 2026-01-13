import 'dart:developer';

import 'package:dio/dio.dart';

import '../../../home/data/models/ad_dto.dart';
import '../models/category_model.dart';

abstract class SearchRemoteDataSource {
  Future<List<AdDto>> searchAds({String? query, int? categoryId});
  Future<List<CategoryModel>> getCategories();
}

class SearchRemoteDataSourceImpl implements SearchRemoteDataSource {
  final Dio dio;

  SearchRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<AdDto>> searchAds({String? query, int? categoryId}) async {
    final Map<String, dynamic> queryParameters = {};
    // log("Category ID: $categoryId");
    // log("Query: $query");
    log('REQUEST PARAMS: $queryParameters');
    if (categoryId != null) {
      queryParameters['category'] = categoryId;
    }

    if (query != null && query.isNotEmpty) {
      queryParameters['q'] = query;
    }
    final response = await dio.get(
      '/api/ads/',
      queryParameters: queryParameters,
    );

    final List<dynamic> list = response.data as List<dynamic>;
    return list.map((e) {
      log("AdLOG ${e}");
      return AdDto.fromJson(e);
    }).toList();
  }

  @override
  Future<List<CategoryModel>> getCategories() async {
    final response = await dio.get('/api/category/');
    final List<dynamic> list = response.data as List<dynamic>;
    return list.map((e) => CategoryModel.fromJson(e)).toList();
  }
}
