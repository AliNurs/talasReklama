import 'package:talas_jarnama/features/basket/domain/entities/basket_entity.dart';

abstract class BasketState {}

class BasketInitial extends BasketState {}

class BasketLoading extends BasketState {}

class BasketLoaded extends BasketState {
  final List<BasketEntity> items;

  BasketLoaded(this.items);
}

class BasketRefreshing extends BasketState {
  final List<BasketEntity> items;

  BasketRefreshing(this.items);
}

class BasketEmpty extends BasketState {}

class BasketError extends BasketState {
  final String message;
  BasketError(this.message);
}
