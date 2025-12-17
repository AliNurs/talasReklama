import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:talas_jarnama/features/auth/domain/entities/favorites/favorite_entity.dart';
import 'package:talas_jarnama/features/auth/presentation/bloc/favorites/favorites_state.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  FavoritesCubit() : super(FavoritesInitial());

  Future<void> loadFavorites() async {
    emit(FavoritesLoading());

    await Future.delayed(const Duration(milliseconds: 800));

    final List<FavoriteEntity> mockItems = [
      FavoriteEntity(
        id: '1',
        imageUrl:
            'https://img.freepik.com/free-photo/closeup-scarlet-macaw-from-side-view-scarlet-macaw-closeup-head_488145-3540.jpg?semt=ais_hybrid&w=740&q=80',
        title: 'Удобный диван без повреждений, чистый...',
        price: '7 599 KGS',
        oldPrice: '10 599',
      ),
      FavoriteEntity(
        id: '2',
        imageUrl:
            'https://img.freepik.com/free-photo/closeup-scarlet-macaw-from-side-view-scarlet-macaw-closeup-head_488145-3540.jpg?semt=ais_hybrid&w=740&q=80',
        title: 'Частный репетитор по математике для 9-11',
        price: '450 KGS',
      ),
      FavoriteEntity(
        id: '3',
        imageUrl:
            'https://img.freepik.com/free-photo/closeup-scarlet-macaw-from-side-view-scarlet-macaw-closeup-head_488145-3540.jpg?semt=ais_hybrid&w=740&q=80',
        title: 'Квартира в аренду в центре города',
        price: '30 000 KGS',
      ),
      FavoriteEntity(
        id: '4',
        imageUrl:
            'https://img.freepik.com/free-photo/closeup-scarlet-macaw-from-side-view-scarlet-macaw-closeup-head_488145-3540.jpg?semt=ais_hybrid&w=740&q=80',
        title: 'Планшет Apple iPad Air 11 M2 (2024)',
        price: '38 000 KGS',
      ),
      FavoriteEntity(
        id: '5',
        imageUrl:
            'https://img.freepik.com/free-photo/closeup-scarlet-macaw-from-side-view-scarlet-macaw-closeup-head_488145-3540.jpg?semt=ais_hybrid&w=740&q=80',
        title: 'Планшет Apple iPad Air 11 M2 (2024)',
        price: '33 000 KGS',
      ),
      FavoriteEntity(
        id: '6',
        imageUrl:
            'https://img.freepik.com/free-photo/closeup-scarlet-macaw-from-side-view-scarlet-macaw-closeup-head_488145-3540.jpg?semt=ais_hybrid&w=740&q=80',
        title: 'Планшет Apple iPad Air 11 M2 (2024)',
        price: '36 000 KGS',
      ),
      FavoriteEntity(
        id: '7',
        imageUrl:
            'https://img.freepik.com/free-photo/closeup-scarlet-macaw-from-side-view-scarlet-macaw-closeup-head_488145-3540.jpg?semt=ais_hybrid&w=740&q=80',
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
