import 'package:coffee_lover/models/coffee_model.dart';
import 'package:coffee_lover/providers/favouriteScreen_provider.dart';
import 'package:coffee_lover/assests/dummy_data.dart';
import 'package:flutter/material.dart';
import 'package:coffee_lover/screens/coffee_detail_screen.dart';
import 'package:provider/provider.dart';

class CategoryGridScreen extends StatefulWidget {
  const CategoryGridScreen({
    super.key,
    required this.selectedCategoryId,
    required this.searchQuery,
  });
  final String selectedCategoryId;
  final String searchQuery;

  @override
  State<CategoryGridScreen> createState() => _CategoryGridScreenState();
}

class _CategoryGridScreenState extends State<CategoryGridScreen> {
  final isDarkMode = false;

  Map<String, String> selectedSizes = {};

  List<CoffeeModel> get filteredList {
    return DummyData.coffees.where((coffee) {
      final matchesCategory =
          widget.selectedCategoryId == "all" ||
          coffee.categoryId == widget.selectedCategoryId;

      final matchesSearch = coffee.name.toLowerCase().contains(
        widget.searchQuery,
      );

      return matchesCategory && matchesSearch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.only(left: 12, right: 12),
      itemCount: filteredList.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.72,
      ),
      itemBuilder: (context, index) {
        final coffee = filteredList[index];
        final size = selectedSizes[coffee.categoryId] ?? "M";
        final double totalPrice = coffee.priceBySize[size]! * coffee.quantity;
        final favProvider = Provider.of<FavoriteProvider>(context);
        final isFav = favProvider.isFavorite(coffee, size);

        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            color: isDarkMode ? Colors.blueGrey.shade800 : Colors.white12,
            boxShadow: [
              BoxShadow(
                color: Colors.white10.withOpacity(0.2),
                blurRadius: 6,
                offset: const Offset(2, 3),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Image
                Expanded(
                  child: TweenAnimationBuilder(
                    duration: const Duration(milliseconds: 150),
                    tween: Tween<double>(begin: 1, end: 1),
                    builder: (context, double value, child) {
                      return Transform.scale(
                        scale: value,
                        child: GestureDetector(
                          onTapDown: (_) {
                            setState(() {});
                          },
                          onTapUp: (_) {
                            Navigator.push(
                              context,
                              PageRouteBuilder(
                                transitionDuration: const Duration(
                                  milliseconds: 400,
                                ),
                                pageBuilder: (_, __, ___) =>
                                    CoffeeDetailScreen(coffee: coffee),
                                transitionsBuilder: (_, animation, __, child) {
                                  return FadeTransition(
                                    opacity: animation,
                                    child: ScaleTransition(
                                      scale: animation,
                                      child: child,
                                    ),
                                  );
                                },
                              ),
                            );
                          },
                          child: child!,
                        ),
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white10.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Stack(
                        children: [
                          ClipRRect(
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(18),
                            ),

                            child: Padding(
                              padding: const EdgeInsets.only(top: 8.0),
                              child: Image.network(
                                coffee.networkImage,
                                fit: BoxFit.cover,
                                width: double.infinity,
                                height: double.infinity,
                              ),
                            ),
                          ),

                          Positioned(
                            top: 8,
                            left: 8,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 2,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.6),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: InkWell(
                                onTap: () =>
                                    favProvider.toggleFavorite(coffee, size),
                                child: Icon(
                                  isFav
                                      ? Icons.favorite
                                      : Icons.favorite_border,
                                  color: isFav ? Colors.red : Colors.white,
                                ),
                              ),
                            ),
                          ),

                          // Rating
                          Positioned(
                            top: 8,
                            right: 8,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.6),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.star,
                                    color: Colors.orange,
                                    size: 14,
                                  ),
                                  const SizedBox(width: 3),
                                  Text(
                                    coffee.rating.toString(),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                // Name
                Text(
                  coffee.name,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,

                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                  ),
                ),
                // Price
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "\$ ${totalPrice.toStringAsFixed(1)}",

                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                          color: Colors.white70,
                        ),
                      ),
                      Spacer(),

                      Align(
                        alignment: Alignment.bottomRight,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 4,
                            vertical: 3,
                          ),
                          child: Padding(
                            padding: EdgeInsets.only(right: 2),
                            child: InkWell(
                              onTap: () {
                                if (coffee.quantity > 1) {
                                  setState(() {
                                    coffee.quantity--;
                                  });
                                }
                              },
                              child: Icon(
                                Icons.remove,
                                color: Colors.white,
                                size: 18,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(left: 4),
                        child: Row(
                          children: [
                            Text(
                              '${coffee.quantity}',
                              style: TextStyle(color: Colors.white),
                            ),
                            SizedBox(width: 10),

                            Align(
                              alignment: Alignment.bottomRight,
                              child: Padding(
                                padding: EdgeInsets.only(right: 2),
                                child: InkWell(
                                  onTap: () {
                                    setState(() {
                                      coffee.quantity++;
                                    });
                                  },
                                  child: Icon(
                                    Icons.add,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 6),
              ],
            ),
          ),
        );
      },
    );
  }
}
