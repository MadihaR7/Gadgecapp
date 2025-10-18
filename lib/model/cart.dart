import 'package:flutter/cupertino.dart';

class CartItem {
  final String name;
  final String image;
  final double price;
  final String surname;
  final int quantity;

  CartItem({
    required this.name,
    required this.image,
    required this.price,
    required this.surname,
    this.quantity = 1,
  });
}

class CartProvider extends ChangeNotifier {
  List<CartItem> _cartItems = [];

  List<CartItem> get cartItems => _cartItems;

  int get cartItemCount => _cartItems.length;

  void addToCart(CartItem item) {
    _cartItems.add(item);
    notifyListeners();
  }

  void removeFromCart(CartItem item) {
    _cartItems.remove(item);
    notifyListeners();
  }

  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }
}
