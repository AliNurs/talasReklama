class CategoryEntity {
  final String id;
  final String name; 
  final bool isSelected;

  CategoryEntity({
    required this.id,
    required this.name,
    this.isSelected = false,
  });

  CategoryEntity copyWith({bool? isSelected}) {
    return CategoryEntity(
      id: id,
      name: name,
      isSelected: isSelected ?? this.isSelected,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CategoryEntity &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}
