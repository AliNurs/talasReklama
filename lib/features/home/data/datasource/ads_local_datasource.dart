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

// Mok dannye
// class AdsLocalSource {
//   List<AdEntity> _items = [
//   AdEntity(
//     id: 1,
//     title: 'Сдаётся офисное помещение в це...',
//     description: 'Просторный офис с ремонтом, подходит...',
//     price: '510',
//     category: 2,
//     categoryName: 'Офисное помещение',
//     createdAt: DateTime.now(),
//     location: 'Бишкек',
//     status: 'активен',
//     images: [],
//     imageCount: 3,
//     isFavorite: false,

//     // imageUrl: 'https://picsum.photos/600/600?1',
//     // authorName: 'Айгуль',
//     // authorAvatarUrl: 'https://i.pravatar.cc/100?img=5',
//     // phone: '+996700000000',
//     // isFavorite: false,
//   ),
//   AdEntity(
//     id: 2,
//     title: 'Сдаётся офисное помещение в це...',
//     description: 'Просторный офис с ремонтом, подходит...',
//     price: '545',
//     category: 2,

//     categoryName: 'Офисное помещение',
//     createdAt: DateTime.now(),
//     location: 'Бишкек',
//     status: 'активен',
//     images: [],
//     imageCount: 3,
//     isFavorite: true,
//     // imageUrl: 'https://picsum.photos/600/600?2',
//     // authorName: 'Нурбек',
//     // authorAvatarUrl: 'https://i.pravatar.cc/100?img=12',
//     // phone: '+996555000000',
//     // isFavorite: true,
//   ),
//   AdEntity(
//     id: 3,
//     title: 'Сдаётся офисное  помещение в це...',
//     description: 'Просторный офисное помещениеоф, подходит...',
//     price: '50',
//     category: 3,
//     categoryName: 'Офисное помещение',
//     createdAt: DateTime.now(),
//     location: 'Бишкек',
//     status: 'активен',
//     images: [],
//     imageCount: 3,
//     isFavorite: false,

//     // imageUrl: 'https://picsum.photos/600/600?2',
//     // authorName: 'Нурc',
//     // authorAvatarUrl: 'https://i.pravatar.cc/100?img=12',
//     // phone: '+996555000000',
//     // isFavorite: true,
//   ),
// ];

// Future<List<AdEntity>> getAds() async => _items;

// Future<List<AdEntity>> toggleFavorite(String id) async {
//   _items = _items
//       .map((e) => e.id == id ? e.copyWith(location: e.location) : e)
//       .toList();
//   // _items = _items
//   //     .map((e) => e.id == id ? e.copyWith(isFavorite: !e.isFavorite) : e)
//   //     .toList();
//   return _items;
// }
// }
