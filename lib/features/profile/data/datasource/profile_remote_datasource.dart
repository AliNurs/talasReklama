import 'package:dio/dio.dart';
import 'package:talas_jarnama/core/constants/api_costants.dart';
import 'package:talas_jarnama/features/profile/data/model/my_ad_model.dart';
import 'package:talas_jarnama/features/profile/data/model/profile_model.dart';
import 'package:talas_jarnama/features/profile/data/model/update_profile_request.dart';

abstract class ProfileRemoteDatasource {
  Future<ProfileModel> getProfile();
  Future<void> updateProfile(UpdateProfileRequest request);
  Future<List<MyAdModel>> getMyAds();
  Future<void> removeAd(int id);
}

class ProfileRemoteDatasourceImpl implements ProfileRemoteDatasource {
  final Dio dio;

  ProfileRemoteDatasourceImpl({required this.dio});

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
      await dio.patch(ApiConstant.updateProfile, data: request.toJson());
    } on DioException catch (e) {
      throw Exception(
        e.response?.data['message'] ?? 'Failed to update profile',
      );
    }
  }

  @override
  Future<List<MyAdModel>> getMyAds() async {
    try {
      final response = await dio.get(ApiConstant.myAds);
      return (response.data as List)
          .map((ad) => MyAdModel.fromJson(ad))
          .toList();
    } on DioException catch (e) {
      throw Exception(e.response?.data['message'] ?? 'Failed to load ads');
    }
  }

  @override
  Future<void> removeAd(int id) async {
    try {
      await dio.delete(ApiConstant.removeAd(id), data: {'announcement_id': id});
    } on DioException catch (e) {
      throw Exception(e.response?.data['message'] ?? 'Failed to remove ad');
    }
  }
}
