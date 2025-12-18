import 'package:talas_jarnama/features/favorite/domain/entities/favorite_entity.dart';

abstract class SearchState {}

class SearchInitial extends SearchState {}

class SearchLoading extends SearchState {}

class SearchLoaded extends SearchState {
  final List<FavoriteEntity> results;
  final List<String> recentSearches;
  final List<String> selectedCategories;

  SearchLoaded(
    this.results,
    this.recentSearches, {
    this.selectedCategories = const [],
  });
}
