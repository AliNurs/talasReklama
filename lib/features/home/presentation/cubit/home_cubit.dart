import 'package:flutter_bloc/flutter_bloc.dart';

import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());

  Future<void> fetchAds() async {
    // 1. Абал Loading'ге өткөндө AppBar автоматтык түрдө жоголот
    emit(HomeLoading());

    try {
      // Серверден маалымат алуу (имитация)
      await Future.delayed(const Duration(seconds: 2));
      // Маалыматтар келди
      List<String> ads = List.generate(10, (index) => "Ad $index");
      // List<String> ads = [];

      if (ads.isEmpty) {
        emit(HomeEmpty());
      } else {
        // 2. Абал Loaded болгондо AppBar кайра пайда болот
        emit(HomeLoaded(ads));
      }
    } catch (e) {
      emit(HomeError("Произошла ошибка при загрузке информации."));
    }
  }
}
