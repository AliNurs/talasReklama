// part 'home_state.freezed.dart';

// lib/features/home/presentation/cubit/home_state.dart
abstract class HomeState {}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final List<String> ads; // Кийин бул жерге String эмес, AdEntity келет
  HomeLoaded(this.ads);
}

class HomeError extends HomeState {
  final String message;
  HomeError(this.message);
}

class HomeEmpty extends HomeState {}
