import 'package:flutter/material.dart';

// draws a dashed line. LayoutBuilder tells us how wide the space is,
// then we make as many small dashes as will fit.
class AppLayoutBuilder extends StatelessWidget {
  final int sections; // bigger number = fewer dashes
  final bool isColor; // true = white dashes, false = grey dashes
  final double width; // width of one dash

  const AppLayoutBuilder({
    super.key,
    required this.sections,
    this.isColor = false,
    this.width = 3,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Flex(
          direction: Axis.horizontal,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          mainAxisSize: MainAxisSize.max,
          // how many dashes fit = available width / sections
          children: List.generate(
            (constraints.constrainWidth() / sections).floor(),
                (index) => SizedBox(
              width: width,
              height: 1,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: isColor ? Colors.white : Colors.grey.shade400,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}