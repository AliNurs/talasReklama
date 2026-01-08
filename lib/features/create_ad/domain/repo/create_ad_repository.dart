import '../../domain/entities/create_ad_entity.dart';

abstract class CreateAdRepository {
  Future<void> createAd(CreateAdEntity entity);
}
