import 'dart:developer';

import 'package:talas_jarnama/features/auth/data/datasource/auth_local_datasource.dart';
import 'package:talas_jarnama/features/auth/data/datasource/auth_remote_datasource.dart';
import 'package:talas_jarnama/features/auth/data/datasource/send_code_remote_datasource.dart';
import 'package:talas_jarnama/features/auth/data/datasource/verify_code_remote_datasource.dart';
import 'package:talas_jarnama/features/auth/data/models/auth_register_model.dart';
import 'package:talas_jarnama/features/auth/data/models/send_code_model.dart';
import 'package:talas_jarnama/features/auth/domain/entities/login_entity.dart';
import 'package:talas_jarnama/features/auth/domain/entities/register_entity.dart';
import 'package:talas_jarnama/features/auth/domain/entities/send_code_entity.dart';
import 'package:talas_jarnama/features/auth/domain/entities/verify_code_entity.dart';
import 'package:talas_jarnama/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final SendCodeRemoteDatasource sendCodeRemote;
  final VerifyCodeRemoteDatasource verifyCodeRemote;
  final AuthRemoteDataSource authRemote;
  final AuthLocalDataSource local;

  AuthRepositoryImpl({
    required this.sendCodeRemote,
    required this.verifyCodeRemote,
    required this.authRemote,
    required this.local,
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
  Future<void> register(RegisterEntity entity) async {
    final model = AuthRegisterModel(
      phone: entity.phone,
      password: entity.password,
      firstName: entity.firstName,
      lastName: entity.lastName,
    );

    await authRemote.register(model);
    log('AuthRepoImpl saved: $model');
  }

  @override
  Future<void> login(LoginEntity entity) async {}

  @override
  Future<void> logout() async {
    await local.clear();
  }
}
