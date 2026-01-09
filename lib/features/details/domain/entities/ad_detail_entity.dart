import 'package:freezed_annotation/freezed_annotation.dart';

part 'ad_detail_entity.freezed.dart';

@freezed
abstract class AdDetailEntity with _$AdDetailEntity {
  const factory AdDetailEntity({
    required int id,
    required String title,
    required String description,
    required String price,
    required int categoryId,
    String? categoryName,
    String? location,
    String? createdAt,
    String? status,
    List<DetailImageEntity>? images,
    ContactEntity? contacts,
  }) = _AdDetailEntity;
}

@freezed
abstract class DetailImageEntity with _$DetailImageEntity {
  const factory DetailImageEntity({required int id, required String url}) =
      _DetailImageEntity;
}

@freezed
abstract class ContactEntity with _$ContactEntity {
  const factory ContactEntity({String? userName, String? updatedAt}) =
      _ContactEntity;
}
