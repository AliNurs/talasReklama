import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:talas_jarnama/features/details/domain/entities/ad_detail_entity.dart';

part 'ad_detail_dto.freezed.dart';
part 'ad_detail_dto.g.dart';

@freezed
abstract class AdDetailDto with _$AdDetailDto {
  const AdDetailDto._();

  const factory AdDetailDto({
    required int id,
    required String title,
    required String description,
    required String price,
    @JsonKey(name: 'category') required int categoryId,
    @JsonKey(name: 'category_name') String? categoryName,
    String? location,
    @JsonKey(name: 'created_at') String? createdAt,
    String? status,
    List<DetailImageDto>? images,
    ContactDto? contacts,
  }) = _AdDetailDto;

  factory AdDetailDto.fromJson(Map<String, dynamic> json) =>
      _$AdDetailDtoFromJson(json);

  AdDetailEntity toEntity() {
    return AdDetailEntity(
      id: id,
      title: title,
      description: description,
      price: price,
      categoryId: categoryId,
      categoryName: categoryName,
      location: location,
      createdAt: createdAt,
      status: status,
      images: images?.map((e) => e.toEntity()).toList(),
      contacts: contacts?.toEntity(),
    );
  }
}

@freezed
abstract class DetailImageDto with _$DetailImageDto {
  const DetailImageDto._();

  const factory DetailImageDto({required int id, required String url}) =
      _DetailImageDto;

  factory DetailImageDto.fromJson(Map<String, dynamic> json) =>
      _$DetailImageDtoFromJson(json);

  DetailImageEntity toEntity() {
    return DetailImageEntity(id: id, url: url);
  }
}

@freezed
abstract class ContactDto with _$ContactDto {
  const ContactDto._();

  const factory ContactDto({
    @JsonKey(name: 'user_name') String? userName,
    @JsonKey(name: 'updated_at') String? updatedAt,
  }) = _ContactDto;

  factory ContactDto.fromJson(Map<String, dynamic> json) =>
      _$ContactDtoFromJson(json);

  ContactEntity toEntity() {
    return ContactEntity(userName: userName, updatedAt: updatedAt);
  }
}
