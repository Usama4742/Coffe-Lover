import 'package:coffee_lover/models/coffee_model.dart';

class FavoriteItem {
  final CoffeeModel coffee;
  final String size;

  FavoriteItem({required this.coffee, required this.size});

  double get price => coffee.priceBySize[size] ?? 0.0;
}
