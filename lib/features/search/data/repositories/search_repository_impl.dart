import '../../../home/domain/entities/ad_entity.dart';
import '../../domain/entities/filter_entity.dart';
import '../../domain/repositories/search_repository.dart';
import '../datasource/search_remote_datasource.dart';

class SearchRepositoryImpl implements SearchRepository {
  final SearchRemoteDataSource remoteDataSource;

  SearchRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<AdEntity>> searchAds({String? query, int? categoryId}) async {
    final models = await remoteDataSource.searchAds(
      query: query,
      categoryId: categoryId,
    );
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<List<CategoryEntity>> getCategories() async {
    final models = await remoteDataSource.getCategories();
    return models.map((m) => m.toEntity()).toList();
  }
}
