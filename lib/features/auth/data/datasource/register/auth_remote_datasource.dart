import 'dart:developer';

import 'package:dio/dio.dart';

import '../../models/register/auth_register_model.dart';
import '../../models/register/auth_register_response_model.dart';

class AuthRemoteDataSource {
  final Dio dio;

  AuthRemoteDataSource({required this.dio});

  Future<AuthRegisterResponseModel> register(AuthRegisterModel model) async {
    final response = await dio.post('auth/register/', data: model.toJson());
    log("Register phone ${model.phone}");
    log("Register password ${model.password}");
    log("Register firstName ${model.firstName}");
    log("Register lastName ${model.lastName}");
    return AuthRegisterResponseModel.fromJson(response.data);
  }
}
