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
  // 0 = Drinks tab, 1 = Orders tab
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
              firstTab: 'Drinks',
              secondTab: 'Orders',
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
              text: _tab == 0 ? 'Drink name' : 'Order number',
            ),
            const SizedBox(height: 12),
            AppTextIcon(
              icon: Icons.access_time,
              text: _tab == 0 ? 'Size' : 'Pickup time',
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
                  _tab == 0 ? 'Find drinks' : 'Find orders',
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