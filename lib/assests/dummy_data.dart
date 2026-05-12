import 'package:coffee_lover/models/coffee_model.dart';

class DummyData {
  static List<CoffeeModel> coffees = [
    CoffeeModel(
      name: "Classic Espresso",
      categoryId: '1',
      networkImage:
          "https://images.pexels.com/photos/302899/pexels-photo-302899.jpeg",
      rating: 4.8,
      description:
          "Strong and bold espresso made from freshly ground Arabica beans.",
      priceBySize: {"S": 3.0, "M": 3.5, "L": 4.0},
    ),

    CoffeeModel(
      name: "Double Espresso",
      categoryId: '1',
      networkImage:
          "https://images.unsplash.com/photo-1511920170033-f8396924c348",
      rating: 4.7,
      description: "Double shot espresso for an extra strong caffeine boost.",
      priceBySize: {"S": 3.5, "M": 4.0, "L": 4.5},
    ),

    CoffeeModel(
      name: "Caramel Latte",
      categoryId: '3',
      networkImage:
          "https://images.unsplash.com/photo-1509042239860-f550ce710b93",
      rating: 4.9,
      description:
          "Smooth latte blended with sweet caramel syrup and steamed milk.",
      priceBySize: {"S": 4.0, "M": 4.5, "L": 5.5},
    ),

    CoffeeModel(
      name: "Vanilla Latte",
      categoryId: '3',
      networkImage:
          "https://images.unsplash.com/photo-1523942839745-7848d3a4f6d7",
      rating: 4.6,
      description:
          "Creamy latte infused with rich vanilla flavor and soft foam.",
      priceBySize: {"S": 3.8, "M": 4.3, "L": 5.2},
    ),

    CoffeeModel(
      name: "Cappuccino Classic",
      categoryId: '2',
      networkImage:
          "https://images.unsplash.com/photo-1534778101976-62847782c213",
      rating: 4.7,
      description:
          "Traditional cappuccino with perfect balance of espresso and milk foam.",
      priceBySize: {"S": 3.5, "M": 4.2, "L": 5.0},
    ),

    CoffeeModel(
      name: "Hazelnut Cappuccino",
      categoryId: '2',
      networkImage:
          "https://images.unsplash.com/photo-1541167760496-1628856ab772",
      rating: 4.8,
      description:
          "Nutty hazelnut flavor blended into smooth cappuccino coffee.",
      priceBySize: {"S": 4.0, "M": 4.6, "L": 5.4},
    ),

    CoffeeModel(
      name: "Mocha Delight",
      categoryId: '4',
      networkImage:
          "https://images.unsplash.com/photo-1514432324607-a09d9b4aefdd",
      rating: 4.9,
      description: "Rich chocolate mocha topped with creamy whipped foam.",
      priceBySize: {"S": 4.2, "M": 4.8, "L": 5.6},
    ),

    CoffeeModel(
      name: "Dark Mocha",
      categoryId: '4',
      networkImage:
          "https://images.unsplash.com/photo-1495474472287-4d71bcdd2085",
      rating: 4.8,
      description: "Intense dark chocolate mocha for deep coffee lovers.",
      priceBySize: {"S": 4.5, "M": 5.0, "L": 6.0},
    ),

    CoffeeModel(
      name: "Americano",
      categoryId: '5',
      networkImage:
          "https://images.unsplash.com/photo-1509042239860-f550ce710b93",
      rating: 4.5,
      description: "Smooth espresso diluted with hot water for a clean taste.",
      priceBySize: {"S": 2.8, "M": 3.2, "L": 3.8},
    ),

    CoffeeModel(
      name: "Iced Americano",
      categoryId: '5',
      networkImage:
          "https://images.unsplash.com/photo-1510626176961-4b57d4fbad03",
      rating: 4.6,
      description: "Chilled americano served over ice for refreshing energy.",
      priceBySize: {"S": 3.0, "M": 3.5, "L": 4.2},
    ),
  ];
}
