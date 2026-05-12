import 'package:coffee_lover/widgets/theme.dart';
import 'package:flutter/material.dart';

class CustomNav extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomNav({super.key, required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(2),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: CoffeColors.secondary.withOpacity(0.2),

        borderRadius: BorderRadius.circular(40),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 20),
        ],
      ),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          navItem(Icons.home, 0),
          navItem(Icons.favorite, 1),
          navItem(Icons.shopping_cart, 2),
          navItem(Icons.person, 3),
        ],
      ),
    );
  }

  Widget navItem(IconData icon, int index) {
    final isSelected = currentIndex == index;

    return GestureDetector(
      onTap: () => onTap(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: EdgeInsets.all(isSelected ? 12 : 8),

        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFC67C4E) : Colors.transparent,
          shape: BoxShape.circle,
        ),

        child: Icon(
          icon,
          color: isSelected ? Colors.white : Colors.grey,
          size: 26,
        ),
      ),
    );
  }
}
