import 'package:talas_jarnama/features/profile/data/model/update_profile_request.dart';
import 'package:talas_jarnama/features/profile/domain/entity/my_ad_entity.dart';
import 'package:talas_jarnama/features/profile/domain/entity/profile_entity.dart';

abstract class ProfileRepository {
  Future<ProfileEntity> getProfile();
  Future<void> updateProfile(UpdateProfileRequest request);
  Future<List<MyAdEntity>> getMyAds();
  Future<void> removeAd(int id);
}
