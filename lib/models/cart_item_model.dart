import 'package:coffee_lover/models/coffee_model.dart';

class CartItem {
  final CoffeeModel coffee;
  int quantity;
  String size;

  CartItem({required this.coffee, this.quantity = 1, this.size = "M"});

  double get totalPrice => (coffee.priceBySize[size] ?? 0) * quantity;
}
