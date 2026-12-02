import 'package:flutter/material.dart';
import '../utils/app_data.dart';
import '../utils/app_styles.dart';
import '../widgets/info_column.dart';

// detail page for one drink, built with CustomScrollView.
// the big image collapses into the app bar when you scroll,
// and the back button comes from the SliverAppBar automatically.
class DrinkDetailScreen extends StatelessWidget {
  const DrinkDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // index passed from the previous screen
    final args = ModalRoute.of(context)!.settings.arguments;
    final index = args is int ? args : 0;
    final drink = AppData.drinks[index];

    return Scaffold(
      backgroundColor: AppStyles.bgColor,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 320,
            pinned: true, // keep the bar visible when scrolling
            backgroundColor: AppStyles.darkBrown,
            foregroundColor: Colors.white,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(drink['name']),
              background: Image.asset(drink['image'], fit: BoxFit.cover),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InfoColumn(
                        value: drink['size'],
                        label: 'Size',
                        isColor: true,
                      ),
                      InfoColumn(
                        value: drink['milk'],
                        label: 'Milk',
                        isColor: true,
                        align: CrossAxisAlignment.center,
                      ),
                      InfoColumn(
                        value: 'RM ${drink['price']}',
                        label: 'Price',
                        isColor: true,
                        align: CrossAxisAlignment.end,
                      ),
                    ],
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: Divider(),
                  ),
                  Text('About this drink', style: AppStyles.headLine2),
                  const SizedBox(height: 8),
                  Text(drink['description'], style: AppStyles.headLine4),
                  const SizedBox(height: 400), // extra space so it can scroll
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}