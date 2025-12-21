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
  FavoriteEntity copyWith({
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
}
