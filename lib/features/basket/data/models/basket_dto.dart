import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:talas_jarnama/features/basket/domain/entities/basket_entity.dart';

part 'basket_dto.freezed.dart';
part 'basket_dto.g.dart';

@freezed
abstract class BasketDto with _$BasketDto {
  const BasketDto._();

  const factory BasketDto({
    required int id,
    @JsonKey(name: 'announcement') required BasketAnnouncementDto announcement,
    @JsonKey(name: 'created_at') required String createdAt,
    @JsonKey(name: 'user_id') required int userId,
  }) = _BasketDto;

  factory BasketDto.fromJson(Map<String, dynamic> json) =>
      _$BasketDtoFromJson(json);

  BasketEntity toEntity() {
    return BasketEntity(
      id: announcement.id,
      basketId: id,
      title: announcement.title,
      description: announcement.description,
      price: announcement.price,
      imageUrl: announcement.images.isNotEmpty ? announcement.images.first : '',
      location: announcement.location,
      createdAt: announcement.createdAt,
      userPhone: announcement.user.phone,
    );
  }
}

@freezed
abstract class BasketAnnouncementDto with _$BasketAnnouncementDto {
  const factory BasketAnnouncementDto({
    required int id,
    required String title,
    required String description,
    required String price,
    @JsonKey(name: 'category') required int category,
    @JsonKey(name: 'category_name') required String categoryName,
    required String location,
    @JsonKey(name: 'created_at') required String createdAt,
    required String status,
    required List<String> images,
    @JsonKey(name: 'user') required BasketUserDto user,
  }) = _BasketAnnouncementDto;

  factory BasketAnnouncementDto.fromJson(Map<String, dynamic> json) =>
      _$BasketAnnouncementDtoFromJson(json);
}

@freezed
abstract class BasketUserDto with _$BasketUserDto {
  const factory BasketUserDto({
    required int id,
    String? phone,
    String? avatar,
    @JsonKey(name: 'tg_username') String? tgUsername,
  }) = _BasketUserDto;

  factory BasketUserDto.fromJson(Map<String, dynamic> json) =>
      _$BasketUserDtoFromJson(json);
}
