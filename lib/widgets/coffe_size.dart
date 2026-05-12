import 'package:flutter/material.dart';

class CoffeSize extends StatefulWidget {
  final Function(String) onSizeChanged;

  const CoffeSize({super.key, required this.onSizeChanged});

  @override
  State<CoffeSize> createState() => _CoffeSizeState();
}

class _CoffeSizeState extends State<CoffeSize> {
  String selectedSize = "M";

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      child: Row(
        children: ["S", "M", "L"].map((size) {
          final isSelected = selectedSize == size;

          return Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  selectedSize = size;
                });

                widget.onSizeChanged(size);
              },
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: isSelected
                      ? const Color(0xFFC67C4E)
                      : Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(12),
                ),
                alignment: Alignment.center,
                child: Text(
                  size,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: isSelected ? Colors.white : Colors.black,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
