import 'package:flutter/material.dart';
import '../utils/app_styles.dart';
import '../widgets/app_tabs.dart';
import '../widgets/app_text_icon.dart';

// Search tab. StatefulWidget because the selected tab changes.
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  // 0 = Cafes tab, 1 = Favourites tab
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppStyles.bgColor,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 10),
            Text('What are you looking for?', style: AppStyles.headLine1),
            const SizedBox(height: 20),

            AppTabs(
              firstTab: 'Cafes',
              secondTab: 'Favourites',
              selectedIndex: _tab,
              onChanged: (index) {
                setState(() {
                  _tab = index;
                });
              },
            ),
            const SizedBox(height: 20),

            // text changes depending on the tab (ternary operator)
            AppTextIcon(
              icon: Icons.local_cafe,
              text: _tab == 0 ? 'Cafe name' : 'Favourite cafe',
            ),
            const SizedBox(height: 12),
            AppTextIcon(
              icon: Icons.location_on,
              text: _tab == 0 ? 'Area' : 'Cafe number',
            ),
            const SizedBox(height: 20),

            // find button
            Container(
              padding: const EdgeInsets.symmetric(vertical: 14),
              decoration: BoxDecoration(
                color: AppStyles.orange,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(
                  _tab == 0 ? 'Find cafes' : 'Find favourites',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}