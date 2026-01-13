import 'package:talas_jarnama/features/profile/domain/entity/my_ad_entity.dart';

enum MyAdsStatus { initial, loading, success, empty, error }

class MyAdsState {
  final MyAdsStatus status;
  final List<MyAdEntity> ads;
  final String? errorMessage;

  const MyAdsState({
    this.status = MyAdsStatus.initial,
    this.ads = const [],
    this.errorMessage,
  });

  MyAdsState copyWith({
    MyAdsStatus? status,
    List<MyAdEntity>? ads,
    String? errorMessage,
  }) {
    return MyAdsState(
      status: status ?? this.status,
      ads: ads ?? this.ads,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
