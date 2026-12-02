import 'package:flutter/material.dart';
import '../utils/app_data.dart';
import '../utils/app_styles.dart';
import '../widgets/cafe_image.dart';
import '../widgets/info_column.dart';

// detail page for one cafe, built with CustomScrollView.
// the big image collapses into the app bar when you scroll,
// and the back button comes from the SliverAppBar automatically.
class DrinkDetailScreen extends StatelessWidget {
  const DrinkDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // index passed from the previous screen
    final args = ModalRoute.of(context)!.settings.arguments;
    final index = args is int ? args : 0;
    final cafe = AppData.cafes[index];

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
              title: Text(cafe['name']),
              background: CafeImage(path: cafe['image']),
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
                        value: cafe['area'],
                        label: 'Area',
                        isColor: true,
                      ),
                      InfoColumn(
                        value: cafe['hours'],
                        label: 'Open hours',
                        isColor: true,
                        align: CrossAxisAlignment.center,
                      ),
                      InfoColumn(
                        value: cafe['price_range'],
                        label: 'Price range',
                        isColor: true,
                        align: CrossAxisAlignment.end,
                      ),
                    ],
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: Divider(),
                  ),
                  Text('Specialty', style: AppStyles.headLine2),
                  const SizedBox(height: 8),
                  Text(cafe['specialty'], style: AppStyles.headLine4),
                  const SizedBox(height: 20),
                  Text('About this cafe', style: AppStyles.headLine2),
                  const SizedBox(height: 8),
                  Text(cafe['description'], style: AppStyles.headLine4),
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