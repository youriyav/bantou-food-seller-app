import 'package:flutter/material.dart';

class CartProvider extends ChangeNotifier {
  final Map<String, int> _items = {}; // ID du produit -> Quantité

  int get totalItems => _items.values.fold(0, (sum, qty) => sum + qty);

  void addToCart(String productId) {
    _items[productId] = (_items[productId] ?? 0) + 1;
    notifyListeners();
  }

  void removeFromCart(String productId) {
    if (_items.containsKey(productId)) {
      if (_items[productId]! > 1) {
        _items[productId] = _items[productId]! - 1;
      } else {
        _items.remove(productId);
      }
      notifyListeners();
    }
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}