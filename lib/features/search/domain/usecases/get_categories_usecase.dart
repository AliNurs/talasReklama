import '../entities/filter_entity.dart';
import '../repositories/search_repository.dart';

class GetCategoriesUseCase {
  final SearchRepository repository;

  GetCategoriesUseCase(this.repository);

  Future<List<CategoryEntity>> call() {
    return repository.getCategories();
  }
}
