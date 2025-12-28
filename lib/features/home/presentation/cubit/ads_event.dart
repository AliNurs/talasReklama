import 'package:freezed_annotation/freezed_annotation.dart';

part 'ads_event.freezed.dart';

@freezed
class AdsEvent with _$AdsEvent {
  const factory AdsEvent.started() = _Started;
  const factory AdsEvent.favoriteToggled(String adId) = _FavoriteToggled;
}
