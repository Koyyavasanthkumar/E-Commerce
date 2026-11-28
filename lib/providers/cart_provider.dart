
import 'package:flutter/material.dart';
import '../models/product.dart';
import '../data/dummy_products.dart';

class CartProvider extends ChangeNotifier {
  final Map<int, int> _items = {};

  Map<int, int> get items => _items;

  int get cartCount {
    return _items.values.fold(0, (sum, quantity) => sum + quantity);
  }

  double get totalPrice {
    double total = 0;

    _items.forEach((productId, quantity) {
      final product = dummyProducts.firstWhere(
        (product) => product.id == productId,
      );

      total += product.price * quantity;
    });

    return total;
  }

  void addToCart(Product product) {
    _items.update(
      product.id,
      (quantity) => quantity + 1,
      ifAbsent: () => 1,
    );

    notifyListeners();
  }

  void increaseQuantity(int productId) {
    if (_items.containsKey(productId)) {
      _items[productId] = _items[productId]! + 1;
      notifyListeners();
    }
  }

  void decreaseQuantity(int productId) {
    if (_items.containsKey(productId)) {
      if (_items[productId]! > 1) {
        _items[productId] = _items[productId]! - 1;
      } else {
        _items.remove(productId);
      }

      notifyListeners();
    }
  }

  void removeFromCart(int productId) {
    _items.remove(productId);
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}
