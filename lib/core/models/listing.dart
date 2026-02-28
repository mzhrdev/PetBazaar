class Listing {
  final String id;
  final String sellerId;
  final String category;
  final String breed;
  final double price;
  final String city;
  final String description;
  final String? imageUrl;
  final String status;

  Listing({
    required this.id,
    required this.sellerId,
    required this.category,
    required this.breed,
    required this.price,
    required this.city,
    required this.description,
    this.imageUrl,
    this.status = 'Pending',
  });

  factory Listing.fromJson(Map<String, dynamic> json) {
    return Listing(
      id: json['id'] as String,
      sellerId: json['sellerId'] as String,
      category: json['category'] as String,
      breed: json['breed'] as String,
      price: (json['price'] as num).toDouble(),
      city: json['city'] as String,
      description: json['description'] as String,
      imageUrl: json['imageUrl'] as String?,
      status: json['status'] as String? ?? 'Pending',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'sellerId': sellerId,
      'category': category,
      'breed': breed,
      'price': price,
      'city': city,
      'description': description,
      'imageUrl': imageUrl,
      'status': status,
    };
  }
}
