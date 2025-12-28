import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:talas_jarnama/features/home/data/repositories/home_repository.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final HomeRepository repository;

  HomeCubit(this.repository) : super(HomeInitial());

  Future<void> fetchAds() async {
    emit(HomeLoading());

    try {
      final ads = await repository.getAds();

      if (ads.isEmpty) {
        emit(HomeEmpty());
      } else {
        emit(HomeLoaded(ads));
      }
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }
}
