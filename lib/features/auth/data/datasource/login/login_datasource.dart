import 'package:dio/dio.dart';
import 'package:talas_jarnama/features/auth/data/models/login/login_model.dart';
import 'package:talas_jarnama/features/auth/data/models/login/login_response_model.dart';

abstract class LoginRemoteDataSource {
  Future<LoginResponseModel> login(LoginModel model);
}

class LoginRemoteDataSourceImpl implements LoginRemoteDataSource {
  final Dio dio;

  LoginRemoteDataSourceImpl({required this.dio});

  @override
  Future<LoginResponseModel> login(LoginModel model) async {
    final response = await dio.post('/auth/login/', data: model.toJson());

    return LoginResponseModel.fromJson(response.data);
  }
}
