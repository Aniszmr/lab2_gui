import 'package:flutter/material.dart';
import '../utils/app_styles.dart';

// reusable card with a photo, name and price (like the hotel card in the video).
// width can be set for the horizontal list, or left empty inside the grid.
class DrinkCard extends StatelessWidget {
  final Map<String, dynamic> drink;
  final double? width;
  final double imageHeight;

  const DrinkCard({
    super.key,
    required this.drink,
    this.width,
    this.imageHeight = 150,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      margin: width == null ? null : const EdgeInsets.only(right: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppStyles.darkBrown,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              drink['image'],
              height: imageHeight,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            drink['name'],
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppStyles.headLine3.copyWith(
              color: Colors.white,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'RM ${drink['price']}',
            style: AppStyles.headLine4.copyWith(color: AppStyles.orange),
          ),
        ],
      ),
    );
  }
}