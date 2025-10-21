import 'package:e_commerce_app/model/cart.dart';
import 'package:e_commerce_app/model/item_cart.dart';
import 'package:flutter/material.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get cartItem => _items;

  void addToCart(Phone product) {
    final index = _items.indexWhere((item) => item.product.id == product.id);
    if (index >= 0) {
      _items[index].quantity++;
    } else {
      _items.add(CartItem(product: product));
    }
    notifyListeners();
  }

  void removeFromCart(Phone product) {
    _items.removeWhere((item) => item.product.id == product.id);
    notifyListeners();
  }

  void incrementQty(Phone product) {
    final item = _items.firstWhere((e) => e.product.id == product.id);
    item.quantity++;
    notifyListeners();
  }

  void decrementQty(Phone product) {
    final item = _items.firstWhere((e) => e.product.id == product.id);
    if (item.quantity > 1) {
      item.quantity--;
    } else {
      removeFromCart(product);
    }
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}
