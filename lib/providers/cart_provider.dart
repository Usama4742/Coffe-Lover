import 'package:coffee_lover/models/cart_item_model.dart';
import 'package:flutter/material.dart';
import 'package:coffee_lover/models/coffee_model.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => _items;

  void addToCart(CoffeeModel coffee, String size) {
    final index = _items.indexWhere(
      (item) =>
          item.coffee.categoryId == coffee.categoryId && item.size == size,
    );

    if (index >= 0) {
      _items[index].quantity++;
    } else {
      _items.add(
        CartItem(
          coffee: coffee,
          size: size, // ✅ SAVE SIZE HERE
        ),
      );
    }

    notifyListeners();
  }

  void increaseQty(int index) {
    _items[index].quantity++;
    notifyListeners();
  }

  void decreaseQty(int index) {
    if (_items[index].quantity > 1) {
      _items[index].quantity--;
    } else {
      _items.removeAt(index);
    }
    notifyListeners();
  }

  void removeItem(int index) {
    _items.removeAt(index);
    notifyListeners();
  }

  double get totalPrice {
    double total = 0;
    for (var item in _items) {
      total += item.totalPrice;
    }
    return total;
  }

  int get itemCount => _items.length;
}
