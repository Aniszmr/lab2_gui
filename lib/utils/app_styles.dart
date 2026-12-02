import 'package:flutter/material.dart';

// colours and text styles used everywhere,
// so I only need to change them here
class AppStyles {
  static const Color bgColor = Color(0xFFF7F0E8);
  static const Color cardColor = Color(0xFFEADBC8);
  static const Color darkBrown = Color(0xFF4E342E);
  static const Color orange = Color(0xFFE08A3C);

  static TextStyle headLine1 = const TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.bold,
    color: darkBrown,
  );

  static TextStyle headLine2 = const TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: darkBrown,
  );

  static TextStyle headLine3 = const TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: darkBrown,
  );

  static TextStyle headLine4 = TextStyle(
    fontSize: 14,
    color: Colors.grey.shade600,
  );
}