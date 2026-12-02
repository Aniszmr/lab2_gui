import 'package:flutter/material.dart';
import '../utils/app_styles.dart';
import 'cafe_image.dart';

// reusable card with a photo, cafe name, area and rating.
// width can be set for the horizontal list, or left empty inside the grid.
class DrinkCard extends StatelessWidget {
  final Map<String, dynamic> cafe;
  final double? width;
  final double imageHeight;

  const DrinkCard({
    super.key,
    required this.cafe,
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
            child: CafeImage(
              path: cafe['image'],
              height: imageHeight,
              width: double.infinity,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            cafe['name'],
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppStyles.headLine3.copyWith(
              color: Colors.white,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${cafe['area']}  |  ★ ${cafe['rating']}',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppStyles.headLine4.copyWith(color: AppStyles.orange),
          ),
        ],
      ),
    );
  }
}