import 'package:talas_jarnama/features/profile/data/model/update_profile_request.dart';
import 'package:talas_jarnama/features/profile/domain/entity/profile_entity.dart';
import 'package:talas_jarnama/features/profile/domain/entity/update_profile_entity.dart';
import 'package:talas_jarnama/features/profile/domain/repository/profile_repository.dart';

class UpdateProfileUsecase {
  final ProfileRepository repository;

  UpdateProfileUsecase({required this.repository});

  Future<void> call(UpdateProfileRequest request) async {
    await repository.updateProfile(request);
  }
}
