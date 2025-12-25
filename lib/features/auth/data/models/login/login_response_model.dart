import 'package:talas_jarnama/features/auth/domain/entities/login/login_responce_entity.dart';

class LoginResponseModel extends LoginResponseEntity {
  LoginResponseModel({required super.access, required super.refresh});

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    return LoginResponseModel(access: json['access'], refresh: json['refresh']);
  }
}
