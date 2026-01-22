import '../../domain/entities/create_ad_entity.dart';
import '../../domain/repo/create_ad_repository.dart';
import '../datasource/create_ad_remote_datasource.dart';
import '../models/create_ad_request.dart';

class CreateAdRepositoryImpl implements CreateAdRepository {
  final CreateAdRemoteDataSource remoteDataSource;

  CreateAdRepositoryImpl({required this.remoteDataSource});

  @override
  Future<void> createAd(CreateAdEntity entity) async {
    final request = CreateAdRequest(
      title: entity.title,
      description: entity.description,
      price: entity.price,
      categoryId: entity.category?.id ?? 0,
      location: entity.location,
      isNegotiable: entity.isNegotiable,
    );

    await remoteDataSource.createAd(request, entity.imagePaths);
  }
}
