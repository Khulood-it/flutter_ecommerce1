class Product {
  final String id;
  final String name;
  final String category;
  final String imageUrl;
  final double pricePerDay;
  final String description;

  Product({
    required this.id,
    required this.name,
    required this.category,
    required this.imageUrl,
    required this.pricePerDay,
    required this.description,
  });

  Product copyWith({
    String? id,
    String? name,
    String? category,
    String? imageUrl,
    double? pricePerDay,
    String? description,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      imageUrl: imageUrl ?? this.imageUrl,
      pricePerDay: pricePerDay ?? this.pricePerDay,
      description: description ?? this.description,
    );
  }

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'].toString(),
      name: json['title'] ?? json['name'] ?? 'Unknown Product',
      category: json['category'] ?? 'Gadgets',
      imageUrl: json['thumbnail'] ?? json['imageUrl'] ?? '',
      pricePerDay: (json['price'] as num).toDouble(),
      description: json['description'] ?? 'No description available',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': name,
      'category': category,
      'thumbnail': imageUrl,
      'price': pricePerDay,
      'description': description,
    };
  }
}
