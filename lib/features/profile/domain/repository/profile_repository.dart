import 'package:talas_jarnama/features/profile/data/model/update_profile_request.dart';
import 'package:talas_jarnama/features/profile/domain/entity/profile_entity.dart';

abstract class ProfileRepository {
  Future<ProfileEntity> getProfile();
  Future<void> updateProfile(UpdateProfileRequest request);
}
