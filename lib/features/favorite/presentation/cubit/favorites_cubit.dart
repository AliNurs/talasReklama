import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:talas_jarnama/features/favorite/domain/entities/favorite_entity.dart';
import 'package:talas_jarnama/features/favorite/presentation/cubit/favorites_state.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  FavoritesCubit() : super(FavoritesInitial());

  Future<void> loadFavorites() async {
    emit(FavoritesLoading());

    await Future.delayed(const Duration(milliseconds: 800));

    final List<FavoriteEntity> mockItems = [
      FavoriteEntity(
        id: '1',
        imageUrl:
            'https://andpro.ru/upload/iblock/428/HP_ProBook_G8_ZBook_G7_600_340.png',
        title: 'Удобный диван без повреждений, чистый...',
        price: '7 599 KGS',
        oldPrice: '10 599',
      ),
      FavoriteEntity(
        id: '2',
        imageUrl:
            'https://andpro.ru/upload/iblock/428/HP_ProBook_G8_ZBook_G7_600_340.png',
        title: 'Частный репетитор по математике для 9-11',
        price: '450 KGS',
      ),
      FavoriteEntity(
        id: '3',
        imageUrl:
            'https://andpro.ru/upload/iblock/428/HP_ProBook_G8_ZBook_G7_600_340.png',
        title: 'Квартира в аренду в центре города',
        price: '30 000 KGS',
      ),
      FavoriteEntity(
        id: '4',
        imageUrl:
            'https://andpro.ru/upload/iblock/428/HP_ProBook_G8_ZBook_G7_600_340.png',
        title: 'Планшет Apple iPad Air 11 M2 (2024)',
        price: '38 000 KGS',
      ),
      FavoriteEntity(
        id: '5',
        imageUrl:
            'https://andpro.ru/upload/iblock/428/HP_ProBook_G8_ZBook_G7_600_340.png',
        title: 'Планшет Apple iPad Air 11 M2 (2024)',
        price: '33 000 KGS',
      ),
      FavoriteEntity(
        id: '6',
        imageUrl:
            'https://andpro.ru/upload/iblock/428/HP_ProBook_G8_ZBook_G7_600_340.png',
        title: 'Планшет Apple iPad Air 11 M2 (2024)',
        price: '36 000 KGS',
      ),
      FavoriteEntity(
        id: '7',
        imageUrl:
            'https://andpro.ru/upload/iblock/428/HP_ProBook_G8_ZBook_G7_600_340.png',
        title: 'Планшет Apple iPad Air 11 M2 (2024)',
        price: '38 00 KGS',
      ),
    ];

    if (mockItems.isEmpty) {
      emit(FavoritesEmpty());
    } else {
      emit(FavoritesLoaded(mockItems));
    }
  }

  Future<void> clearFavorites() async {
    emit(FavoritesLoaded([]));
    emit(FavoritesEmpty());
  }

  void removeItem(String id) {
    if (state is FavoritesLoaded) {
      final current = state as FavoritesLoaded;
      final updated = current.items.where((item) => item.id != id).toList();
      if (updated.isEmpty) {
        emit(FavoritesEmpty());
      } else {
        emit(FavoritesLoaded(updated));
      }
    }
  }
}
