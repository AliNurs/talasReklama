class AdModel {
  final int id;
  final String title;
  final String description;
  final String price;
  final int category;
  final String categoryName;
  final String? location;
  final String createdAt;
  // 1. БУЛ ЖЕР СӨЗСҮЗ List<dynamic>? БОЛУШУ КЕРЕК
  final List<dynamic>? images;
  final int imageCount;

  AdModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.category,
    required this.categoryName,
    this.location,
    required this.createdAt,
    // 2. КОНСТРУКТОРДО ДА ТИПИ ТУУРА КЕЛҮҮСҮ ШАРТ
    this.images,
    required this.imageCount,
  });

  factory AdModel.fromJson(Map<String, dynamic> json) {
    return AdModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      price: json['price'] != null
          ? double.parse(json['price'].toString()).toInt().toString()
          : '0',
      category: json['category'] ?? 0,
      categoryName: json['category_name'] ?? '',
      location: json['location'],
      createdAt: json['created_at'] ?? '',
      // 3. JSON'дон тизме катары кабыл алабыз
      images: json['images'] as List<dynamic>?,
      imageCount: json['image_count'] ?? 0,
    );
  }
}
