import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:talas_jarnama/features/search/domain/entities/filter_entity.dart';
import 'package:talas_jarnama/features/search/domain/entities/search_entity.dart';
import 'package:talas_jarnama/features/search/presentation/cubit/search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  final List<String> _recentSearches = [
    'Машины',
    'Домик для собак',
    'Ёлка для дома',
  ];

  final List<CategoryEntity> _allCategories = [
    CategoryEntity(id: 'Транспорт', name: 'Транспорт'),
    CategoryEntity(id: 'Недвижимость', name: 'Недвижимость'),
    CategoryEntity(id: 'Мебель', name: 'Мебель'),
    CategoryEntity(id: 'Электроника', name: 'Электроника'),
    CategoryEntity(id: 'Одежда и обувь', name: 'Одежда и обувь'),
    CategoryEntity(id: 'Услуги', name: 'Услуги'),
  ];

  List<CategoryEntity> _appliedFilters = [];
  String _currentQuery = "";

  SearchCubit()
    : super(SearchInitial(['Машины', 'Домик для собак', 'Ёлка для дома']));

  void onSearchChanged(String query) {
    _currentQuery = query.trim();

    if (_currentQuery.isEmpty) {
      _appliedFilters = [];
      emit(SearchInitial(_recentSearches));
      return;
    }

    if (_currentQuery.length < 3 && _appliedFilters.isEmpty) {
      emit(SearchEmpty(_currentQuery));
      return;
    }

    _performSearch(_currentQuery);
  }

  void _performSearch(String query) async {
    emit(SearchLoading());

    await Future.delayed(const Duration(milliseconds: 600));

    List<SearchItemEntity> results = [];

    if (query.isNotEmpty || _appliedFilters.isNotEmpty) {
      results = List.generate(8, (i) {
        return SearchItemEntity(
          id: 'id_$i',
          imageUrl:
              'https://andpro.ru/upload/iblock/428/HP_ProBook_G8_ZBook_G7_600_340.png',
          title: 'Сдаётся офисное помещение в центре Таласа',
          price: '${(i + 1) * 150} c',
          description:
              'Просторный офис с ремонтом, подходит для бизнеса или стартапа. ',
        );
      });
    }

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
  }

  void openFilter() {
    final categoriesWithSelection = _allCategories.map((category) {
      final wasSelected = _appliedFilters.any(
        (filter) => filter.name == category.name,
      );
      return category.copyWith(isSelected: wasSelected);
    }).toList();

    final count = categoriesWithSelection.where((c) => c.isSelected).length;
    emit(SearchFilterOpen(categoriesWithSelection, count));
  }

  void toggleCategory(String name) {
    if (state is SearchFilterOpen) {
      final current = state as SearchFilterOpen;
      final updated = current.categories.map((c) {
        return c.name == name ? c.copyWith(isSelected: !c.isSelected) : c;
      }).toList();
      final count = updated.where((c) => c.isSelected).length;
      emit(SearchFilterOpen(updated, count));
    }
  }

  void applyFilter() {
    if (state is SearchFilterOpen) {
      final current = state as SearchFilterOpen;
      _appliedFilters = current.categories.where((c) => c.isSelected).toList();

      if (_appliedFilters.isNotEmpty) {
        _currentQuery = _appliedFilters.first.name;
      }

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
}
