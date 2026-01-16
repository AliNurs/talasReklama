import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:talas_jarnama/features/auth/data/datasource/register/auth_local_datasource.dart';

import '../../../home/data/models/ad_dto.dart';
import '../models/category_model.dart';

abstract class SearchRemoteDataSource {
  Future<List<AdDto>> searchAds({String? query, int? categoryId});
  Future<List<CategoryModel>> getCategories();
}

class SearchRemoteDataSourceImpl implements SearchRemoteDataSource {
  final Dio dio;
  final AuthLocalDataSource? localDataSource;

  SearchRemoteDataSourceImpl({required this.dio, this.localDataSource});

  @override
  Future<List<AdDto>> searchAds({String? query, int? categoryId}) async {
    final Map<String, dynamic> queryParameters = {};
    final token = await localDataSource?.getToken();
    final endpoint =
        //  (token != null && token.isNotEmpty)
        //     ?
        '/api/ads/logined/';
    // : '/api/ads/';
    log('REQUEST PARAMS: $queryParameters');
    if (categoryId != null) {
      queryParameters['category'] = categoryId;
    }

    if (query != null && query.isNotEmpty) {
      queryParameters['q'] = query;
    }
    final response = await dio.get(endpoint, queryParameters: queryParameters);

    // final List<dynamic> list = response.data as List<dynamic>;
    // final List<AdDto> data = list.map((e) {
    //   log("AdLOG ${e}");
    //   return AdDto.fromJson(e as Map<String, dynamic>);
    // }).toList();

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
