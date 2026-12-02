import 'package:flutter/material.dart';
import '../utils/app_styles.dart';

// small reusable widget: a value on top and a label under it
class InfoColumn extends StatelessWidget {
  final String value;
  final String label;
  final bool isColor; // true = light ticket (dark text), false = dark ticket
  final CrossAxisAlignment align;

  const InfoColumn({
    super.key,
    required this.value,
    required this.label,
    this.isColor = false,
    this.align = CrossAxisAlignment.start,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: align,
      children: [
        Text(
          value,
          style: AppStyles.headLine3.copyWith(
            color: isColor ? AppStyles.darkBrown : Colors.white,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: AppStyles.headLine4.copyWith(
            fontSize: 12,
            color: isColor ? Colors.grey.shade600 : Colors.white70,
          ),
        ),
      ],
    );
  }
}