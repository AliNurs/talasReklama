import 'package:shared_preferences/shared_preferences.dart';

abstract class AdsLocalDataSource {
  Future<Set<String>> getFavoriteIds();
  Future<void> toggleFavorite(int adId);
}

class AdsLocalDataSourceImpl implements AdsLocalDataSource {
  static const _key = 'favorite_ads';

  @override
  Future<Set<String>> getFavoriteIds() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_key)?.toSet() ?? {};
  }

  @override
  Future<void> toggleFavorite(int adId) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = prefs.getStringList(_key)?.toSet() ?? {};

    if (favorites.contains(adId)) {
      favorites.remove(adId);
    } else {
      //todo favorites.add(adId);
      favorites.add(adId.toString());
    }

    await prefs.setStringList(_key, favorites.toList());
  }
}
