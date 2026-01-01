import 'package:talas_jarnama/features/profile/data/datasource/profile_remote_datasource.dart';
import 'package:talas_jarnama/features/profile/domain/entity/profile_entity.dart';
import 'package:talas_jarnama/features/profile/domain/repository/profile_repository.dart';
import 'package:talas_jarnama/features/profile/data/model/update_profile_request.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDatasource remoteDatasource;

  ProfileRepositoryImpl(this.remoteDatasource);

  @override
  Future<ProfileEntity> getProfile() async {
    final model = await remoteDatasource.getProfile();
    return ProfileEntity(
      username: model.username,
      phone: model.phone,
      avatar: model.avatar,
    );
  }

  Future<void> updateProfile(UpdateProfileRequest request) async {
    await remoteDatasource.updateProfile(request);
  }
}
