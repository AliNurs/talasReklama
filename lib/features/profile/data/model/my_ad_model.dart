import 'package:talas_jarnama/features/profile/domain/entity/my_ad_entity.dart';

class MyAdModel extends MyAdEntity {
  MyAdModel({
    required super.id,
    required super.title,
    required super.description,
    required super.price,
    required super.status,
    required super.images,
  });

  factory MyAdModel.fromJson(Map<String, dynamic> json) {
    return MyAdModel(
      id: json['id'],
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      price: json['price'] ?? '',
      status: json['status'] ?? '',
      images: List<String>.from(json['images'] ?? []),
    );
  }
}
