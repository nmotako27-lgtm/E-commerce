class OrderList {
  final String productName;
  final String brand;
  final String price;
  final String status;
  final String imageUrl;

  OrderList({
    required this.productName,
    required this.brand,
    required this.price,
    required this.status,
    required this.imageUrl,
  });

  factory OrderList.fromMap(Map<String, dynamic> data) {
    return OrderList(
      productName: data['productName'] ?? 'Unknown',
      brand: data['brand'] ?? '',
      price: (data['price'] ?? '0').toString(),
      status: data['status'] ?? 'pending',
      imageUrl: data['image'] ?? 'https://images.unsplash.com/photo-1680292783974-a9a336c10366?w=700&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTZ8fGhvb2RpZXxlbnwwfHwwfHx8MA%3D%3D',
    );
  }
}
