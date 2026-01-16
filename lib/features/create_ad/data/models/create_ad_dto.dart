import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/create_ad_entity.dart';

part 'create_ad_dto.freezed.dart';
part 'create_ad_dto.g.dart';

@freezed
abstract class CreateAdDto with _$CreateAdDto {
  const factory CreateAdDto({
    required String title,
    required String description,
    required String price,
    required int category,
    required String location,

    @JsonKey(name: 'images') required List<String> imagePaths,
  }) = _CreateAdDto;

  factory CreateAdDto.fromJson(Map<String, dynamic> json) =>
      _$CreateAdDtoFromJson(json);

  factory CreateAdDto.fromEntity(CreateAdEntity entity) {
    return CreateAdDto(
      title: entity.title,
      description: entity.description,
      price: entity.price,
      category: entity.category!.id,
      location: entity.location,
      imagePaths: entity.imagePaths,
    );
  }
}
