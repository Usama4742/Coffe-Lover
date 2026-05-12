import 'package:coffee_lover/screens/cart_screen.dart';
import 'package:coffee_lover/screens/favourite_screen.dart';
import 'package:coffee_lover/screens/profile.dart';
import 'package:coffee_lover/widgets/nav/custom_nav.dart';
import 'package:coffee_lover/widgets/theme.dart';
import 'package:flutter/material.dart';
import 'package:coffee_lover/screens/home_screen.dart';

class BottomNavigationManu extends StatefulWidget {
  const BottomNavigationManu({super.key});

  @override
  State<BottomNavigationManu> createState() => _BottomNavigationManuState();
}

class _BottomNavigationManuState extends State<BottomNavigationManu> {
  int currentIndex = 0;

  final screens = const [
    HomeScreen(),
    FavouriteScreen(),
    CartScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: currentIndex, children: screens),
      backgroundColor: CoffeColors.dark,

      bottomNavigationBar: CustomNav(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
      ),
    );
  }
}
