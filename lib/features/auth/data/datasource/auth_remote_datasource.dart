

import 'package:dio/dio.dart';
import 'package:talas_jarnama/features/auth/data/models/auth_register_model.dart';

class AuthRemoteDataSource {
  final Dio dio = Dio();

  Future<void> register(AuthRegisterModel model) async {
    await dio.post(
      'auth/register/', 
      data: model.toJson(),
    );
  }
}
