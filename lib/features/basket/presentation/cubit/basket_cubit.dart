import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:talas_jarnama/features/basket/domain/entities/basket_entity.dart';
import 'package:talas_jarnama/features/basket/presentation/cubit/basket_state.dart';

class BasketCubit extends Cubit<BasketState> {
  BasketCubit() : super(BasketInitial());

  Future<void> loadBasket() async {
    emit(BasketLoading());

    await Future.delayed(const Duration(milliseconds: 800));

    final List<BasketEntity> mockItems = [
      BasketEntity(
        id: '1',
        imageUrl:
            'https://andpro.ru/upload/iblock/428/HP_ProBook_G8_ZBook_G7_600_340.png',
        title: 'Удобный диван без повреждений, чистый...',
        price: '7 599 KGS',
        oldPrice: '10 599',
      ),
      BasketEntity(
        id: '2',
        imageUrl:
            'https://andpro.ru/upload/iblock/428/HP_ProBook_G8_ZBook_G7_600_340.png',
        title: 'Частный репетитор по математике для 9-11',
        price: '450 KGS',
      ),
      BasketEntity(
        id: '3',
        imageUrl:
            'https://andpro.ru/upload/iblock/428/HP_ProBook_G8_ZBook_G7_600_340.png',
        title: 'Квартира в аренду в центре города',
        price: '30 000 KGS',
      ),
      BasketEntity(
        id: '4',
        imageUrl:
            'https://andpro.ru/upload/iblock/428/HP_ProBook_G8_ZBook_G7_600_340.png',
        title: 'Планшет Apple iPad Air 11 M2 (2024)',
        price: '38 000 KGS',
      ),
      BasketEntity(
        id: '5',
        imageUrl:
            'https://andpro.ru/upload/iblock/428/HP_ProBook_G8_ZBook_G7_600_340.png',
        title: 'Планшет Apple iPad Air 11 M2 (2024)',
        price: '33 000 KGS',
      ),
      BasketEntity(
        id: '6',
        imageUrl:
            'https://andpro.ru/upload/iblock/428/HP_ProBook_G8_ZBook_G7_600_340.png',
        title: 'Планшет Apple iPad Air 11 M2 (2024)',
        price: '36 000 KGS',
      ),
      BasketEntity(
        id: '7',
        imageUrl:
            'https://andpro.ru/upload/iblock/428/HP_ProBook_G8_ZBook_G7_600_340.png',
        title: 'Планшет Apple iPad Air 11 M2 (2024)',
        price: '38 00 KGS',
      ),
    ];

    if (mockItems.isEmpty) {
      emit(BasketEmpty());
    } else {
      emit(BasketLoaded(mockItems));
    }
  }

  Future<void> clearFavorites() async {
    emit(BasketLoaded([]));
    emit(BasketEmpty());
  }

  void removeItem(String id) {
    if (state is BasketLoaded) {
      final current = state as BasketLoaded;
      final updated = current.items.where((item) => item.id != id).toList();
      if (updated.isEmpty) {
        emit(BasketEmpty());
      } else {
        emit(BasketLoaded(updated));
      }
    }
  }
}
