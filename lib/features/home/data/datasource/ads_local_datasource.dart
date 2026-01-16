import 'package:shared_preferences/shared_preferences.dart';

abstract class AdsLocalDataSource {
  Future<Set<int>> getFavoriteIds();
  Future<void> toggleFavorite(int adId);
}

class AdsLocalDataSourceImpl implements AdsLocalDataSource {
  static const _key = 'favorite_ads';

  @override
  Future<Set<int>> getFavoriteIds() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_key) ?? [];
    return list.map(int.parse).toSet();
  }

  @override
  Future<void> toggleFavorite(int adId) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = prefs.getStringList(_key)?.toSet() ?? {};

    final id = adId.toString();

    if (favorites.contains(id)) {
      favorites.remove(id);
    } else {
      favorites.add(id);
    }

    await prefs.setStringList(_key, favorites.toList());
  }
}
