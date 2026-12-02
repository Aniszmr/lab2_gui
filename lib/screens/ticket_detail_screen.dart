import 'package:flutter/material.dart';
import '../utils/app_data.dart';
import '../utils/app_styles.dart';
import '../widgets/coffee_ticket.dart';
import '../widgets/info_column.dart';

// shows one cafe pass in more detail.
// the index of the tapped cafe comes in through the route arguments.
class TicketDetailScreen extends StatefulWidget {
  const TicketDetailScreen({super.key});

  @override
  State<TicketDetailScreen> createState() => _TicketDetailScreenState();
}

class _TicketDetailScreenState extends State<TicketDetailScreen> {
  int cafeIndex = 0;

  // the route arguments are only available here (not in initState),
  // so this is where I grab the index that was passed
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)!.settings.arguments;
    if (args is int) {
      cafeIndex = args;
    }
  }

  @override
  Widget build(BuildContext context) {
    final cafe = AppData.cafes[cafeIndex];

    return Scaffold(
      backgroundColor: AppStyles.bgColor,
      appBar: AppBar(
        title: const Text('Cafe pass'),
        backgroundColor: AppStyles.cardColor,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // light version of the ticket
          Align(
            alignment: Alignment.centerLeft,
            child: CoffeeTicket(cafe: cafe, isColor: true),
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
                      value: cafe['specialty'],
                      label: 'Specialty',
                      isColor: true,
                    ),
                    InfoColumn(
                      value: cafe['area'],
                      label: 'Area',
                      isColor: true,
                      align: CrossAxisAlignment.end,
                    ),
                  ],
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: Divider(),
                ),
                Text('About this cafe', style: AppStyles.headLine3),
                const SizedBox(height: 8),
                Text(cafe['description'], style: AppStyles.headLine4),
              ],
            ),
          ),
        ],
      ),
    );
  }
}