import 'package:flutter/material.dart';
import '../utils/app_data.dart';
import '../utils/app_routes.dart';
import '../utils/app_state.dart';
import '../utils/app_styles.dart';
import '../widgets/app_tabs.dart';
import '../widgets/cafe_list_tile.dart';

// Search tab. StatefulWidget because the tab and the typed text change.
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  // 0 = Cafes tab, 1 = Favourites tab
  int _tab = 0;

  // what the user has typed in the search box
  String _query = '';

  // returns the indexes of the cafes that match the text and the tab
  List<int> _results(Set<int> favourites) {
    final q = _query.trim().toLowerCase();
    final result = <int>[];

    for (int i = 0; i < AppData.cafes.length; i++) {
      final cafe = AppData.cafes[i];
      final matches = q.isEmpty ||
          cafe['name'].toString().toLowerCase().contains(q) ||
          cafe['area'].toString().toLowerCase().contains(q) ||
          cafe['specialty'].toString().toLowerCase().contains(q);
      final inTab = _tab == 0 || favourites.contains(i);

      if (matches && inTab) {
        result.add(i);
      }
    }
    return result;
  }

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
            const SizedBox(height: 16),

            // search box: every letter typed updates _query and redraws
            TextField(
              onChanged: (value) {
                setState(() {
                  _query = value;
                });
              },
              decoration: InputDecoration(
                // hint changes with the tab (ternary operator)
                hintText: _tab == 0
                    ? 'Search cafes by name, area or specialty'
                    : 'Search your favourites',
                prefixIcon: const Icon(Icons.search, color: Colors.brown),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // rebuilds when a heart is tapped (here or on the Profile tab)
            ValueListenableBuilder<Set<int>>(
              valueListenable: AppState.favourites,
              builder: (context, favourites, child) {
                final results = _results(favourites);

                if (results.isEmpty) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 40),
                    child: Center(
                      child: Text(
                        _tab == 0 ? 'No cafes found' : 'No favourites yet',
                        style: AppStyles.headLine4,
                      ),
                    ),
                  );
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${results.length} found', style: AppStyles.headLine4),
                    const SizedBox(height: 12),
                    ...results.map(
                          (index) => CafeListTile(
                        cafe: AppData.cafes[index],
                        isFavourite: favourites.contains(index),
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