import 'package:flutter/material.dart';
import '../utils/app_data.dart';
import '../utils/app_styles.dart';
import '../widgets/coffee_ticket.dart';
import '../widgets/info_column.dart';

// shows one ticket in more detail.
// the index of the tapped ticket comes in through the route arguments.
class TicketDetailScreen extends StatefulWidget {
  const TicketDetailScreen({super.key});

  @override
  State<TicketDetailScreen> createState() => _TicketDetailScreenState();
}

class _TicketDetailScreenState extends State<TicketDetailScreen> {
  int ticketIndex = 0;

  // the route arguments are only available here (not in initState),
  // so this is where I grab the index that was passed
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)!.settings.arguments;
    if (args is int) {
      ticketIndex = args;
    }
  }

  @override
  Widget build(BuildContext context) {
    final drink = AppData.drinks[ticketIndex];

    return Scaffold(
      backgroundColor: AppStyles.bgColor,
      appBar: AppBar(
        title: const Text('Order details'),
        backgroundColor: AppStyles.cardColor,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // light version of the ticket
          Align(
            alignment: Alignment.centerLeft,
            child: CoffeeTicket(drink: drink, isColor: true),
          ),
          const SizedBox(height: 20),

          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InfoColumn(
                      value: drink['milk'],
                      label: 'Milk',
                      isColor: true,
                    ),
                    InfoColumn(
                      value: drink['sweetness'],
                      label: 'Sweetness',
                      isColor: true,
                      align: CrossAxisAlignment.end,
                    ),
                  ],
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: Divider(),
                ),
                Text('About this drink', style: AppStyles.headLine3),
                const SizedBox(height: 8),
                Text(drink['description'], style: AppStyles.headLine4),
              ],
            ),
          ),
        ],
      ),
    );
  }
}