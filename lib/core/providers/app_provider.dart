import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce_app/core/models/product_model.dart';

class CartListItem {
  final Product product;
  int quantity;

  CartListItem({required this.product, this.quantity = 1});
}

class AppProvider with ChangeNotifier {
  // User Profile State
  String _userName = "Youstina Sameh";
  String _userEmail = "youstinasameh24@gmail.com";
  String _userPhoto =
      "https://www.shutterstock.com/image-photo/beauty-charisma-head-shot-portrait-600nw-2647728057.jpg";

  AppProvider() {
    _loadCartFromFirestore();
  }

  String get userName => _userName;
  String get userEmail => _userEmail;
  String get userPhoto => _userPhoto;

  void updateProfile({String? name, String? email, String? photo}) {
    if (name != null) _userName = name;
    if (email != null) _userEmail = email;
    if (photo != null) _userPhoto = photo;
    notifyListeners();
  }

  // Cart State
  List<CartListItem> _cartItems = [];

  List<CartListItem> get cartItems => _cartItems;
  double get totalAmount => _cartItems.fold(
        0,
        (sum, item) => sum + (item.product.price * item.quantity),
      );

  void addToCart(Product product) {
    // Check if already in cart
    final index = _cartItems.indexWhere(
      (item) => item.product.name == product.name,
    );
    if (index != -1) {
      _cartItems[index].quantity++;
    } else {
      _cartItems.add(CartListItem(product: product));
    }
    notifyListeners();
    _syncCartWithFirestore();
  }

  void incrementQuantity(CartListItem item) {
    item.quantity++;
    notifyListeners();
    _syncCartWithFirestore();
  }

  void decrementQuantity(CartListItem item) {
    if (item.quantity > 1) {
      item.quantity--;
    } else {
      _cartItems.remove(item);
    }
    notifyListeners();
    _syncCartWithFirestore();
  }

  void removeFromCart(CartListItem item) {
    _cartItems.remove(item);
    notifyListeners();
    _syncCartWithFirestore();
  }

  void clearCart() {
    _cartItems.clear();
    notifyListeners();
    _syncCartWithFirestore();
  }

  // Firebase Firestore Sync Logic
  Future<void> _syncCartWithFirestore() async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        final cartData = _cartItems
            .map(
              (item) => {
                'productId': item.product.name, // Using name as ID for now
                'name': item.product.name,
                'price': item.product.price,
                'image': item.product.image,
                'quantity': item.quantity,
              },
            )
            .toList();

        await FirebaseFirestore.instance.collection('carts').doc(user.uid).set({
          'items': cartData,
        });
      }
    } catch (e) {
      debugPrint("Error syncing cart to Firestore: $e");
    }
  }

  Future<void> _loadCartFromFirestore() async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        final cartDoc = await FirebaseFirestore.instance
            .collection('carts')
            .doc(user.uid)
            .get();

        if (cartDoc.exists && cartDoc.data() != null) {
          final List<dynamic> itemsData = cartDoc.data()!['items'] ?? [];
          _cartItems = itemsData.map((data) {
            final productData = data as Map<String, dynamic>;
            return CartListItem(
              product: Product(
                name: productData['name'] ?? 'Unknown',
                brand: productData['brand'] ?? 'Brand',
                price: (productData['price'] as num? ?? 0).toDouble(),
                image: productData['image'] ?? '',
                gender: productData['gender'] ?? 'Unisex',
              ),
              quantity: productData['quantity'] as int? ?? 1,
            );
          }).toList();
          notifyListeners();
        }
      }
    } catch (e) {
      debugPrint("Error loading cart from Firestore: $e");
    }
  }
}
