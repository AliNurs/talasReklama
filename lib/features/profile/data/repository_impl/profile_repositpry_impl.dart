import 'dart:developer';

import 'package:talas_jarnama/features/profile/data/datasource/profile_remote_datasource.dart';
import 'package:talas_jarnama/features/profile/data/model/update_profile_request.dart';
import 'package:talas_jarnama/features/profile/domain/entity/my_ad_entity.dart';
import 'package:talas_jarnama/features/profile/domain/entity/profile_entity.dart';
import 'package:talas_jarnama/features/profile/domain/repository/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDatasource remoteDatasource;

  ProfileRepositoryImpl(this.remoteDatasource);

  @override
  Future<ProfileEntity> getProfile() async {
    final model = await remoteDatasource.getProfile();
    log("ProfileModel: ${model.firstName}");
    return ProfileEntity(
      username: model.username,
      phone: model.phone,
      avatar: model.avatar,
      firstName: model.firstName,
      lastName: model.lastName,
    );
  }

  @override
  Future<void> updateProfile(UpdateProfileRequest request) async {
    await remoteDatasource.updateProfile(request);
  }

  @override
  Future<List<MyAdEntity>> getMyAds() async {
    return await remoteDatasource.getMyAds();
  }

  @override
  Future<void> removeAd(int id) async {
    await remoteDatasource.removeAd(id);
  }
}
