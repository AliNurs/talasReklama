import 'package:talas_jarnama/features/auth/data/models/auth_register_model.dart';

abstract class AuthRepository {
  Future<void> register(AuthRegisterModel model);
}
