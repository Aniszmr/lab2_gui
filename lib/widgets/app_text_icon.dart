import 'package:flutter/material.dart';
import '../utils/app_styles.dart';

// reusable white box with an icon and some text (used on the search screen)
class AppTextIcon extends StatelessWidget {
  final IconData icon;
  final String text;

  const AppTextIcon({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey.shade600),
          const SizedBox(width: 10),
          Text(text, style: AppStyles.headLine4),
        ],
      ),
    );
  }
}