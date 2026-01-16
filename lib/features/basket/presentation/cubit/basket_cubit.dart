import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:talas_jarnama/features/basket/data/repositories/basket_repository.dart';
import 'package:talas_jarnama/features/basket/presentation/cubit/basket_state.dart';

class BasketCubit extends Cubit<BasketState> {
  final BasketRepository repository;

  BasketCubit({required this.repository}) : super(BasketInitial());

  // Future<void> loadBasket() async {
  //   emit(BasketLoading());
  //   try {
  //     final items = await repository.getBasket();
  //     log("BasketCubit items: ${items.first}");
  //     if (items.isEmpty) {
  //       emit(BasketEmpty());
  //     } else {
  //       emit(BasketLoaded(items));
  //     }
  //   } catch (e) {
  //     emit(BasketEmpty());
  //   }
  // }

Future<void> loadBasket({bool isRefresh = false}) async {
  if (isRefresh && state is BasketLoaded) {
    emit(BasketRefreshing((state as BasketLoaded).items));
  } else {
    emit(BasketLoading());
  }

  final items = await repository.getBasket();

  if (items.isEmpty) {
    emit(BasketEmpty());
  } else {
    emit(BasketLoaded(items));
  }
}

  Future<void> clearFavorites() async {
    if (state is BasketLoaded) {
      final currentItems = (state as BasketLoaded).items;
      emit(BasketLoading());
      try {
        await Future.wait(
          currentItems.map((e) => repository.removeFromBasket(e.id)),
        );
        emit(BasketEmpty());
      } catch (e) {
        emit(BasketLoaded(currentItems));
      }
    }
  }

  Future<void> removeItem(int adId) async {
    if (state is BasketLoaded) {
      final current = state as BasketLoaded;
      final updated = current.items.where((item) => item.id != adId).toList();
      if (updated.isEmpty) {
        emit(BasketEmpty());
      } else {
        emit(BasketLoaded(updated));
      }

      try {
        await repository.removeFromBasket(adId);
      } catch (e) {
        emit(current);
      }
    }
  }
}
