import 'package:equatable/equatable.dart';

import '../../../search/domain/entities/filter_entity.dart';

class CreateAdEntity extends Equatable {
  final String title;
  final String description;
  final String price;
  final CategoryEntity? category;
  final String location;
  final List<String> imagePaths;
  final bool isNegotiable;

  const CreateAdEntity({
    this.title = '',
    this.description = '',
    this.price = '',
    this.category,
    this.location = '',
    this.imagePaths = const [],
    this.isNegotiable = false,
  });

  CreateAdEntity copyWith({
    String? title,
    String? description,
    String? price,
    CategoryEntity? category,
    String? location,
    List<String>? imagePaths,
    bool? isNegotiable,
  }) {
    return CreateAdEntity(
      title: title ?? this.title,
      description: description ?? this.description,
      price: price ?? this.price,
      category: category ?? this.category,
      location: location ?? this.location,
      imagePaths: imagePaths ?? this.imagePaths,
      isNegotiable: isNegotiable ?? this.isNegotiable,
    );
  }

  @override
  List<Object?> get props => [
    title,
    description,
    price,
    category,
    location,
    imagePaths,
    isNegotiable,
  ];
}
