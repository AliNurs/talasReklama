import 'package:talas_jarnama/features/details/domain/entities/ad_detail_entity.dart';
import 'package:talas_jarnama/features/details/domain/repositories/details_repository.dart';

class GetAdDetails {
  final DetailsRepository repository;

  GetAdDetails(this.repository);

  Future<AdDetailEntity> call(int id) {
    return repository.getAdDetails(id);
  }
}
