import 'package:freezed_annotation/freezed_annotation.dart';

part 'ad_entity.freezed.dart';

@freezed
abstract class AdEntity with _$AdEntity {
  const factory AdEntity({
    // required String id,
    // required String title,
    // required String description,
    // required int price,
    // required String imageUrl,
    // required String authorName,
    // required String authorAvatarUrl,
    // required String phone,
    // required bool isFavorite,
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
    required bool? isFavorite,
    required List<dynamic?> images,
  }) = _AdEntity;
}
