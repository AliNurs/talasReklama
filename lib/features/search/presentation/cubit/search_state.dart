

import 'package:talas_jarnama/features/search/domain/entities/filter_entity.dart';
import 'package:talas_jarnama/features/search/domain/entities/search_entity.dart';

abstract class SearchState {}

class SearchInitial extends SearchState {
  final List<String> recentSearches;
  SearchInitial(this.recentSearches);
}

class SearchLoading extends SearchState {}

class SearchLoaded extends SearchState {
  final List<SearchItemEntity> items;
  final String query;
  SearchLoaded(this.items, this.query);
}

class SearchEmpty extends SearchState {
  final String query;
  SearchEmpty(this.query);
}

class SearchFilterOpen extends SearchState {
  final List<CategoryEntity> categories;
  final int selectedCount;
  SearchFilterOpen(this.categories, this.selectedCount);
}