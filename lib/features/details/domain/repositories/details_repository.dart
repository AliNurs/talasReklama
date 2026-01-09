import 'package:talas_jarnama/features/details/domain/entities/ad_detail_entity.dart';

abstract class DetailsRepository {
  Future<AdDetailEntity> getAdDetails(int id);
}
