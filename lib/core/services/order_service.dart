import 'package:ecommerce_app/core/models/order_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class OrderService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Stream<List<OrderList>> getOrdersByStatus(String status) {
    final String? uid = _auth.currentUser?.uid;
    if (uid == null) return Stream.value([]);

    return _firestore
        .collection('orders')
        .where('userId', isEqualTo: uid)
        .where('status', isEqualTo: status)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs.map((doc) {
            final data = doc.data();
            return OrderList(
              productName: data['productName'] ?? '',
              brand: data['brand'] ?? '',
              price: data['price']?.toString() ?? '0',
              status: data['status'] ?? 'active',
              imageUrl: data['imageUrl'] ?? '',
            );
          }).toList();
        });
  }

  Future<void> placeOrder({
    required String productName,
    required String brand,
    required String price,
    required String imageUrl,
  }) async {
    final String? uid = _auth.currentUser?.uid;
    if (uid == null) throw Exception("User not authenticated");

    await _firestore.collection('orders').add({
      'userId': uid,
      'productName': productName,
      'brand': brand,
      'price': price,
      'imageUrl': imageUrl,
      'status': 'active',
      'createdAt': FieldValue.serverTimestamp(),
    });
  }
}
