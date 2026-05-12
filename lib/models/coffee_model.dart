class CoffeeModel {
  final String name;
  final String categoryId;
  final String networkImage;
  final double rating;
  final Map<String, double> priceBySize;
  final String description;

  int quantity;

  CoffeeModel({
    required this.name,
    required this.categoryId,
    required this.networkImage,
    required this.rating,
    required this.priceBySize,
    required this.description,
    this.quantity = 0,
  });
}
