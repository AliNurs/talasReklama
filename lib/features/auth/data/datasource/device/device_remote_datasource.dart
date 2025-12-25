import 'package:dio/dio.dart';
import 'package:talas_jarnama/core/error/exceptions.dart';
import 'package:talas_jarnama/features/auth/domain/entities/device/device_entity.dart';

abstract class DeviceRemoteDataSource {
  Future<void> registerDevice(DeviceEntity device);
  Future<void> unregisterDevice(String token);
}

class DeviceRemoteDataSourceImpl implements DeviceRemoteDataSource {
  final Dio dio;

  DeviceRemoteDataSourceImpl({required this.dio});

  @override
  Future<void> registerDevice(DeviceEntity device) async {
    try {
      await dio.post(
        'https://www.talasreklama.com/phone/devices/register',
        data: {
          'token': device.token,
          'device_type': device.deviceType,
        },
        options: Options(contentType: Headers.jsonContentType),
      );
    } on DioException catch (e) {
      throw ServerException(
        message: e.response?.data?.toString() ?? 'Ошибка регистрации устройства',
      );
    }
  }

  @override
  Future<void> unregisterDevice(String token) async {
    try {
      await dio.delete(
        'https://www.talasreklama.com/phone/devices/unregister',
        data: {'token': token},
        options: Options(contentType: Headers.jsonContentType),
      );
    } on DioException catch (e) {
      throw ServerException(
        message: e.response?.data?.toString() ?? 'Ошибка удаления устройства',
      );
    }
  }
}