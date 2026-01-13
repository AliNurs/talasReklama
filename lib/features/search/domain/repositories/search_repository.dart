import '../../../home/domain/entities/ad_entity.dart';
import '../entities/filter_entity.dart';

abstract class SearchRepository {
  Future<List<AdEntity>> searchAds({String? query, int? categoryId});
  Future<List<CategoryEntity>> getCategories();
}
