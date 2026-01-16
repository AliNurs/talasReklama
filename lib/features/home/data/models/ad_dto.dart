import '../../domain/entities/ad_entity.dart';

class AdDto {
  final int id;
  final String title;
  final String description;
  final String price;
  final int category;
  final String categoryName;
  final String location;
  final DateTime createdAt;
  final String status;
  final List<String> images;
  final int imageCount;
  final UserDto user;
  final bool isFavorite;

  AdDto({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.category,
    required this.categoryName,
    required this.location,
    required this.createdAt,
    required this.status,
    required this.images,
    required this.imageCount,
    required this.user,
    required this.isFavorite,
  });

  factory AdDto.fromJson(Map<String, dynamic> json) {
    return AdDto(
      id: json['id'],
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      price: json['price'] ?? '',
      category: json['category'] ?? 0,
      categoryName: json['category_name'] ?? '',
      location: json['location'] ?? '',
      status: json['status'] ?? '',
      images: List<String>.from(json['images'] ?? []),
      createdAt: DateTime.parse(json['created_at']),
      imageCount: json['image_count'] ?? 0,
      user: UserDto.fromJson(json['user']),
      isFavorite: json['is_favorited'] ?? false,
    );
  }

  AdEntity toEntity() {
    return AdEntity(
      id: id,
      title: title,
      description: description,
      price: price,
      category: category,
      categoryName: categoryName,
      location: location,
      createdAt: createdAt,
      status: status,
      images: images,
      imageCount: imageCount,
      user: user.toEntity(),
      isFavorite: isFavorite,
    );
  }
}

class UserDto {
  final int id;
  final String phone;
  final String? avatar;
  final String? tgUsername;

  UserDto({
    required this.id,
    required this.phone,
    this.avatar,
    this.tgUsername,
  });

  factory UserDto.fromJson(Map<String, dynamic> json) {
    return UserDto(
      id: json['id'],
      phone: json['phone'] ?? '',
      avatar: json['avatar'],
      tgUsername: json['tg_username'],
    );
  }

  UserEntity toEntity() {
    return UserEntity(
      id: id,
      phone: phone,
      avatar: avatar,
      tgUsername: tgUsername,
    );
  }
}
