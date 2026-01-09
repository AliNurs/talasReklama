import 'dart:developer';

import 'package:talas_jarnama/features/details/data/datasource/details_remote_datasource.dart';
import 'package:talas_jarnama/features/details/domain/entities/ad_detail_entity.dart';
import 'package:talas_jarnama/features/details/domain/repositories/details_repository.dart';

class DetailsRepositoryImpl implements DetailsRepository {
  final DetailsRemoteDataSource remoteDataSource;

  DetailsRepositoryImpl({required this.remoteDataSource});

  @override
  Future<AdDetailEntity> getAdDetails(int id) async {
    log("DetailsRepositoryImpl: ${remoteDataSource.getAdDetails}");
    final dto = await remoteDataSource.getAdDetails(id);
    log("DetailsRepositoryImpl: $dto");
    return dto.toEntity();
  }
}
