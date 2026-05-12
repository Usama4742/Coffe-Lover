class CategoryModel {
  final String id;
  final String name;

  CategoryModel({required this.id, required this.name});
}

final categories = [
  CategoryModel(id: "all", name: "All Coffees"),
  CategoryModel(id: "1", name: "Espresso"),
  CategoryModel(id: "2", name: "Cappuccino"),
  CategoryModel(id: "3", name: "Latte"),
  CategoryModel(id: "4", name: "Mocha"),
  CategoryModel(id: "5", name: "Americano"),
];
