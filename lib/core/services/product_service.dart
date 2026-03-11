import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_app/core/models/product_model.dart';
import 'package:ecommerce_app/core/data/fake_products.dart' as fake;

class ProductService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<List<Product>> getProducts() {
    return _firestore
        .collection('products')
        .snapshots()
        .map((snapshot) {
      try {
        return snapshot.docs.map((doc) {
          try {
            return Product.fromMap(doc.data());
          } catch (e) {
            print("Error parsing product document ${doc.id}: $e");
            // Return a "dummy" or null and filter it out
            return null;
          }
        }).where((p) => p != null).cast<Product>().toList();
      } catch (e) {
        print("Error in getProducts map: $e");
        return [];
      }
    });
  }

  Future<void> addProduct(Product product) async {
    final data = product.toMap();
    data['createdAt'] = FieldValue.serverTimestamp();
    await _firestore.collection('products').add(data);
  }

  Future<void> seedProducts() async {
    try {
      final querySnapshot =
          await _firestore.collection('products').limit(1).get();
      if (querySnapshot.docs.isEmpty) {
        print("Seeding products to Firestore...");
        for (var product in fake.products) {
          final data = product.toMap();
          data['createdAt'] = FieldValue.serverTimestamp();
          await _firestore.collection('products').add(data);
        }
        print("Seeding completed successfully.");
      }
    } catch (e) {
      print("Error seeding products: $e");
    }
  }
}
