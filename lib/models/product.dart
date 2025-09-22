class Product {
  final String id;
  // final String brand;
  // final String title;
  final String? brand;
  final String? title;
  final int? reviews;

  final String name;
  final double price;
  final String imageUrl;
  final String category;
  final double rating;
  // final int reviews;
  final String? ecoImpact;
  final String description;
  final List<String>? features;
  final String? sustainability;
  final bool isEcoFriendly;
  final double carbonFootprint;
  final bool inStock;
  final int stockQuantity;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.category,
    required this.rating,
    this.ecoImpact,
    required this.description,
    this.features,
    this.sustainability,
    this.brand,
    this.title,
    this.reviews,
    this.isEcoFriendly = false,
    this.carbonFootprint = 0.0,
    this.inStock = true,
    this.stockQuantity = 0,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'imageUrl': imageUrl,
      'category': category,
      'rating': rating,
      'ecoImpact': ecoImpact,
      'description': description,
      'features': features,
      'sustainability': sustainability,
      'brand': brand,
      'title': title,
      'reviews': reviews,
      'isEcoFriendly': isEcoFriendly,
      'carbonFootprint': carbonFootprint,
      'inStock': inStock,
      'stockQuantity': stockQuantity,
    };
  }

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['name'],
      price: json['price'].toDouble(),
      imageUrl: json['imageUrl'],
      category: json['category'],
      rating: json['rating'].toDouble(),
      ecoImpact: json['ecoImpact'] ?? '',
      description: json['description'] ?? '',
      features: List<String>.from(json['features'] ?? []),
      sustainability: json['sustainability'] ?? '',
      brand: json['brand'] ?? '',
      title: json['title'] ?? '',
      reviews: json['reviews'] ?? 0,
      isEcoFriendly: json['isEcoFriendly'] ?? false,
      carbonFootprint: json['carbonFootprint']?.toDouble() ?? 0.0,
      inStock: json['inStock'] ?? true,
      stockQuantity: json['stockQuantity'] ?? 0,
    );
  }
}
