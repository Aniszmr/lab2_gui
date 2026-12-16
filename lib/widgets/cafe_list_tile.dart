import 'package:flutter/material.dart';
import '../utils/app_styles.dart';

// reusable row for one cafe: photo, name, area, price, rating and a heart.
class CafeListTile extends StatelessWidget {
  final Map<String, dynamic> cafe;
  final bool isFavourite;
  final VoidCallback onTap;
  final VoidCallback onFavourite;

  const CafeListTile({
    super.key,
    required this.cafe,
    required this.isFavourite,
    required this.onTap,
    required this.onFavourite,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                cafe['image'],
                width: 70,
                height: 70,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    cafe['name'],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppStyles.headLine3,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${cafe['area']}  |  ${cafe['price_range']}',
                    style: AppStyles.headLine4,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.star, size: 16, color: AppStyles.orange),
                      const SizedBox(width: 4),
                      Text('${cafe['rating']}', style: AppStyles.headLine4),
                    ],
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: onFavourite,
              icon: Icon(
                isFavourite ? Icons.favorite : Icons.favorite_border,
                color: isFavourite ? Colors.red : Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}