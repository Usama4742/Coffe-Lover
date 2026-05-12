import 'package:coffee_lover/providers/cart_provider.dart';
import 'package:coffee_lover/providers/favouriteScreen_provider.dart';
import 'package:coffee_lover/screens/onBoarding_screen.dart';
import 'package:coffee_lover/widgets/theme.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => FavoriteProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Coffee Love',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: CoffeColors.secondary),
      ),
      home: const OnboardingScreen(),
      themeMode: ThemeMode.system,
      debugShowCheckedModeBanner: false,
    );
  }
}
