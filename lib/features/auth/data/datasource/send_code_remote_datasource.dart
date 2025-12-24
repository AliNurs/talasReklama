import 'package:dio/dio.dart';
import 'package:talas_jarnama/features/auth/data/models/send_code_model.dart';

class SendCodeRemoteDatasource {
  final Dio dio;

  SendCodeRemoteDatasource({required this.dio});

  // Бул жерде AuthRegisterModel эмес, RegisterPhoneModel болушу керек
  Future<void> sendcode(SendCodeModel model) async {
    await dio.get('phone/send-code/', data: model.toJson());
  }
}
