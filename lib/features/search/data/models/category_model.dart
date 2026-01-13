import '../../domain/entities/filter_entity.dart';

class CategoryModel extends CategoryEntity {
  CategoryModel({required super.id, required super.name, super.isSelected});

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(id: json['id'], name: json['name']);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name};
  }

  CategoryEntity toEntity() {
    return CategoryEntity(id: id, name: name, isSelected: isSelected);
  }
}
