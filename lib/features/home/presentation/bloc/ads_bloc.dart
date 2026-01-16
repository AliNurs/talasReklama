import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/ad_entity.dart';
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
          emit(const AdsState.error('Наверное, у вас проблема с связью'));
        }
      },

      favoriteToggled: (adId) async {
        final currentAds = state.whenOrNull(ready: (ads) => ads);
        if (currentAds == null) return;
        log("currentAds: ${currentAds.first.isFavorite}");
        final index = currentAds.indexWhere((ad) => ad.id == adId);
        if (index == -1) return;

        final oldAd = currentAds[index];
        log("oldAd: ${oldAd.isFavorite}");
        final newIsFavorite = !oldAd.isFavorite;

        final optimistic = List<AdEntity>.from(currentAds);
        optimistic[index] = oldAd.copyWith(isFavorite: newIsFavorite);
        log("optimistic: ${optimistic.first.isFavorite}");
        emit(AdsState.ready(optimistic));

        try {
          await toggleFavorite(adId, newIsFavorite!);
        } catch (_) {
          emit(AdsState.ready(currentAds));
        }
      },
    );
  }
}
