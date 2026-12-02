import 'package:flutter/material.dart';
import '../utils/app_styles.dart';
import 'app_layout_builder.dart';
import 'info_column.dart';

// the ticket-shaped card for one order.
// top part = drink + photo, middle = dashes with two half circles,
// bottom part = order number, pickup time and price
class CoffeeTicket extends StatelessWidget {
  final Map<String, dynamic> drink;
  final bool isColor; // false = dark ticket, true = light ticket

  const CoffeeTicket({super.key, required this.drink, this.isColor = false});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    // ternary operator: pick colours depending on isColor
    final topColor = isColor ? Colors.white : AppStyles.darkBrown;
    final bottomColor = isColor ? Colors.white : AppStyles.orange;
    final mainText = isColor ? AppStyles.darkBrown : Colors.white;

    return SizedBox(
      width: size.width * 0.85,
      height: 180,
      child: Container(
        margin: const EdgeInsets.only(right: 16),
        child: Column(
          children: [
            // top part
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: topColor,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(21),
                  topRight: Radius.circular(21),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          drink['name'],
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppStyles.headLine2.copyWith(color: mainText),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${drink['size']}  |  RM ${drink['price']}',
                          style: AppStyles.headLine4.copyWith(
                            color: isColor
                                ? Colors.grey.shade600
                                : Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  ClipOval(
                    child: Image.asset(
                      drink['image'],
                      width: 48,
                      height: 48,
                      fit: BoxFit.cover,
                    ),
                  ),
                ],
              ),
            ),

            // middle part: half circle, dashes, half circle
            Container(
              color: bottomColor,
              child: Row(
                children: [
                  const SizedBox(
                    height: 20,
                    width: 10,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: AppStyles.bgColor,
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(10),
                          bottomRight: Radius.circular(10),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(6),
                      child: AppLayoutBuilder(
                        sections: 12,
                        isColor: !isColor,
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                    width: 10,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: AppStyles.bgColor,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(10),
                          bottomLeft: Radius.circular(10),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // bottom part
            Container(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
              decoration: BoxDecoration(
                color: bottomColor,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(21),
                  bottomRight: Radius.circular(21),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InfoColumn(
                    value: '#${drink['order_no']}',
                    label: 'Order no',
                    isColor: isColor,
                  ),
                  InfoColumn(
                    value: drink['pickup'],
                    label: 'Pickup in',
                    isColor: isColor,
                    align: CrossAxisAlignment.center,
                  ),
                  InfoColumn(
                    value: 'RM ${drink['price']}',
                    label: 'Price',
                    isColor: isColor,
                    align: CrossAxisAlignment.end,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}