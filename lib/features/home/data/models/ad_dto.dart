// import '../../domain/entities/ad_entity.dart';

// class AdDto {
//   final int id;
//   final String title;
//   final String description;
//   final int price;
//   final String image;
//   final String authorName;
//   final String authorAvatar;
//   final String phone;

//   AdDto({
//     required this.id,
//     required this.title,
//     required this.description,
//     required this.price,
//     required this.image,
//     required this.authorName,
//     required this.authorAvatar,
//     required this.phone,
//   });

//   factory AdDto.fromJson(Map<String, dynamic> json) {
//     return AdDto(
//       id: json['id'],
//       title: json['title'] ?? '',
//       description: json['description'] ?? '',
//       price: json['price'] ?? 0,
//       image: json['image'] ?? '',
//       authorName: json['author_name'] ?? '',
//       authorAvatar: json['author_avatar'] ?? '',
//       phone: json['phone'] ?? '',
//     );
//   }

//   /// Маппинг DTO → Entity (Clean Architecture)
//   AdEntity toEntity() {
//     return AdEntity(
//       id: id.toString(),
//       title: title,
//       description: description,
//       price: price,
//       imageUrl: image,
//       authorName: authorName,
//       authorAvatarUrl: authorAvatar,
//       phone: phone,
//       isFavorite: false, // сервер пока не знает о локальных избранных
//     );
//   }
// }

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
  final List<dynamic> images;
  final int imageCount;

  AdDto({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.category,
    required this.categoryName,
    required this.location,
    required this.status,
    required this.images,
    required this.createdAt,
    required this.imageCount,
  });

  factory AdDto.fromJson(Map<String, dynamic> json) {
    return AdDto(
      id: json['id'],
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      price: (json['price'] ?? ''),
      category: json['category'] ?? 0,
      categoryName: json['category_name'] ?? '',
      location: json['location'] ?? '',
      status: json['status'] ?? '',
      images: json['images'] ?? [],
      createdAt: DateTime.parse(json['created_at']),
      imageCount: json['image_count'] ?? 0,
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
      status: status,
      images: images,
      createdAt: createdAt,
      imageCount: imageCount,
      isFavorite: false,
    );
  }
}
