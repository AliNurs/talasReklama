// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'basket_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BasketDto _$BasketDtoFromJson(Map<String, dynamic> json) => _BasketDto(
  id: (json['id'] as num).toInt(),
  announcement: BasketAnnouncementDto.fromJson(
    json['announcement'] as Map<String, dynamic>,
  ),
  createdAt: json['created_at'] as String,
  userId: (json['user_id'] as num).toInt(),
);

Map<String, dynamic> _$BasketDtoToJson(_BasketDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'announcement': instance.announcement,
      'created_at': instance.createdAt,
      'user_id': instance.userId,
    };

_BasketAnnouncementDto _$BasketAnnouncementDtoFromJson(
  Map<String, dynamic> json,
) => _BasketAnnouncementDto(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  description: json['description'] as String,
  price: json['price'] as String,
  category: (json['category'] as num).toInt(),
  categoryName: json['category_name'] as String,
  location: json['location'] as String,
  createdAt: json['created_at'] as String,
  status: json['status'] as String,
  images: (json['images'] as List<dynamic>).map((e) => e as String).toList(),
  user: BasketUserDto.fromJson(json['user'] as Map<String, dynamic>),
);

Map<String, dynamic> _$BasketAnnouncementDtoToJson(
  _BasketAnnouncementDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'description': instance.description,
  'price': instance.price,
  'category': instance.category,
  'category_name': instance.categoryName,
  'location': instance.location,
  'created_at': instance.createdAt,
  'status': instance.status,
  'images': instance.images,
  'user': instance.user,
};

_BasketUserDto _$BasketUserDtoFromJson(Map<String, dynamic> json) =>
    _BasketUserDto(
      id: (json['id'] as num).toInt(),
      phone: json['phone'] as String?,
      avatar: json['avatar'] as String?,
      tgUsername: json['tg_username'] as String?,
    );

Map<String, dynamic> _$BasketUserDtoToJson(_BasketUserDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'phone': instance.phone,
      'avatar': instance.avatar,
      'tg_username': instance.tgUsername,
    };
