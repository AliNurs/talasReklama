// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_ad_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateAdDto _$CreateAdDtoFromJson(Map<String, dynamic> json) => _CreateAdDto(
  title: json['title'] as String,
  description: json['description'] as String,
  price: json['price'] as String,
  category: (json['category'] as num).toInt(),
  location: json['location'] as String,
  imagePaths: (json['images'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$CreateAdDtoToJson(_CreateAdDto instance) =>
    <String, dynamic>{
      'title': instance.title,
      'description': instance.description,
      'price': instance.price,
      'category': instance.category,
      'location': instance.location,
      'images': instance.imagePaths,
    };
