class Product {
  final String name;
  final String brand;
  final double price;
  final String image;
  final String gender;

  Product({
    required this.name,
    required this.brand,
    required this.price,
    required this.image,
    required this.gender,
  });

  factory Product.fromMap(Map<String, dynamic> data) {
    return Product(
      name: data['name'] ?? '',
      brand: data['brand'] ?? 'Unknown',
      price: (data['price'] ?? 0).toDouble(),
      image: data['image'] ?? '',
      gender: data['gender'] ?? 'Unisex',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'brand': brand,
      'price': price,
      'image': image,
      'gender': gender,
    };
  }
}
