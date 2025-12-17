class FavoriteEntity {
  final String id;
  final String imageUrl;
  final String title;
  final String price;
  final String? oldPrice;
  final String? discount;

  const FavoriteEntity({
    required this.id,
    required this.imageUrl,
    required this.title,
    required this.price,
    this.oldPrice,
    this.discount,
  });

  // ignore: non_constant_identifier_names
  FavoriteEntitycopyWith({
    String? id,
    String? imageUrl,
    String? title,
    String? price,
    String? oldPrice,
    String? discount,
  }) {
    return FavoriteEntity(
      id: id ?? this.id,
      imageUrl: imageUrl ?? this.imageUrl,
      title: title ?? this.title,
      price: price ?? this.price,
      oldPrice: oldPrice ?? this.oldPrice,
      discount: discount ?? this.discount,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FavoriteEntity &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}
