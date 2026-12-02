import 'package:flutter/material.dart';
import '../utils/app_data.dart';
import '../utils/app_routes.dart';
import '../utils/app_styles.dart';
import '../widgets/coffee_ticket.dart';

// opened from "View all" on Saved cafes.
// shows every cafe pass in a vertical list. The AppBar gives a back button for free.
class AllTicketsScreen extends StatelessWidget {
  const AllTicketsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppStyles.bgColor,
      appBar: AppBar(
        title: const Text('Saved cafes'),
        backgroundColor: AppStyles.cardColor,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: AppData.cafes.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: GestureDetector(
              onTap: () => Navigator.pushNamed(
                context,
                AppRoutes.ticketDetail,
                arguments: index,
              ),
              child: Align(
                alignment: Alignment.centerLeft,
                child: CoffeeTicket(cafe: AppData.cafes[index]),
              ),
            ),
          );
        },
      ),
    );
  }
}