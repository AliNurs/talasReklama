import '../../../home/domain/entities/ad_entity.dart';
import '../repositories/search_repository.dart';

class SearchAdsUseCase {
  final SearchRepository repository;

  SearchAdsUseCase(this.repository);

  Future<List<AdEntity>> call({String? query, int? categoryId}) {
    return repository.searchAds(query: query, categoryId: categoryId);
  }
}
