import 'package:dartz/dartz.dart';
import 'package:talas_jarnama/core/error/failures.dart';
import 'package:talas_jarnama/features/auth/domain/entities/device/device_entity.dart';
import 'package:talas_jarnama/features/auth/domain/repositories/device/device_repository.dart';

class RegisterDeviceUseCase {
  final DeviceRepository repository;

  RegisterDeviceUseCase(this.repository);

  Future<Either<Failure, Unit>> call(DeviceEntity device) async {
    return await repository.registerDevice(device);
  }
}
