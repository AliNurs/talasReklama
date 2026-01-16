import 'package:talas_jarnama/features/auth/domain/entities/login/login_responce_entity.dart';

class AuthRegisterResponseModel extends LoginResponseEntity {
  AuthRegisterResponseModel({required super.access, required super.refresh});

  factory AuthRegisterResponseModel.fromJson(Map<String, dynamic> json) {
    final tokens = json['tokens'];
    return AuthRegisterResponseModel(
      access: tokens['access'],
      refresh: tokens['refresh'],
    );
  }
}
