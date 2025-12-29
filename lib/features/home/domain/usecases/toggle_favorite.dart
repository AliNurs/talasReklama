import 'dart:developer';

import '../repositories/ads_repository.dart';

class ToggleFavorite {
  final AdsRepository repository;

  ToggleFavorite(this.repository);

  Future<void> call(int adId, bool isFavorite) {
    log("Usecase adId: $adId, isFavorite: $isFavorite");
    return repository.toggleFavorite(adId, isFavorite);
  }
}
