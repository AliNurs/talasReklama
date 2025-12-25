class CategoryEntity {
  final String name;
  final bool isSelected;

  CategoryEntity({required this.name, this.isSelected = false});

  CategoryEntity copyWith({bool? isSelected}) {
    return CategoryEntity(
      name: name,
      isSelected: isSelected ?? this.isSelected,
    );
  }
}
