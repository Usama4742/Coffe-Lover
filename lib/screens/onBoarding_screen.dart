import 'package:coffee_lover/widgets/nav/bottom_nav.dart';
import 'package:flutter/material.dart';
import 'package:coffee_lover/widgets/theme.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Image Background
          SizedBox(
            height: double.infinity,
            width: double.infinity,
            child: Image.asset('lib/assests/onborad.jpg', fit: BoxFit.cover),
          ),

          Container(color: Colors.black.withOpacity(0.2)),

          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Spacer(),

                /// Title
                const Text(
                  "Enjoy Your Coffee ☕",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                /// Subtitle
                const Text(
                  "Discover the best coffee in town with amazing taste and aroma.",
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),

                const SizedBox(height: 30),

                /// Button
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFC67C4E),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),

                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => BottomNavigationManu(),
                        ),
                      );
                    },

                    child: const Text(
                      "Get Started",

                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: CoffeColors.secondary,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
