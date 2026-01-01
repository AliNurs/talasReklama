import 'package:dartz/dartz.dart';
import 'package:talas_jarnama/core/error/exceptions.dart';
import 'package:talas_jarnama/core/error/failures.dart';
import 'package:talas_jarnama/features/auth/data/datasource/device/device_remote_datasource.dart';
import 'package:talas_jarnama/features/auth/data/models/device/device_model.dart';
import 'package:talas_jarnama/features/auth/domain/entities/device/device_entity.dart';
import 'package:talas_jarnama/features/auth/domain/repositories/device/device_repository.dart';

class DeviceRepositoryImpl implements DeviceRepository {
  final DeviceRemoteDataSource remoteDataSource;

  DeviceRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, Unit>> registerDevice(DeviceEntity entity) async {
    try {
      final model = DeviceModel.fromEntity(entity);
      await remoteDataSource.registerDevice(model);
      return const Right(unit);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } catch (e) {
      return Left(UnexpectedFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> unregisterDevice(String token) async {
    try {
      await remoteDataSource.unregisterDevice(token);
      return const Right(unit);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } catch (e) {
      return Left(UnexpectedFailure());
    }
  }
}
