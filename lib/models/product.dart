class Product {
  final int id;
  final String title;
  final String description;
  final double price;
  final String thumbnail;
  final String category;
  final double rating;
  final int stock;
  final String? brand;

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.thumbnail,
    required this.category,
    required this.rating,
    required this.stock,
    this.brand,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json["id"] ?? 0,
      title: json["title"] ?? "",
      description: json["description"] ?? "",
      price: (json["price"] as num?)?.toDouble() ?? 0,
      thumbnail: json["thumbnail"] ?? "",
      category: json["category"] ?? "-",
      rating: (json["rating"] as num?)?.toDouble() ?? 0,
      stock: (json["stock"] as num?)?.toInt() ?? 0,
      brand: json["brand"],
    );
  }
}
