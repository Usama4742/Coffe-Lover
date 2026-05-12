import 'package:coffee_lover/providers/cart_provider.dart';
import 'package:coffee_lover/providers/favouriteScreen_provider.dart';
import 'package:coffee_lover/widgets/coffe_size.dart';
import 'package:coffee_lover/widgets/theme.dart';
import 'package:flutter/material.dart';
import 'package:coffee_lover/models/coffee_model.dart';
import 'package:provider/provider.dart';

class CoffeeDetailScreen extends StatefulWidget {
  final CoffeeModel coffee;

  const CoffeeDetailScreen({super.key, required this.coffee});

  @override
  State<CoffeeDetailScreen> createState() => _CoffeeDetailScreenState();
}

class _CoffeeDetailScreenState extends State<CoffeeDetailScreen> {
  String selectedSize = "M";

  // Total PRICE CALCULATION
  double get totalPrice {
    final basePrice = widget.coffee.priceBySize[selectedSize] ?? 0.0;
    return basePrice * widget.coffee.quantity;
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.read<CartProvider>();
    // FAVORITE LOGIC
    final favProvider = Provider.of<FavoriteProvider>(context);

    final isFav = favProvider.isFavorite(widget.coffee, selectedSize);

    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          ///  IMAGE SECTION
          Stack(
            children: [
              SizedBox(
                height: 320,
                width: double.infinity,
                child: Image.network(
                  widget.coffee.networkImage,
                  fit: BoxFit.cover,
                ),
              ),

              /// BACK BUTTON
              Positioned(
                top: 40,
                left: 16,
                child: CircleAvatar(
                  backgroundColor: Colors.black54,
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
              ),

              /// FAVORITE BUTTON
              Positioned(
                top: 40,
                right: 16,
                child: CircleAvatar(
                  backgroundColor: Colors.black54,
                  child: IconButton(
                    icon: Icon(
                      isFav ? Icons.favorite : Icons.favorite_border,
                      color: isFav ? Colors.red : Colors.white,
                    ),
                    onPressed: () {
                      favProvider.toggleFavorite(widget.coffee, selectedSize);

                      ScaffoldMessenger.of(context).clearSnackBars();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          backgroundColor: CoffeColors.primary,
                          behavior: SnackBarBehavior.floating,
                          margin: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 20,
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 12,
                          ),
                          content: Text(
                            isFav
                                ? "Removed from Favorites 💔"
                                : "Added to Favorites ❤️",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),

          /// ================= DETAILS SECTION =================
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: Color(0xFF1C1C1C),
                borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// NAME
                  Text(
                    widget.coffee.name,
                    style: const TextStyle(
                      fontSize: 24,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  /// RATING + PRICE
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.orange, size: 20),
                      const SizedBox(width: 5),
                      Text(
                        widget.coffee.rating.toString(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        "Price: \$${widget.coffee.priceBySize[selectedSize]?.toStringAsFixed(2)}",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  /// DESCRIPTION
                  Text(
                    widget.coffee.description,
                    style: const TextStyle(color: Colors.grey),
                  ),

                  const Spacer(),

                  /// TOTAL + QUANTITY
                  Row(
                    children: [
                      Text(
                        "Total: \$${totalPrice.toStringAsFixed(2)}",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                          color: Colors.white70,
                        ),
                      ),
                      const Spacer(),

                      Row(
                        children: [
                          _buildQtyButton(
                            icon: Icons.remove,
                            onTap: () {
                              if (widget.coffee.quantity > 1) {
                                setState(() {
                                  widget.coffee.quantity--;
                                });
                              }
                            },
                          ),
                          const SizedBox(width: 10),
                          Text(
                            widget.coffee.quantity.toString(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 10),
                          _buildQtyButton(
                            icon: Icons.add,
                            onTap: () {
                              setState(() {
                                widget.coffee.quantity++;
                              });
                            },
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  /// SIZE SELECTOR
                  CoffeSize(
                    onSizeChanged: (size) {
                      setState(() {
                        selectedSize = size;
                      });
                    },
                  ),

                  const SizedBox(height: 20),

                  /// ADD TO CART BUTTON
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: CoffeColors.primary,
                        shadowColor: Colors.white,
                        elevation: 49,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      onPressed: () {
                        cart.addToCart(widget.coffee, selectedSize);

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              "Added ${widget.coffee.name} ($selectedSize) to Cart ",
                            ),
                            behavior: SnackBarBehavior.floating,
                            margin: const EdgeInsets.all(20),
                          ),
                        );
                      },
                      child: const Text(
                        "Add to Cart",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// ================= REUSABLE BUTTON =================
  Widget _buildQtyButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: CoffeColors.primary,
        borderRadius: BorderRadius.circular(10),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Icon(icon, color: Colors.white, size: 18),
        ),
      ),
    );
  }
}
