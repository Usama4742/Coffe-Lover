import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:coffee_lover/providers/favouriteScreen_provider.dart';
import 'package:coffee_lover/widgets/theme.dart';

class FavouriteScreen extends StatelessWidget {
  const FavouriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favProvider = Provider.of<FavoriteProvider>(context);

    return Scaffold(
      backgroundColor: CoffeColors.dark,

      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text(
          "Favorites",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontSize: 30,
            fontStyle: FontStyle.italic,
          ),
        ),
        backgroundColor: CoffeColors.dark,
      ),

      body: favProvider.items.isEmpty
          ? const Center(
              child: Text(
                "No favorites yet ☕",
                style: TextStyle(fontSize: 18, color: CoffeColors.grey),
              ),
            )
          : ListView.builder(
              itemCount: favProvider.items.length,
              itemBuilder: (context, index) {
                final item = favProvider.items[index];

                return Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 8,
                  ),
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white10,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    leading: Image.network(item.coffee.networkImage, width: 60),

                    title: Text(
                      item.coffee.name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    subtitle: Text(
                      "Size: ${item.size}  |  Price: \$${item.price.toStringAsFixed(2)}",
                      style: const TextStyle(color: Colors.white70),
                    ),

                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Color(0xFFC67C4E)),
                      onPressed: () {
                        final removedItem = item;
                        favProvider.toggleFavorite(item.coffee, item.size);

                        ScaffoldMessenger.of(context).clearSnackBars();

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            backgroundColor: CoffeColors.primary,
                            behavior: SnackBarBehavior.floating,
                            margin: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 20,
                            ),
                            duration: const Duration(seconds: 1),
                            content: Row(
                              children: [
                                const Expanded(
                                  child: Text(
                                    "Removed from Favorites",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                ),

                                TextButton(
                                  onPressed: () {
                                    favProvider.toggleFavorite(
                                      removedItem.coffee,
                                      removedItem.size,
                                    );
                                  },
                                  child: const Text(
                                    "Undo",
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}
