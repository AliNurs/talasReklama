import 'package:dartz/dartz.dart';
import 'package:talas_jarnama/core/error/failures.dart';
import 'package:talas_jarnama/features/auth/domain/repositories/device/device_repository.dart';

class UnregisterDeviceUseCase {
  final DeviceRepository repository;

  UnregisterDeviceUseCase(this.repository);

  Future<Either<Failure, Unit>> call(String token) {
    return repository.unregisterDevice(token);
  }
}
