// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ad_detail_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AdDetailDtoImpl _$$AdDetailDtoImplFromJson(Map<String, dynamic> json) =>
    _$AdDetailDtoImpl(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      description: json['description'] as String,
      price: json['price'] as String,
      categoryId: (json['category'] as num).toInt(),
      categoryName: json['category_name'] as String?,
      location: json['location'] as String?,
      createdAt: json['created_at'] as String?,
      status: json['status'] as String?,
      images: (json['images'] as List<dynamic>?)
          ?.map((e) => DetailImageDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      contacts: json['contacts'] == null
          ? null
          : ContactDto.fromJson(json['contacts'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$AdDetailDtoImplToJson(_$AdDetailDtoImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'price': instance.price,
      'category': instance.categoryId,
      'category_name': instance.categoryName,
      'location': instance.location,
      'created_at': instance.createdAt,
      'status': instance.status,
      'images': instance.images,
      'contacts': instance.contacts,
    };

_$DetailImageDtoImpl _$$DetailImageDtoImplFromJson(Map<String, dynamic> json) =>
    _$DetailImageDtoImpl(
      id: (json['id'] as num).toInt(),
      url: json['url'] as String,
    );

Map<String, dynamic> _$$DetailImageDtoImplToJson(
  _$DetailImageDtoImpl instance,
) => <String, dynamic>{'id': instance.id, 'url': instance.url};

_$ContactDtoImpl _$$ContactDtoImplFromJson(Map<String, dynamic> json) =>
    _$ContactDtoImpl(
      userName: json['user_name'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$$ContactDtoImplToJson(_$ContactDtoImpl instance) =>
    <String, dynamic>{
      'user_name': instance.userName,
      'updated_at': instance.updatedAt,
    };
