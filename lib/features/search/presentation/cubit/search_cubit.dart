import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:talas_jarnama/features/favorite/domain/entities/favorite_entity.dart';
import 'package:talas_jarnama/features/search/presentation/cubit/search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit() : super(SearchInitial()) {
    _loadRecentSearches();
  }

  List<String> _selectedFilters = [];
  String _currentQuery = '';
  List<String> _recentSearches = [];

  // Категории для элементов (как в вашем коде)
  final Map<String, String> _itemCategories = {
    '1': 'Недвижимость',
    '2': 'Недвижимость',
    '3': 'Недвижимость',
    '4': 'Недвижимость',
    '5': 'Транспорт',
    '6': 'Электроника',
    '7': 'Мебель',
    '8': 'Недвижимость',
    '9': 'Электроника',
    '10': 'Транспорт',
    '11': 'Услуги',
    '12': 'Работа',
  };

  // Все элементы (как в вашем коде)
  final List<FavoriteEntity> _allItems = [
    FavoriteEntity(
      id: '1',
      imageUrl:
          'https://img.freepik.com/free-photo/modern-office-desk-with-laptop-coffee-notebook-generated-by-ai_188544-14796.jpg?w=740',
      title: 'Сдаётся офисное помещение с ремонтом, подходит для IT-компании',
      price: '510 000 KGS',
      oldPrice: '800 000 KGS',
    ),
    FavoriteEntity(
      id: '2',
      imageUrl:
          'https://img.freepik.com/free-photo/modern-office-desk-with-laptop-coffee-notebook-generated-by-ai_188544-14796.jpg?w=740',
      title: 'Офисное помещение в центре города',
      price: '510 000 KGS',
    ),
    FavoriteEntity(
      id: '3',
      imageUrl:
          'https://img.freepik.com/free-photo/modern-office-desk-with-laptop-coffee-notebook-generated-by-ai_188544-14796.jpg?w=740',
      title: 'Новый офис с отделкой под ключ',
      price: '510 000 KGS',
    ),
    FavoriteEntity(
      id: '4',
      imageUrl:
          'https://img.freepik.com/free-photo/luxury-car-interior-with-leather-seats-modern-design-generated-by-ai_188544-12347.jpg?w=740',
      title: 'Toyota Camry 2020 в отличном состоянии',
      price: '2 500 000 KGS',
    ),
    FavoriteEntity(
      id: '5',
      imageUrl:
          'https://img.freepik.com/free-photo/high-angle-desk-with-laptop-coffee-modern-office-generated-by-ai_188544-12348.jpg?w=740',
      title: 'MacBook Pro 16" M2 Pro 2023 новый',
      price: '150 000 KGS',
    ),
    // Добавьте ещё, если нужно
  ];

  Future<void> _loadRecentSearches() async {
    final prefs = await SharedPreferences.getInstance();
    _recentSearches =
        prefs.getStringList('recent_searches') ??
        ['Машины', 'Домик для собак', 'Ёлка для дома'];
    emit(
      SearchLoaded([], _recentSearches, selectedCategories: _selectedFilters),
    );
  }

  Future<void> _saveRecentSearches() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('recent_searches', _recentSearches);
  }

  void search(String query) {
    _currentQuery = query.trim();
    if (_currentQuery.isNotEmpty) {
      // Удаляем дубликат и добавляем в начало
      _recentSearches.removeWhere(
        (item) => item.toLowerCase() == _currentQuery.toLowerCase(),
      );
      _recentSearches.insert(0, _currentQuery);
      if (_recentSearches.length > 10) {
        _recentSearches.removeLast();
      }
      _saveRecentSearches();
    }

    if (_currentQuery.isEmpty) {
      emit(
        SearchLoaded([], _recentSearches, selectedCategories: _selectedFilters),
      );
      return;
    }

    final results = _filterResults(_currentQuery, _selectedFilters);
    emit(
      SearchLoaded(
        results,
        _recentSearches,
        selectedCategories: _selectedFilters,
      ),
    );
  }

  void applyFilters(List<String> selectedCategories) {
    _selectedFilters = selectedCategories;
    search(_currentQuery); // Применяем фильтры к текущему запросу
  }

  List<FavoriteEntity> _filterResults(String query, List<String> categories) {
    var results = _allItems.where((item) {
      return item.title.toLowerCase().contains(query.toLowerCase());
    }).toList();

    if (categories.isNotEmpty &&
        categories.length < _itemCategories.values.toSet().length) {
      results = results.where((item) {
        final itemCategory = _itemCategories[item.id];
        return itemCategory != null && categories.contains(itemCategory);
      }).toList();
    }

    return results;
  }
}
