import 'package:talas_jarnama/features/auth/domain/entities/login/login_entity.dart';
import 'package:talas_jarnama/features/auth/domain/entities/login/login_responce_entity.dart';
import 'package:talas_jarnama/features/auth/domain/entities/login/reset_password_entity.dart';
import 'package:talas_jarnama/features/auth/domain/entities/register/register_entity.dart';
import 'package:talas_jarnama/features/auth/domain/entities/register/send_code_entity.dart';
import 'package:talas_jarnama/features/auth/domain/entities/register/verify_code_entity.dart';

abstract class AuthRepository {
  Future<LoginResponseEntity> register(RegisterEntity entity);

  Future<void> logout();
  Future<void> sendCode(SendCodeEntity entity);
  Future<void> verifyCode(VerifyCodePhoneEntity entity);
  Future<void> resetPassword(ResetPasswordEntity entity);
  Future<LoginResponseEntity> login(LoginEntity entity);
}
