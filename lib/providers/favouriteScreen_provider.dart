import 'package:coffee_lover/models/favourite_item.dart';
import 'package:flutter/material.dart';
import 'package:coffee_lover/models/coffee_model.dart';

class FavoriteProvider extends ChangeNotifier {
  final List<FavoriteItem> _items = [];

  List<FavoriteItem> get items => _items;

  bool isFavorite(CoffeeModel coffee, String size) {
    return _items.any(
      (item) => item.coffee.name == coffee.name && item.size == size,
    );
  }

  void toggleFavorite(CoffeeModel coffee, String size) {
    final index = _items.indexWhere(
      (item) => item.coffee.name == coffee.name && item.size == size,
    );

    if (index >= 0) {
      _items.removeAt(index);
    } else {
      _items.add(FavoriteItem(coffee: coffee, size: size));
    }

    notifyListeners();
  }

  void removeFavorite(CoffeeModel coffee, String size) {
    _items.removeWhere(
      (item) => item.coffee.name == coffee.name && item.size == size,
    );

    notifyListeners();
  }
}
