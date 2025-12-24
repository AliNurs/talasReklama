import 'package:dio/dio.dart';

class VerifyCodeRemoteDatasource {
  final Dio dio;

  VerifyCodeRemoteDatasource({required this.dio});

  Future<void> verifyCode({required String phone, required String code}) async {
    await dio.post('phone/verify-code/', data: {'phone': phone, 'code': code});
  }
}
