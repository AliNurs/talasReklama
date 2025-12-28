import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_ads.dart';
import '../../domain/usecases/toggle_favorite.dart';
import 'ads_event.dart';
import 'ads_state.dart';

class AdsBloc extends Bloc<AdsEvent, AdsState> {
  final GetAds getAds;
  final ToggleFavorite toggleFavorite;

  AdsBloc({required this.getAds, required this.toggleFavorite})
    : super(const AdsState.loading()) {
    on<AdsEvent>(_onEvent);
  }

  Future<void> _onEvent(AdsEvent event, Emitter<AdsState> emit) async {
    await event.when(
      started: () async {
        try {
          emit(const AdsState.loading());
          final ads = await getAds();
          emit(AdsState.ready(ads));
        } catch (_) {
          emit(const AdsState.error('Ошибка загрузки'));
        }
      },
      favoriteToggled: (adId) async {
        final updated = await toggleFavorite(adId);
        emit(AdsState.ready(updated));
      },
    );
  }
}

// class AdsState {
//   final List<AdEntity> ads;
//   final bool loading;

//   AdsState({
//     required this.ads,
//     required this.loading,
//   });

//   factory AdsState.initial() => AdsState(
//         ads: [],
//         loading: true,
//       );
// }

// class AdsCubit extends Cubit<AdsState> {
//   final GetAdsUseCase getAds;
//   final ToggleFavoriteUseCase toggleFavorite;

//   AdsCubit({
//     required this.getAds,
//     required this.toggleFavorite,
//   }) : super(AdsState.initial());

//   Future<void> loadAds() async {
//     final ads = await getAds();
//     emit(AdsState(ads: ads, loading: false));
//   }

//   Future<void> onFavoriteTap(String adId) async {
//     final ads = await toggleFavorite(adId);
//     emit(AdsState(ads: ads, loading: false));
//   }
// }
