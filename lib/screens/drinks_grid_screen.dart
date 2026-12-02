import 'package:flutter/material.dart';
import '../utils/app_data.dart';
import '../utils/app_routes.dart';
import '../utils/app_styles.dart';
import '../widgets/drink_card.dart';

// opened from "View all" on Popular drinks.
// GridView.builder makes a grid with 2 cards in every row.
class DrinksGridScreen extends StatelessWidget {
  const DrinksGridScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppStyles.bgColor,
      appBar: AppBar(
        title: const Text('Popular drinks'),
        backgroundColor: AppStyles.cardColor,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: AppData.drinks.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // 2 columns
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.75, // width / height of each cell
        ),
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () => Navigator.pushNamed(
              context,
              AppRoutes.drinkDetail,
              arguments: index,
            ),
            child: DrinkCard(
              drink: AppData.drinks[index],
              imageHeight: 110,
            ),
          );
        },
      ),
    );
  }
}