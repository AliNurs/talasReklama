import 'package:dio/dio.dart';
import 'package:talas_jarnama/core/constants/api_constants.dart';
import 'package:talas_jarnama/core/error/exceptions.dart';
import 'package:talas_jarnama/features/auth/data/models/device/device_model.dart';

abstract class DeviceRemoteDataSource {
  Future<void> registerDevice(DeviceModel device);
  Future<void> unregisterDevice(String token);
}

class DeviceRemoteDataSourceImpl implements DeviceRemoteDataSource {
  final Dio dio;

  DeviceRemoteDataSourceImpl({required this.dio});

  @override
  Future<void> registerDevice(DeviceModel device) async {
    try {
      final response = await dio.post(
        '${ApiConstants.deviceBaseUrl}register/',
        data: device.toJson(),

        options: Options(contentType: Headers.jsonContentType),
      );

      if (response.statusCode != 200 && response.statusCode != 201) {
        throw ServerException(
          message: 'Регистрация катасы: ${response.statusCode}',
        );
      }
    } on DioException catch (e) {
      throw ServerException(
        message:
            e.response?.data?.toString() ?? 'Түзмөктү катташтырууда ката кетти',
      );
    } catch (e) {
      throw ServerException(message: 'Күтүлбөгөн ката: ${e.toString()}');
    }
  }

  @override
  Future<void> unregisterDevice(String token) async {
    try {
      final response = await dio.delete(
        '${ApiConstants.deviceBaseUrl}unregister/', // Константаны колдондук
        data: {'token': token},

        options: Options(contentType: Headers.jsonContentType),
      );

      if (response.statusCode != 200 && response.statusCode != 204) {
        throw ServerException(message: 'Өчүрүү катасы: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw ServerException(
        message: e.response?.data?.toString() ?? 'Түзмөктү өчүрүүдө ката кетти',
      );
    } catch (e) {
      throw ServerException(message: 'Күтүлбөгөн ката: ${e.toString()}');
    }
  }
}
