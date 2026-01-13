import 'dart:async';
import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:talas_jarnama/features/search/domain/entities/filter_entity.dart';
import 'package:talas_jarnama/features/search/presentation/cubit/search_state.dart';

import '../../domain/usecases/get_categories_usecase.dart';
import '../../domain/usecases/search_ads_usecase.dart';

class SearchCubit extends Cubit<SearchState> {
  final SearchAdsUseCase searchAdsUseCase;
  final GetCategoriesUseCase getCategoriesUseCase;

  final List<String> _recentSearches = [
    'Машины',
    'Домик для собак',
    'Ёлка для дома',
  ];

  List<CategoryEntity> _allCategories = [];

  List<CategoryEntity> _appliedFilters = [];
  String _currentQuery = "";
  Timer? _searchDebounce;

  SearchCubit({
    required this.searchAdsUseCase,
    required this.getCategoriesUseCase,
  }) : super(SearchInitial(['Машины', 'Домик для собак', 'Ёлка для дома'])) {
    _loadCategories();
  }

  Future<void> _loadCategories() async {
    try {
      _allCategories = await getCategoriesUseCase();
    } catch (e) {
     
    }
  }

  void onSearchChanged(String query) {
    _currentQuery = query.trim();

    if (_currentQuery.isEmpty) {
      _appliedFilters = [];
      emit(SearchInitial(_recentSearches));
      return;
    }

    if (_currentQuery.length < 3 && _appliedFilters.isEmpty) {
    
    }

    _searchDebounce?.cancel();
    _searchDebounce = Timer(const Duration(seconds: 3), () {
      _performSearch(_currentQuery);
    });
  }



  void _performSearch(String query) async {
    _searchDebounce?.cancel(); 

    emit(SearchLoading());

    final categoryId = _appliedFilters.isNotEmpty
        ? _appliedFilters.first.id
        : null;

    log(
      'REQUEST PARAMS: q=$query, category=$categoryId',
    ); 

    try {
      final results = await searchAdsUseCase(
        query: query,
        categoryId: categoryId,
      );

      if (results.isEmpty && query.isNotEmpty) {
        emit(SearchEmpty(query));
      } else if (results.isEmpty && query.isEmpty && _appliedFilters.isEmpty) {
        emit(SearchInitial(_recentSearches));
      } else {
        emit(SearchLoaded(results, query));

        if (query.isNotEmpty && !_recentSearches.contains(query)) {
          _recentSearches.insert(0, query);
          if (_recentSearches.length > 10) _recentSearches.removeLast();
        }
      }
    } catch (e) {
      emit(SearchEmpty(query));
    }
  }

  void openFilter() {
    final categoriesWithSelection = _allCategories.map((category) {
      final wasSelected = _appliedFilters.any(
        (filter) => filter.id == category.id,
      );
      return category.copyWith(isSelected: wasSelected);
    }).toList();

    final count = categoriesWithSelection.where((c) => c.isSelected).length;
    emit(SearchFilterOpen(categoriesWithSelection, count));
  }

  void toggleCategory(int id) {
    if (state is SearchFilterOpen) {
      final current = state as SearchFilterOpen;
      final updated = current.categories.map((c) {
        return c.id == id
            ? c.copyWith(isSelected: !c.isSelected)
            : c.copyWith(isSelected: false);
      }).toList();
      final count = updated.where((c) => c.isSelected).length;
      emit(SearchFilterOpen(updated, count));
    }
  }


  void applyFilter() {
    if (state is SearchFilterOpen) {
      _searchDebounce?.cancel(); 

      final current = state as SearchFilterOpen;
      _appliedFilters = current.categories.where((c) => c.isSelected).toList();

      _performSearch(_currentQuery); 
    }
  }

  void clearRecent(String item) {
    _recentSearches.remove(item);
    emit(SearchInitial(List.from(_recentSearches)));
  }

  void clearAllRecent() {
    _recentSearches.clear();
    emit(SearchInitial([]));
  }

  @override
  Future<void> close() {
    _searchDebounce?.cancel();
    return super.close();
  }
}
