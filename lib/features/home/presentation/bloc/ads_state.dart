import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/ad_entity.dart';

part 'ads_state.freezed.dart';

@freezed
class AdsState with _$AdsState {
  const factory AdsState.loading() = _Loading;
  const factory AdsState.ready(List<AdEntity> ads) = _Ready;
  const factory AdsState.error(String message) = _Error;
}
