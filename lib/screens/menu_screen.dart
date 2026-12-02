import 'package:flutter/material.dart';
import '../utils/app_data.dart';
import '../utils/app_routes.dart';
import '../utils/app_styles.dart';
import '../widgets/coffee_ticket.dart';
import '../widgets/drink_card.dart';

// Menu tab. No AppBar here, just a background colour and a SafeArea.
class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  // title on the left and "View all" on the right, which opens a new route
  Widget _sectionTitle(BuildContext context, String title, String route) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: AppStyles.headLine2),
        InkWell(
          onTap: () => Navigator.pushNamed(context, route),
          child: const Text(
            'View all',
            style: TextStyle(
              color: Colors.brown,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppStyles.bgColor,
      body: SafeArea(
        child: ListView(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('What would you like?', style: AppStyles.headLine1),
                  const SizedBox(height: 20),

                  // search box layout
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.search, color: Colors.brown),
                        SizedBox(width: 8),
                        Text(
                          'Search drinks',
                          style: TextStyle(color: Colors.black45),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                  _sectionTitle(context, 'Your orders', AppRoutes.allTickets),
                  const SizedBox(height: 16),
                ],
              ),
            ),

            // only the first 3 tickets here, tap one to see its details
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(left: 20),
              child: Row(
                children: List.generate(
                  3,
                      (index) => GestureDetector(
                    onTap: () => Navigator.pushNamed(
                      context,
                      AppRoutes.ticketDetail,
                      arguments: index, // pass which ticket was tapped
                    ),
                    child: CoffeeTicket(drink: AppData.drinks[index]),
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(20, 30, 20, 16),
              child:
              _sectionTitle(context, 'Popular drinks', AppRoutes.allDrinks),
            ),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(left: 20, bottom: 20),
              child: Row(
                children: List.generate(
                  AppData.drinks.length,
                      (index) => GestureDetector(
                    onTap: () => Navigator.pushNamed(
                      context,
                      AppRoutes.drinkDetail,
                      arguments: index,
                    ),
                    child: DrinkCard(
                      drink: AppData.drinks[index],
                      width: size.width * 0.5,
                    ),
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