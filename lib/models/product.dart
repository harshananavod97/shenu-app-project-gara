/// Represents a beauty product available in the store.
class Product {
  final String id;
  final String name;
  final String brand;
  final String category;
  final double price;
  final String description;
  final String imageUrl; // optional network URL; empty -> placeholder shown
  final int stock;
  final double rating;

  Product({
    required this.id,
    required this.name,
    required this.brand,
    required this.category,
    required this.price,
    required this.description,
    this.imageUrl = '',
    this.stock = 0,
    this.rating = 0.0,
  });

  bool get inStock => stock > 0;

  Product copyWith({
    String? name,
    String? brand,
    String? category,
    double? price,
    String? description,
    String? imageUrl,
    int? stock,
    double? rating,
  }) {
    return Product(
      id: id,
      name: name ?? this.name,
      brand: brand ?? this.brand,
      category: category ?? this.category,
      price: price ?? this.price,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      stock: stock ?? this.stock,
      rating: rating ?? this.rating,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'brand': brand,
        'category': category,
        'price': price,
        'description': description,
        'imageUrl': imageUrl,
        'stock': stock,
        'rating': rating,
      };

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json['id'] as String,
        name: json['name'] as String,
        brand: (json['brand'] as String?) ?? '',
        category: json['category'] as String,
        price: (json['price'] as num).toDouble(),
        description: (json['description'] as String?) ?? '',
        imageUrl: (json['imageUrl'] as String?) ?? '',
        stock: (json['stock'] as num?)?.toInt() ?? 0,
        rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      );
}
