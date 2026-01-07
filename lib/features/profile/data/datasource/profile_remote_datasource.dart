import 'package:dio/dio.dart';
import 'package:talas_jarnama/core/constants/api_costants.dart';
import 'package:talas_jarnama/core/constants/network/dio_client.dart';
import 'package:talas_jarnama/features/profile/data/model/profile_model.dart';
import 'package:talas_jarnama/features/profile/data/model/update_profile_request.dart';

abstract class ProfileRemoteDatasource {
  Future<ProfileModel> getProfile();
  Future<void> updateProfile(UpdateProfileRequest request);
}

class ProfileRemoteDatasourceImpl implements ProfileRemoteDatasource {
  final Dio dio;

  ProfileRemoteDatasourceImpl({Dio? dio}) : dio = dio ?? DioClient.create();

  @override
  Future<ProfileModel> getProfile() async {
    try {
      final response = await dio.get(ApiConstant.profile);
      return ProfileModel.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(e.response?.data['message'] ?? 'Failed to load profile');
    }
  }

  @override
  Future<void> updateProfile(UpdateProfileRequest request) async {
    try {
      await dio.put(ApiConstant.updateProfile, data: request.toJson());
    } on DioException catch (e) {
      throw Exception(
        e.response?.data['message'] ?? 'Failed to update profile',
      );
    }
  }
}
