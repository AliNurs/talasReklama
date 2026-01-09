import 'package:dio/dio.dart';
import 'package:talas_jarnama/features/details/data/datasource/details_remote_datasource.dart';
import 'package:talas_jarnama/features/details/data/models/ad_detail_dto.dart';

class DetailsRemoteDataSourceImpl implements DetailsRemoteDataSource {
  final Dio dio;

  DetailsRemoteDataSourceImpl({required this.dio});

  @override
  Future<AdDetailDto> getAdDetails(int id) async {
    final response = await dio.get('/api/ads/$id/');
    // log("RResponse: ${response.data}");
    return AdDetailDto.fromJson(response.data);
  }
}
