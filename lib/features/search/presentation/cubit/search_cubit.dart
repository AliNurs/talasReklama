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
    CategoryEntity(name: 'Транспорт'),
    CategoryEntity(name: 'Электроника'),
    CategoryEntity(name: 'Одежда и обувь'),
    CategoryEntity(name: 'Мебель'),
    CategoryEntity(name: 'Недвижимость'),
    CategoryEntity(name: 'Услуги'),
    CategoryEntity(name: 'Работа'),
  ];
  List<CategoryEntity> _appliedFilters = [];

  SearchCubit()
    : super(SearchInitial(['Машины', 'Домик для собак', 'Ёлка для дома'], ));

  void onSearchChanged(String query) {
    if (query.trim().isEmpty) {
      emit(SearchInitial(_recentSearches));
    } else {
      _performSearch(query.trim());
    }
  }

  void _performSearch(String query) async {
    emit(SearchLoading());

    await Future.delayed(const Duration(milliseconds: 800));

    List<SearchItemEntity> results = [];
    if (query.toLowerCase().contains('машин')) {
      results = List.generate(
        6,
        (i) => SearchItemEntity(
          id: 'm$i',
          imageUrl:
              'https://andpro.ru/upload/iblock/428/HP_ProBook_G8_ZBook_G7_600_340.png',
          title: 'Автомобиль в отличном состоянии $i',
          price: '510 c',
          description: 'Сдаётся офисное помещение в центре...',
        ),
      );
    } else {
      results = List.generate(
        4,
        (i) => SearchItemEntity(
          id: 's$i',
          imageUrl:
              'https://andpro.ru/upload/iblock/428/HP_ProBook_G8_ZBook_G7_600_340.png',
          title: 'Офисное помещение №${i + 1}',
          price: '510 c',
          description:
              'Сдаётся офисное помещение в центре... Просторный офис с ремонтом...',
        ),
      );
    }

    if (results.isEmpty) {
      emit(SearchEmpty(query));
    } else {
      emit(SearchLoaded(results, query));
      if (!_recentSearches.contains(query)) {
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

      emit(SearchInitial(_recentSearches));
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
