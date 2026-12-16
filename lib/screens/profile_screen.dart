import 'package:flutter/material.dart';
import '../utils/app_data.dart';
import '../utils/app_routes.dart';
import '../utils/app_state.dart';
import '../utils/app_styles.dart';
import '../widgets/cafe_list_tile.dart';
import '../widgets/info_column.dart';

// Profile tab: name, a few stats and my favourite cafes.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // how many different areas the cafes are in (a Set removes duplicates)
    final areas = AppData.cafes.map((cafe) => cafe['area']).toSet().length;

    return Scaffold(
      backgroundColor: AppStyles.bgColor,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 10),

            // header: avatar + name
            Row(
              children: [
                const CircleAvatar(
                  radius: 36,
                  backgroundColor: AppStyles.darkBrown,
                  child: Text(
                    'A',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Anis', style: AppStyles.headLine1),
                    const SizedBox(height: 4),
                    Text('Cafe explorer', style: AppStyles.headLine4),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 24),

            // rebuilds whenever the favourites change on the Search tab
            ValueListenableBuilder<Set<int>>(
              valueListenable: AppState.favourites,
              builder: (context, favourites, child) {
                final sorted = favourites.toList()..sort();

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // stats box
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          InfoColumn(
                            value: '${favourites.length}',
                            label: 'Favourites',
                            isColor: true,
                            align: CrossAxisAlignment.center,
                          ),
                          InfoColumn(
                            value: '${AppData.cafes.length}',
                            label: 'Cafes',
                            isColor: true,
                            align: CrossAxisAlignment.center,
                          ),
                          InfoColumn(
                            value: '$areas',
                            label: 'Areas',
                            isColor: true,
                            align: CrossAxisAlignment.center,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text('My favourite cafes', style: AppStyles.headLine2),
                    const SizedBox(height: 12),

                    if (sorted.isEmpty)
                      Text(
                        'No favourites yet. Tap the heart on the Search tab.',
                        style: AppStyles.headLine4,
                      )
                    else
                      ...sorted.map(
                            (index) => CafeListTile(
                          cafe: AppData.cafes[index],
                          isFavourite: true,
                          onTap: () => Navigator.pushNamed(
                            context,
                            AppRoutes.drinkDetail,
                            arguments: index,
                          ),
                          onFavourite: () => AppState.toggleFavourite(index),
                        ),
                      ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}