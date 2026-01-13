import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:talas_jarnama/features/basket/data/repositories/basket_repository.dart';
import 'package:talas_jarnama/features/basket/presentation/cubit/basket_state.dart';

class BasketCubit extends Cubit<BasketState> {
  final BasketRepository repository;

  BasketCubit({required this.repository}) : super(BasketInitial());

  Future<void> loadBasket() async {
    emit(BasketLoading());
    try {
      final items = await repository.getBasket();
      log("BasketCubit items: ${items.first}");
      if (items.isEmpty) {
        emit(BasketEmpty());
      } else {
        emit(BasketLoaded(items));
      }
    } catch (e) {
      // In case of error we can show empty or error state
      emit(BasketEmpty());
    }
  }

  Future<void> clearFavorites() async {
    if (state is BasketLoaded) {
      final currentItems = (state as BasketLoaded).items;
      emit(BasketLoading());
      try {
        // Deleting all items one by one as per API limitation
        await Future.wait(
          currentItems.map((e) => repository.removeFromBasket(e.id)),
        );
        emit(BasketEmpty());
      } catch (e) {
        emit(BasketLoaded(currentItems)); // Revert if failed
      }
    }
  }

  Future<void> removeItem(int adId) async {
    if (state is BasketLoaded) {
      final current = state as BasketLoaded;
      // Optimistically update UI
      final updated = current.items.where((item) => item.id != adId).toList();
      if (updated.isEmpty) {
        emit(BasketEmpty());
      } else {
        emit(BasketLoaded(updated));
      }

      try {
        await repository.removeFromBasket(adId);
      } catch (e) {
        // Revert on failure
        emit(current);
      }
    }
  }
}
