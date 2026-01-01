import 'package:dio/dio.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:talas_jarnama/injection_container.dart';
import 'package:talas_jarnama/features/auth/data/datasource/register/auth_local_datasource.dart';

class DeviceService {
  final Dio dio;
  final FirebaseMessaging messaging;

  DeviceService({required this.dio, required this.messaging});

  Future<void> sendTokenToBackend() async {
    final token = await messaging.getToken();
    if (token == null) return;

    print('////////////////////////FCM TOKEN: $token');

    final accessToken = await sl<AuthLocalDataSource>().getToken();

    try {
      final response = await dio.post(
        'https://www.talasreklama.com/phone/devices/register/',
        data: {'token': token, 'device_type': 'android'},
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            if (accessToken != null) 'Authorization': 'Bearer $accessToken',
          },
        ),
      );

      print('///////////////////Device registered: ${response.data}');
    } on DioException catch (e) {
      print(
        'xxxxxxxxxxxxx Failed to register device: ${e.response?.statusCode} ${e.response?.data}',
      );
    }
  }
}
