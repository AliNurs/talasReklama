import 'package:talas_jarnama/features/auth/domain/entities/login_entity.dart';
import 'package:talas_jarnama/features/auth/domain/entities/register_entity.dart';
import 'package:talas_jarnama/features/auth/domain/entities/send_code_entity.dart';
import 'package:talas_jarnama/features/auth/domain/entities/verify_code_entity.dart';

abstract class AuthRepository {
  Future<void> register(RegisterEntity entity);
  Future<void> login(LoginEntity entity);
  Future<void> logout();
  Future<void> sendCode(SendCodeEntity entity);
  Future<void> verifyCode(VerifyCodePhoneEntity entity);
}
