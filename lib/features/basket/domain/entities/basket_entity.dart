class BasketEntity {
  final String id;
  final String imageUrl;
 
  final String title;
  final String price;
  final String? oldPrice;
  final String? discount;

  const BasketEntity({
    required this.id,
    required this.imageUrl,
    required this.title,
    required this.price,
    this.oldPrice,
    this.discount,
    
  });
  BasketEntity copyWith({
    String? id,
    String? imageUrl,
    String? title,
    String? price,
    String? oldPrice,
    String? discount,
  }) {
    return BasketEntity(
      id: id ?? this.id,
      imageUrl: imageUrl ?? this.imageUrl,
      title: title ?? this.title,
      price: price ?? this.price,
      oldPrice: oldPrice ?? this.oldPrice,
      discount: discount ?? this.discount,
     
    );
  }
}
