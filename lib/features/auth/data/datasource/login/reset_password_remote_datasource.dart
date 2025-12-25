import 'package:dio/dio.dart';
import 'package:talas_jarnama/features/auth/data/models/login/reset_password_model.dart';

abstract class ResetPasswordRemoteDataSource {
  Future<void> resetPassword(ResetPasswordModel model);
}

class ResetPasswordRemoteDataSourceImpl
    implements ResetPasswordRemoteDataSource {
  final Dio dio;

  ResetPasswordRemoteDataSourceImpl({required this.dio});

  @override
  Future<void> resetPassword(ResetPasswordModel model) async {
    await dio.post('auth/setpassword/', data: model.toJson());
  }
}
