import 'package:dio/dio.dart';
import 'package:talas_jarnama/core/constants/api_costants.dart';
import 'package:talas_jarnama/core/constants/network/dio_client.dart';
import 'package:talas_jarnama/features/profile/data/datasource/profile_remote_datasource.dart';
import 'package:talas_jarnama/features/profile/data/model/profile_model.dart';

class ProfileRemoteDatasourceImpl implements ProfileRemoteDatasource {
  final Dio dio;

  ProfileRemoteDatasourceImpl({Dio? dio}) : dio = dio ?? DioClient.dio;

  @override
  Future<ProfileModel> getProfile() async {
    try {
      final response = await dio.get(ApiConstant.profile);

      return ProfileModel.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(e.response?.data['message'] ?? 'Failed to load profile');
    }
  }
}
