import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_app/core/models/product_model.dart';

class ProductService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<List<Product>> getProducts() {
    return _firestore
        .collection('products')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data();
        return Product(
          name: data['name'] ?? '',
          brand: data['brand'] ?? 'Unknown',
          price: (data['price'] ?? 0).toDouble(),
          image: data['image'] ?? '',
          gender: data['gender'] ?? 'Unisex',
        );
      }).toList();
    });
  }

  Future<void> addProduct(Product product) async {
    await _firestore.collection('products').add({
      'name': product.name,
      'brand': product.brand,
      'price': product.price,
      'image': product.image,
      'gender': product.gender,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> seedProducts() async {
    final querySnapshot =
        await _firestore.collection('products').limit(1).get();
    if (querySnapshot.docs.isEmpty) {
      final initialProducts = [
        {
          'name': 'Watch',
          'price': 40,
          'image': 'assets/watch.png',
          'brand': 'Rolex',
          'gender': 'Unisex',
        },
        {
          'name': 'Nike Shoes',
          'price': 430,
          'image': 'assets/nike.png',
          'brand': 'Nike',
          'gender': 'Men',
        },
        {
          'name': 'LG TV',
          'price': 330,
          'image': 'assets/tv.png',
          'brand': 'LG',
          'gender': 'Unisex',
        },
        {
          'name': 'Airpods',
          'price': 333,
          'image': 'assets/airpods.png',
          'brand': 'Apple',
          'gender': 'Unisex',
        },
        {
          'name': 'Jacket',
          'price': 50,
          'image': 'assets/jacket.png',
          'brand': 'Zara',
          'gender': 'Women',
        },
        {
          'name': 'Hoodie',
          'price': 400,
          'image': 'assets/hoodie.png',
          'brand': 'Adidas',
          'gender': 'Unisex',
        },
      ];

      for (var product in initialProducts) {
        await _firestore.collection('products').add(product);
      }
    }
  }
}
