class Seller {
  final String id;
  final String name;
  final String phone;
  final String city;
  final String email;
  final bool isSeller;

  Seller({
    required this.id,
    required this.name,
    required this.phone,
    required this.city,
    required this.email,
    this.isSeller = true,
  });

  factory Seller.fromJson(Map<String, dynamic> json) {
    return Seller(
      id: json['id'] as String,
      name: json['name'] as String,
      phone: json['phone'] as String,
      city: json['city'] as String,
      email: json['email'] as String,
      isSeller: json['isSeller'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'city': city,
      'email': email,
      'isSeller': isSeller,
    };
  }
}
