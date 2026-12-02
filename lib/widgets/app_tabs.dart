import 'package:flutter/material.dart';
import '../utils/app_styles.dart';

// reusable two-option tab switch (Drinks / Orders).
// it doesn't remember anything itself: the screen tells it which tab is
// selected, and onChanged tells the screen when a tab is tapped.
class AppTabs extends StatelessWidget {
  final String firstTab;
  final String secondTab;
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  const AppTabs({
    super.key,
    required this.firstTab,
    required this.secondTab,
    required this.selectedIndex,
    required this.onChanged,
  });

  Widget _tab(int index, String label) {
    final selected = selectedIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => onChanged(index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? AppStyles.darkBrown : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: selected ? Colors.white : AppStyles.darkBrown,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          _tab(0, firstTab),
          _tab(1, secondTab),
        ],
      ),
    );
  }
}