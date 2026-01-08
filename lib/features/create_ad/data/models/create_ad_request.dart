class CreateAdRequest {
  final String title;
  final String description;
  final String price;
  final int categoryId;
  final String location;

  CreateAdRequest({
    required this.title,
    required this.description,
    required this.price,
    required this.categoryId,
    this.location = '',
  });

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'price': price,
      'category': categoryId,
      'location': location,
    };
  }
}
