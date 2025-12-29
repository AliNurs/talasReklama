import 'package:freezed_annotation/freezed_annotation.dart';

part 'ad_entity.freezed.dart';

@freezed
abstract class AdEntity with _$AdEntity {
  const factory AdEntity({
    required int id,
    required String title,
    required String description,
    required String price,
    required int category,
    required String? categoryName,
    required String? location,
    required String? status,
    required DateTime? createdAt,
    required int? imageCount,
    required List<dynamic?> images,
    required bool isFavorite,
  }) = _AdEntity;
}
