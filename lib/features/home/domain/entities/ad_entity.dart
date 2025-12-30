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
    required String categoryName,
    required String location,
    required DateTime createdAt,
    required String status,
    required List<String> images,
    required int imageCount,
    required UserEntity user,
    required bool isFavorite,
  }) = _AdEntity;
}

@freezed
abstract class UserEntity with _$UserEntity {
  const factory UserEntity({
    required int id,
    required String phone,
    String? avatar,
    String? tgUsername,
  }) = _UserEntity;
}
