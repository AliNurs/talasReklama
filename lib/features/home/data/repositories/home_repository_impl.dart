import 'package:dio/dio.dart';
import 'package:talas_jarnama/features/home/data/repositories/home_repository.dart';

import '../models/ad_model.dart';

class HomeRepositoryImpl implements HomeRepository {
  final Dio dio;

  HomeRepositoryImpl(this.dio);

  @override
  Future<List<AdModel>> getAds() async {
    try {
      final cleanDio = Dio(
        BaseOptions(
          baseUrl: 'https://www.talasreklama.com/',
          connectTimeout: const Duration(seconds: 20),
          receiveTimeout: const Duration(seconds: 10),
        ),
      );

      final response = await cleanDio.get('api/ads/');

      if (response.statusCode == 200) {
        List<dynamic> data = response.data;
        return data.map((json) => AdModel.fromJson(json)).toList();
      } else {
        throw Exception("Серверден ката келди: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Маалыматты жүктөө мүмкүн болгон жок: $e");
    }
  }
}
