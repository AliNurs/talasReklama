import 'package:dio/dio.dart';
import 'package:talas_jarnama/features/home/data/models/ad_model.dart';

class HomeRepository {
  final Dio dio;
  HomeRepository(this.dio);

  Future<List<AdModel>> getAds() async {
    try {
      // Глобалдык dio'ну эмес, убактылуу таза Dio түзөбүз
      final cleanDio = Dio(
        BaseOptions(
          baseUrl: 'https://www.talasreklama.com/', // Сенин Swagger дарегиң
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 10),
        ),
      );

      final response = await cleanDio.get('api/ads/');

      if (response.statusCode == 200) {
        List<dynamic> data = response.data;
        return data.map((json) => AdModel.fromJson(json)).toList();
      } else {
        throw Exception("Сервер катасы: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Маалымат жүктөлгөн жок: $e");
    }
  }
}
