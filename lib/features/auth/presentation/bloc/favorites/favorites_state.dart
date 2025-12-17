import 'package:talas_jarnama/features/auth/domain/entities/favorites/favorite_entity.dart';

abstract class FavoritesState {}

class FavoritesInitial extends FavoritesState {}

class FavoritesLoading extends FavoritesState {}

class FavoritesLoaded extends FavoritesState {
  final List<FavoriteEntity> items;

  FavoritesLoaded(this.items);
}

class FavoritesEmpty extends FavoritesState {}

class FavoritesError extends FavoritesState {
  final String message;
  FavoritesError(this.message);
}
