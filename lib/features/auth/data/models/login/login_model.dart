import 'package:talas_jarnama/features/auth/domain/entities/login/login_entity.dart';

class LoginModel extends LoginEntity {
  LoginModel({required super.phone, required super.password});

  Map<String, dynamic> toJson() {
    return {"phone": phone, "password": password};
  }
}
