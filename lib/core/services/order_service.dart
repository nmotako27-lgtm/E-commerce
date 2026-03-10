import 'package:ecommerce_app/core/models/order_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class OrderService {
  final CollectionReference ordersCollection =
      FirebaseFirestore.instance.collection('orders');

  Stream<List<OrderList>> getOrdersByStatus(String status) {
    return ordersCollection
        .where('status', isEqualTo: status)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return OrderList.fromMap(data);
      }).toList();
    });
  }
}