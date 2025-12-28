import 'dart:developer';

import 'package:dio/dio.dart';

import '../models/auth_register_model.dart';

class AuthRemoteDataSource {
  final Dio dio;

  AuthRemoteDataSource({required this.dio});

  Future<void> register(AuthRegisterModel model) async {
    await dio.post('auth/register/', data: model.toJson());
    log('AuthRegisterModel saved: $model');
  }
}
