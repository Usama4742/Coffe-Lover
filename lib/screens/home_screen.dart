import 'package:coffee_lover/widgets/bannerImage.dart';
import 'package:coffee_lover/widgets/category_grid.dart';
import 'package:coffee_lover/widgets/category_list.dart';
import 'package:coffee_lover/widgets/homeScreen_widget.dart';
import 'package:coffee_lover/widgets/theme.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedCategoryId = 'all';

  TextEditingController searchController = TextEditingController();
  String searchQuery = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CoffeColors.dark,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Padding(
          padding: EdgeInsets.all(8.0),
          child: Row(
            children: [
              const Text(
                'Coffee Lovers',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontSize: 30,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
        ),
        elevation: 20,
        shadowColor: CoffeColors.grey.withOpacity(0.5),
        backgroundColor: CoffeColors.dark,
      ),

      body: SafeArea(
        child: Column(
          children: [
            HomescreenWidget(
              onSearch: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
            ),
            // SizedBox(height: 5),
            Bannerimage(),
            SizedBox(height: 10),
            CategoryList(
              onCategorySelected: (id) {
                // print("Selected: $id");

                setState(() {
                  selectedCategoryId = id;
                });
              },
            ),

            // SizedBox(height: 10),
            Expanded(
              child: CategoryGridScreen(
                selectedCategoryId: selectedCategoryId,
                searchQuery: searchQuery,
              ),
            ),
          ],
        ),
      ),
      // bottomNavigationBar: BottomNavigationManu(),
    );
  }
}
