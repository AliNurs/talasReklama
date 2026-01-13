import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:talas_jarnama/features/profile/domain/usecases/get_my_ads_usecase.dart';
import 'package:talas_jarnama/features/profile/domain/usecases/remove_ad_usecase.dart';

import 'my_ads_state.dart';

class MyAdsCubit extends Cubit<MyAdsState> {
  final GetMyAdsUseCase getMyAdsUseCase;
  final RemoveAdUseCase removeAdUseCase;

  MyAdsCubit(this.getMyAdsUseCase, this.removeAdUseCase)
    : super(const MyAdsState());

  Future<void> loadMyAds() async {
    emit(state.copyWith(status: MyAdsStatus.loading));

    try {
      final ads = await getMyAdsUseCase();
      if (ads.isEmpty) {
        emit(state.copyWith(status: MyAdsStatus.empty, ads: []));
      } else {
        emit(state.copyWith(status: MyAdsStatus.success, ads: ads));
      }
    } catch (e) {
      emit(
        state.copyWith(status: MyAdsStatus.error, errorMessage: e.toString()),
      );
    }
  }

  Future<bool> deleteAd(int id) async {
    try {
      await removeAdUseCase(id);
      await loadMyAds();
      return true;
    } catch (e) {
      emit(
        state.copyWith(status: MyAdsStatus.error, errorMessage: e.toString()),
      );
      return false;
    }
  }
}
