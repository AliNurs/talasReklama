import 'package:dartz/dartz.dart';
import 'package:talas_jarnama/core/error/failures.dart';
import 'package:talas_jarnama/features/auth/domain/entities/device/device_entity.dart';

abstract class DeviceRepository {
  Future<Either<Failure, Unit>> registerDevice(DeviceEntity device);
  Future<Either<Failure, Unit>> unregisterDevice(String token);
}
