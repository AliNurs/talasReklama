import 'package:talas_jarnama/features/profile/data/model/profile_model.dart';

abstract class ProfileRemoteDatasource {
  Future<ProfileModel> getProfile();
}
