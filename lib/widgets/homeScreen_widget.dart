import 'package:coffee_lover/widgets/theme.dart';
import 'package:flutter/material.dart';

class HomescreenWidget extends StatelessWidget {
  final Function(String) onSearch;

  const HomescreenWidget({super.key, required this.onSearch});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 10.0, top: 15, left: 10),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              onChanged: (value) {
                onSearch(value.toLowerCase());
              },
              style: TextStyle(color: CoffeColors.primary),
              decoration: InputDecoration(
                hintText: 'Search for coffee...',
                hintStyle: TextStyle(color: Color(0xFFC67C4E)),
                prefixIcon: Icon(Icons.search, color: CoffeColors.primary),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          // Container(
          //   decoration: BoxDecoration(
          //     color: CoffeColors.primary,
          //     borderRadius: BorderRadius.circular(12),
          //   ),
          //   child: IconButton(
          //     onPressed: () {},
          //     icon: Icon(Icons.tune_outlined, color: CoffeColors.secondary),
          //   ),
          // ),
        ],
      ),
    );
  }
}
