import 'package:talas_jarnama/features/auth/data/datasource/login/login_remote_datasource.dart';
import 'package:talas_jarnama/features/auth/data/datasource/login/reset_password_remote_datasource.dart';
import 'package:talas_jarnama/features/auth/data/datasource/register/auth_local_datasource.dart';
import 'package:talas_jarnama/features/auth/data/datasource/register/auth_remote_datasource.dart';
import 'package:talas_jarnama/features/auth/data/datasource/register/send_code_remote_datasource.dart';
import 'package:talas_jarnama/features/auth/data/datasource/register/verify_code_remote_datasource.dart';
import 'package:talas_jarnama/features/auth/data/models/login/login_model.dart';
import 'package:talas_jarnama/features/auth/data/models/login/reset_password_model.dart';
import 'package:talas_jarnama/features/auth/data/models/register/auth_register_model.dart';
import 'package:talas_jarnama/features/auth/data/models/register/send_code_model.dart';
import 'package:talas_jarnama/features/auth/domain/entities/login/login_entity.dart';
import 'package:talas_jarnama/features/auth/domain/entities/login/login_responce_entity.dart';
import 'package:talas_jarnama/features/auth/domain/entities/login/reset_password_entity.dart';
import 'package:talas_jarnama/features/auth/domain/entities/register/register_entity.dart';
import 'package:talas_jarnama/features/auth/domain/entities/register/send_code_entity.dart';
import 'package:talas_jarnama/features/auth/domain/entities/register/verify_code_entity.dart';
import 'package:talas_jarnama/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final SendCodeRemoteDatasource sendCodeRemote;
  final VerifyCodeRemoteDatasource verifyCodeRemote;
  final AuthRemoteDataSource authRemote;
  final AuthLocalDataSource local;
  final LoginRemoteDataSource remote;
  final ResetPasswordRemoteDataSource resetPasswordRemote;

  AuthRepositoryImpl({
    required this.sendCodeRemote,
    required this.verifyCodeRemote,
    required this.authRemote,
    required this.local,
    required this.remote,
    required this.resetPasswordRemote,
  });

  @override
  Future<void> sendCode(SendCodeEntity entity) async {
    await local.savePhone(entity.phone);
    await sendCodeRemote.sendcode(SendCodeModel(phone: entity.phone));
  }

  @override
  Future<void> verifyCode(VerifyCodePhoneEntity entity) async {
    await verifyCodeRemote.verifyCode(phone: entity.phone, code: entity.code);
  }

  @override
  Future<LoginResponseEntity> register(RegisterEntity entity) async {
    final model = AuthRegisterModel(
      phone: entity.phone,
      password: entity.password,
      firstName: entity.firstName,
      lastName: entity.lastName,
    );

    final response = await authRemote.register(model);

    await local.saveToken(response.access);
    await local.saveRefreshToken(response.refresh);

    return response;
  }

  @override
  Future<void> logout() async {
    await local.clear();
  }

  @override
  Future<void> resetPassword(ResetPasswordEntity entity) async {
    final model = ResetPasswordModel(
      phone: entity.phone,
      newPassword: entity.newPassword,
    );

    await resetPasswordRemote.resetPassword(model);
  }

  @override
  Future<LoginResponseEntity> login(LoginEntity entity) async {
    final model = LoginModel(phone: entity.phone, password: entity.password);

    final response = await remote.login(model);

    await local.saveToken(response.access);
    await local.saveRefreshToken(response.refresh);

    return response;
  }
}
